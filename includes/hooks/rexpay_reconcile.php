<?php
/**
 * WHMCS Hook: Automatic RexPay Pending Payment Reconciliation
 *
 * When a merchant shares one RexPay Dashboard Webhook URL with another platform,
 * customers who pay via Bank Transfer/USSD and close their browser tab before redirecting
 * might not trigger the webhook to WHMCS directly. This cron hook safely polls recent
 * pending Q4I RexPay references via /api/cps/v1/getTransactionStatus and marks paid
 * invoices automatically without requiring changes on the external site.
 */

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

use WHMCS\Database\Capsule;

add_hook('AfterCronJob', 1, function () {
    try {
        if (!class_exists('WHMCS\\Database\\Capsule') || !Capsule::schema()->hasTable('mod_rexpay_pending')) {
            return;
        }

        $rootDir = dirname(__DIR__, 2);
        require_once $rootDir . '/includes/gatewayfunctions.php';
        require_once $rootDir . '/includes/invoicefunctions.php';

        $gatewayParams = getGatewayVariables('rexpay');
        if (empty($gatewayParams['type'])) {
            return;
        }

        if (!function_exists('rexpay_verify_and_credit_invoice')) {
            require_once $rootDir . '/modules/gateways/rexpay.php';
        }

        $creds = rexpay_resolve_credentials($gatewayParams);
        if ($creds['username'] === '' || $creds['secretKey'] === '') {
            return;
        }

        $now = time();
        $staleCutoff = $now - 172800; // Expire attempts older than 48 hours
        $recheckCutoff = $now - 120;  // Minimum 2-minute interval between polls per ref

        Capsule::table('mod_rexpay_pending')
            ->where('status', 'pending')
            ->where('created_at', '<', $staleCutoff)
            ->update(array('status' => 'expired', 'last_checked_at' => $now));

        $rows = Capsule::table('mod_rexpay_pending as p')
            ->join('tblinvoices as i', 'p.invoice_id', '=', 'i.id')
            ->where('p.status', 'pending')
            ->where('p.created_at', '>=', $staleCutoff)
            ->where(function ($q) use ($recheckCutoff) {
                $q->where('p.last_checked_at', 0)
                    ->orWhere('p.last_checked_at', '<=', $recheckCutoff);
            })
            ->select('p.id', 'p.invoice_id', 'p.reference', 'i.status as invoice_status')
            ->orderBy('p.id', 'desc')
            ->limit(15)
            ->get();

        foreach ($rows as $row) {
            if (strcasecmp((string) $row->invoice_status, 'Unpaid') !== 0) {
                Capsule::table('mod_rexpay_pending')
                    ->where('id', (int) $row->id)
                    ->update(array(
                        'status' => strtolower((string) $row->invoice_status),
                        'last_checked_at' => time(),
                    ));
                continue;
            }

            Capsule::table('mod_rexpay_pending')
                ->where('id', (int) $row->id)
                ->update(array(
                    'attempts' => Capsule::raw('attempts + 1'),
                    'last_checked_at' => time(),
                ));

            rexpay_verify_and_credit_invoice((int) $row->invoice_id, (string) $row->reference, $gatewayParams, false);
        }
    } catch (\Throwable $e) {
        if (function_exists('logActivity')) {
            logActivity('RexPay Cron Reconciliation Error: ' . $e->getMessage());
        }
    }
});
