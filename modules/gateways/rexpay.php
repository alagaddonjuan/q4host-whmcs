<?php
/**
 * Q4Hosting RexPay WHMCS Payment Gateway Module (Global Accelerex RexPay V2 API)
 *
 * Supports NGN / multi-currency hosted checkout (Cards, Bank Transfer, USSD)
 * via /api/pgs/payment/v2/createPayment and server-side verification via
 * /api/cps/v1/getTransactionStatus using HTTP Basic Authentication.
 */

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

if (!function_exists('rexpay_MetaData')) {
    /**
     * WHMCS Gateway Module Metadata.
     *
     * @return array
     */
    function rexpay_MetaData()
    {
        return array(
            'DisplayName' => 'RexPay (Cards, Bank Transfer, USSD)',
            'APIVersion' => '1.1',
            'DisableLocalCreditCardInput' => true,
            'TokenisedStorage' => false,
        );
    }
}

if (!function_exists('rexpay_config')) {
    /**
     * WHMCS Gateway Configuration Options.
     *
     * @return array
     */
    function rexpay_config()
    {
        $callbackUrlHint = 'modules/gateways/callback/rexpay.php';
        if (class_exists('WHMCS\\Config\\Setting')) {
            try {
                $sysUrl = rtrim((string) \WHMCS\Config\Setting::getValue('SystemURL'), '/');
                if ($sysUrl !== '') {
                    $callbackUrlHint = $sysUrl . '/modules/gateways/callback/rexpay.php';
                }
            } catch (\Throwable $e) {
                // Fallback to relative path hint when Settings facade is unavailable.
            }
        }

        return array(
            'FriendlyName' => array(
                'Type' => 'System',
                'Value' => 'RexPay (Debit/Credit Cards, Bank Transfer, USSD)',
            ),
            'callbackUrlInfo' => array(
                'FriendlyName' => 'Callback URL (Auto-Sent)',
                'Type' => 'readonly',
                'Description' => 'Sent automatically with every checkout via RexPay V2 API (no manual dashboard callback slot required):<br><code>' . htmlspecialchars($callbackUrlHint, ENT_QUOTES, 'UTF-8') . '</code><br><em>Note: Ensure WHMCS Cron runs every 5 minutes so dropped Bank Transfer / USSD tabs reconcile automatically.</em>',
            ),
            'authMode' => array(
                'FriendlyName' => 'API Auth Mode',
                'Type' => 'dropdown',
                'Options' => array(
                    'basic' => 'Basic Auth (Username/Email : Secret Key) [Default V2]',
                    'bearer' => 'Bearer Token (API/Secret Key only)',
                ),
                'Default' => 'basic',
                'Description' => 'Global Accelerex RexPay V2 uses HTTP Basic Auth by default. Switch to Bearer only if your RexPay integration guide specifies Bearer.',
            ),
            'testMode' => array(
                'FriendlyName' => 'Sandbox / Test Mode',
                'Type' => 'yesno',
                'Description' => 'Tick to process payments on RexPay Sandbox instead of Live production.',
            ),
            'liveUsername' => array(
                'FriendlyName' => 'Live Username / Client ID',
                'Type' => 'text',
                'Size' => '50',
                'Default' => '',
                'Description' => 'Merchant Email or Client ID from RexPay Merchant Dashboard -> Developer Tools.',
            ),
            'liveSecretKey' => array(
                'FriendlyName' => 'Live Secret Key',
                'Type' => 'password',
                'Size' => '50',
                'Default' => '',
                'Description' => 'Live Secret Key from RexPay Merchant Dashboard -> Developer Tools.',
            ),
            'liveBaseUrl' => array(
                'FriendlyName' => 'Live API Base URL (PGS)',
                'Type' => 'text',
                'Size' => '60',
                'Default' => 'https://pgs.globalaccelerex.com',
                'Description' => 'Payment initiation host. Default: https://pgs.globalaccelerex.com',
            ),
            'liveCpsUrl' => array(
                'FriendlyName' => 'Live Verification Base URL (CPS)',
                'Type' => 'text',
                'Size' => '60',
                'Default' => 'https://cps.globalaccelerex.com',
                'Description' => 'Transaction verification host (/api/cps/v1/getTransactionStatus). Default: https://cps.globalaccelerex.com',
            ),
            'testUsername' => array(
                'FriendlyName' => 'Sandbox Username / Client ID',
                'Type' => 'text',
                'Size' => '50',
                'Default' => '',
                'Description' => 'Sandbox Merchant Email or Client ID from RexPay Developer Tools.',
            ),
            'testSecretKey' => array(
                'FriendlyName' => 'Sandbox Secret Key',
                'Type' => 'password',
                'Size' => '50',
                'Default' => '',
                'Description' => 'Sandbox Secret Key from RexPay Developer Tools.',
            ),
            'sandboxBaseUrl' => array(
                'FriendlyName' => 'Sandbox API Base URL',
                'Type' => 'text',
                'Size' => '60',
                'Default' => 'https://pgs-sandbox.globalaccelerex.com',
                'Description' => 'Default: https://pgs-sandbox.globalaccelerex.com',
            ),
            'payButtonLabel' => array(
                'FriendlyName' => 'Pay Button Text',
                'Type' => 'text',
                'Size' => '35',
                'Default' => 'Pay with RexPay',
                'Description' => 'Custom button label displayed on invoice checkout.',
            ),
            'gatewayLogs' => array(
                'FriendlyName' => 'Enable Gateway Logs',
                'Type' => 'yesno',
                'Default' => 'yes',
                'Description' => 'Log RexPay initialize/verify events to WHMCS Billing -> Gateway Log.',
            ),
            'referencePrefix' => array(
                'FriendlyName' => 'Transaction Reference Prefix',
                'Type' => 'text',
                'Size' => '18',
                'Default' => 'Q4I',
                'Description' => 'Alphanumeric prefix only (letters/digits, e.g. Q4I — NO hyphens or symbols, as RexPay rejects non-alphanumeric references).',
            ),
            'relayWebhookUrl' => array(
                'FriendlyName' => 'Relay Other-App Webhooks To (Optional)',
                'Type' => 'text',
                'Size' => '75',
                'Default' => '',
                'Description' => 'Optional: Only needed if you configure a shared webhook proxy pointing here; non-WHMCS references will forward to this URL.',
            ),
        );
    }
}

if (!function_exists('rexpay_resolve_credentials')) {
    /**
     * Resolve active RexPay credentials and API base URL from WHMCS gateway params.
     *
     * @param array $params
     * @return array
     */
    function rexpay_resolve_credentials(array $params)
    {
        $isTest = isset($params['testMode']) && ($params['testMode'] === 'on' || $params['testMode'] === '1' || $params['testMode'] === true);

        if ($isTest) {
            $username = trim((string) ($params['testUsername'] ?? ''));
            $secretKey = trim((string) ($params['testSecretKey'] ?? ''));
            $baseUrl = rtrim(trim((string) ($params['sandboxBaseUrl'] ?? '')), '/');
            if ($baseUrl === '') {
                $baseUrl = 'https://pgs-sandbox.globalaccelerex.com';
            }
            $cpsBaseUrl = $baseUrl;
        } else {
            $username = trim((string) ($params['liveUsername'] ?? ''));
            $secretKey = trim((string) ($params['liveSecretKey'] ?? ''));
            $baseUrl = rtrim(trim((string) ($params['liveBaseUrl'] ?? '')), '/');
            if ($baseUrl === '') {
                $baseUrl = 'https://pgs.globalaccelerex.com';
            }
            $cpsBaseUrl = rtrim(trim((string) ($params['liveCpsUrl'] ?? '')), '/');
            if ($cpsBaseUrl === '') {
                $cpsBaseUrl = 'https://cps.globalaccelerex.com';
            }
        }

        $authMode = strtolower(trim((string) ($params['authMode'] ?? 'basic')));
        if ($authMode !== 'bearer') {
            $authMode = 'basic';
        }

        return array(
            'isTest' => $isTest,
            'username' => $username,
            'secretKey' => $secretKey,
            'baseUrl' => $baseUrl,
            'cpsBaseUrl' => $cpsBaseUrl,
            'authMode' => $authMode,
        );
    }
}

if (!function_exists('rexpay_sign_init_payload')) {
    /**
     * Create an HMAC-SHA256 signature binding invoice initialization form fields.
     *
     * @param int    $invoiceId
     * @param string $amountFormatted
     * @param string $currency
     * @param string $email
     * @param int    $timestamp
     * @param string $secretKey
     * @return string
     */
    function rexpay_sign_init_payload($invoiceId, $amountFormatted, $currency, $email, $timestamp, $secretKey)
    {
        $canonical = (int) $invoiceId . '|' . $amountFormatted . '|' . strtoupper(trim($currency)) . '|' . strtolower(trim($email)) . '|' . (int) $timestamp;
        return hash_hmac('sha256', $canonical, (string) $secretKey);
    }
}

if (!function_exists('rexpay_sign_ref_payload')) {
    /**
     * Create an HMAC-SHA256 signature binding invoice ID, transaction reference, and timestamp.
     *
     * @param int    $invoiceId
     * @param string $reference
     * @param int    $timestamp
     * @param string $secretKey
     * @return string
     */
    function rexpay_sign_ref_payload($invoiceId, $reference, $timestamp, $secretKey)
    {
        $canonical = (int) $invoiceId . '|' . trim((string) $reference) . '|' . (int) $timestamp;
        return hash_hmac('sha256', $canonical, (string) $secretKey);
    }
}

if (!function_exists('rexpay_generate_reference')) {
    /**
     * Generate a compact uppercase alphanumeric transaction reference embedding the invoice ID.
     *
     * @param string $prefix
     * @param int    $invoiceId
     * @return string
     */
    function rexpay_generate_reference($prefix, $invoiceId)
    {
        $cleanPrefix = strtoupper((string) preg_replace('/[^A-Za-z0-9]/', '', (string) $prefix));
        if ($cleanPrefix === '') {
            $cleanPrefix = 'Q4I';
        }
        $cleanPrefix = substr($cleanPrefix, 0, 6);
        $ts36 = strtoupper(base_convert((string) time(), 10, 36));
        try {
            $randHex = strtoupper(bin2hex(random_bytes(2)));
        } catch (\Throwable $e) {
            $randHex = strtoupper(substr(md5(uniqid((string) $invoiceId, true)), 0, 4));
        }
        return $cleanPrefix . 'N' . (int) $invoiceId . 'R' . $ts36 . $randHex;
    }
}

if (!function_exists('rexpay_extract_error_message')) {
    /**
     * Extract a readable diagnostic error message from a failed RexPay API response.
     *
     * @param mixed  $decoded
     * @param string $rawResponse
     * @param int    $httpCode
     * @return string
     */
    function rexpay_extract_error_message($decoded, $rawResponse, $httpCode)
    {
        $parts = array();
        if (is_array($decoded)) {
            $candidateKeys = array(
                'message',
                'responseDescription',
                'responseMessage',
                'description',
                'errorDescription',
                'error_description',
                'statusMessage',
                'detail',
                'title',
                'error',
            );
            foreach ($candidateKeys as $key) {
                if (!empty($decoded[$key]) && is_scalar($decoded[$key])) {
                    $val = trim((string) $decoded[$key]);
                    if ($val !== '' && !in_array($val, $parts, true)) {
                        $parts[] = $val;
                    }
                } elseif (!empty($decoded[$key]) && is_array($decoded[$key])) {
                    $flat = json_encode($decoded[$key], JSON_UNESCAPED_SLASHES);
                    if (is_string($flat) && $flat !== '' && !in_array($flat, $parts, true)) {
                        $parts[] = $flat;
                    }
                }
            }
            if (!empty($decoded['errors']) && is_array($decoded['errors'])) {
                $parts[] = json_encode($decoded['errors'], JSON_UNESCAPED_SLASHES);
            }
            if (!empty($decoded['data']) && is_array($decoded['data'])) {
                foreach (array('message', 'responseDescription', 'responseMessage', 'description', 'error') as $subKey) {
                    if (!empty($decoded['data'][$subKey]) && is_scalar($decoded['data'][$subKey])) {
                        $subVal = trim((string) $decoded['data'][$subKey]);
                        if ($subVal !== '' && !in_array($subVal, $parts, true)) {
                            $parts[] = $subVal;
                        }
                    }
                }
            }
        }

        if (!empty($parts)) {
            return 'HTTP ' . (int) $httpCode . ' — ' . implode(' | ', $parts);
        }

        $snippet = trim(preg_replace('/\s+/', ' ', strip_tags((string) $rawResponse)));
        if ($snippet !== '') {
            if (strlen($snippet) > 280) {
                $snippet = substr($snippet, 0, 280) . '...';
            }
            return 'HTTP ' . (int) $httpCode . ' — ' . $snippet;
        }

        return 'HTTP ' . (int) $httpCode . ' (empty response body)';
    }
}

if (!function_exists('rexpay_api_post')) {
    /**
     * Send an authenticated JSON POST request to the RexPay REST API.
     *
     * @param string $baseUrl
     * @param string $path
     * @param array  $payload
     * @param string $username
     * @param string $secretKey
     * @param string $authMode
     * @return array
     */
    function rexpay_api_post($baseUrl, $path, array $payload, $username, $secretKey, $authMode = 'basic')
    {
        $url = rtrim((string) $baseUrl, '/') . '/' . ltrim((string) $path, '/');
        $authHeader = ($authMode === 'bearer')
            ? ('Bearer ' . trim((string) $secretKey))
            : ('Basic ' . base64_encode($username . ':' . $secretKey));
        $jsonBody = json_encode($payload, JSON_UNESCAPED_SLASHES);

        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, $url);
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, $jsonBody);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, 15);
        curl_setopt($ch, CURLOPT_TIMEOUT, 35);
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, true);
        curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, 2);
        curl_setopt($ch, CURLOPT_HTTPHEADER, array(
            'Authorization: ' . $authHeader,
            'Content-Type: application/json',
            'Accept: application/json',
        ));

        $rawResponse = curl_exec($ch);
        $httpCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $curlErr = curl_error($ch);
        curl_close($ch);

        if ($curlErr !== '') {
            return array(
                'ok' => false,
                'httpCode' => $httpCode,
                'error' => 'Network error connecting to RexPay: ' . $curlErr,
                'data' => null,
                'raw' => '',
            );
        }

        $decoded = json_decode((string) $rawResponse, true);
        if (!is_array($decoded)) {
            $detail = rexpay_extract_error_message(null, (string) $rawResponse, $httpCode);
            return array(
                'ok' => false,
                'httpCode' => $httpCode,
                'error' => 'Invalid JSON response from RexPay (' . $detail . ').',
                'data' => null,
                'raw' => (string) $rawResponse,
            );
        }

        if ($httpCode < 200 || $httpCode >= 300) {
            return array(
                'ok' => false,
                'httpCode' => $httpCode,
                'error' => 'RexPay API error: ' . rexpay_extract_error_message($decoded, (string) $rawResponse, $httpCode),
                'data' => $decoded,
                'raw' => (string) $rawResponse,
            );
        }

        return array(
            'ok' => true,
            'httpCode' => $httpCode,
            'error' => '',
            'data' => $decoded,
            'raw' => (string) $rawResponse,
        );
    }
}

if (!function_exists('rexpay_get_reference_prefix')) {
    /**
     * Resolve strictly alphanumeric reference prefix (RexPay rejects hyphens/symbols).
     *
     * @param array $params
     * @return string
     */
    function rexpay_get_reference_prefix(array $params)
    {
        $raw = strtoupper(trim((string) ($params['referencePrefix'] ?? 'Q4I')));
        $clean = preg_replace('/[^A-Z0-9]/', '', $raw);
        if ($clean === '' || $clean === null) {
            return 'Q4I';
        }
        return substr($clean, 0, 12);
    }
}

if (!function_exists('rexpay_extract_invoice_id_from_ref')) {
    /**
     * Extract embedded invoice ID from a WHMCS RexPay reference (alphanumeric N{id}T... or legacy Q4I-{id}-...).
     *
     * @param string $reference
     * @param string $prefix
     * @return int
     */
    function rexpay_extract_invoice_id_from_ref($reference, $prefix = 'Q4I')
    {
        $ref = trim((string) $reference);
        if ($ref === '') {
            return 0;
        }
        $cleanPrefix = preg_replace('/[^A-Za-z0-9]/', '', (string) $prefix);
        $prefixes = array_unique(array_filter(array($cleanPrefix, 'Q4I')));
        foreach ($prefixes as $pfx) {
            $alnumPattern = '/^' . preg_quote($pfx, '/') . 'N?(\d+)[TR][A-Z0-9]{4,}/i';
            if (preg_match($alnumPattern, $ref, $m)) {
                return (int) $m[1];
            }
            $legacyPattern = '/^' . preg_quote($pfx, '/') . '-(\d+)-/i';
            if (preg_match($legacyPattern, $ref, $m)) {
                return (int) $m[1];
            }
        }
        return 0;
    }
}

if (!function_exists('rexpay_ensure_pending_table')) {
    /**
     * Ensure pending transaction tracking table exists for fallback cron reconciliation.
     *
     * @return bool
     */
    function rexpay_ensure_pending_table()
    {
        if (!class_exists('WHMCS\\Database\\Capsule')) {
            return false;
        }
        try {
            $schema = \WHMCS\Database\Capsule::schema();
            if (!$schema->hasTable('mod_rexpay_pending')) {
                $schema->create('mod_rexpay_pending', function ($table) {
                    $table->increments('id');
                    $table->integer('invoice_id')->unsigned()->index();
                    $table->string('reference', 100)->unique();
                    $table->string('payment_url', 255)->nullable();
                    $table->decimal('amount', 12, 2)->default(0);
                    $table->string('currency', 10)->default('NGN');
                    $table->string('status', 20)->default('pending')->index();
                    $table->integer('attempts')->unsigned()->default(0);
                    $table->integer('created_at')->unsigned()->default(0);
                    $table->integer('last_checked_at')->unsigned()->default(0);
                });
            } elseif (!$schema->hasColumn('mod_rexpay_pending', 'payment_url')) {
                try {
                    $schema->table('mod_rexpay_pending', function ($table) {
                        $table->string('payment_url', 255)->nullable();
                    });
                } catch (\Throwable $e) {
                    // Continue cleanly even if schema ALTER is restricted.
                }
            }
            return true;
        } catch (\Throwable $e) {
            return false;
        }
    }
}

if (!function_exists('rexpay_save_pending_attempt')) {
    /**
     * Record a pending RexPay transaction reference for automatic cron reconciliation.
     *
     * @param int    $invoiceId
     * @param string $reference
     * @param float  $amount
     * @param string $currency
     * @return void
     */
    function rexpay_save_pending_attempt($invoiceId, $reference, $amount, $currency)
    {
        if (!rexpay_ensure_pending_table()) {
            return;
        }
        try {
            \WHMCS\Database\Capsule::table('mod_rexpay_pending')->insert(array(
                'invoice_id' => (int) $invoiceId,
                'reference' => substr(trim((string) $reference), 0, 100),
                'amount' => round((float) $amount, 2),
                'currency' => strtoupper(substr(trim((string) $currency), 0, 10)),
                'status' => 'pending',
                'attempts' => 0,
                'created_at' => time(),
                'last_checked_at' => 0,
            ));
        } catch (\Throwable $e) {
            // Non-blocking: checkout continues even if pending log insert fails.
        }
    }
}

if (!function_exists('rexpay_attach_payment_url')) {
    /**
     * Persist checkout URL for a pending attempt so PRG reloads reuse the same session.
     *
     * @param string $reference
     * @param string $paymentUrl
     * @return bool
     */
    function rexpay_attach_payment_url($reference, $paymentUrl)
    {
        if (!rexpay_ensure_pending_table()) {
            return false;
        }
        try {
            $schema = \WHMCS\Database\Capsule::schema();
            if (!$schema->hasColumn('mod_rexpay_pending', 'payment_url')) {
                return false;
            }
            $ref = substr(trim((string) $reference), 0, 100);
            $url = substr(trim((string) $paymentUrl), 0, 255);
            if ($ref === '' || $url === '') {
                return false;
            }
            \WHMCS\Database\Capsule::table('mod_rexpay_pending')
                ->where('reference', $ref)
                ->update(array('payment_url' => $url));
            $stored = (string) \WHMCS\Database\Capsule::table('mod_rexpay_pending')
                ->where('reference', $ref)
                ->value('payment_url');
            return $stored === $url;
        } catch (\Throwable $e) {
            return false;
        }
    }
}

if (!function_exists('rexpay_find_reusable_pending_attempt')) {
    /**
     * Find a recent untouched pending attempt for an invoice to avoid duplicate references.
     *
     * @param int    $invoiceId
     * @param float  $amount
     * @param string $currency
     * @param int    $maxAgeSeconds
     * @return object|null
     */
    function rexpay_find_reusable_pending_attempt($invoiceId, $amount, $currency, $maxAgeSeconds = 900)
    {
        if (!rexpay_ensure_pending_table()) {
            return null;
        }
        try {
            $schema = \WHMCS\Database\Capsule::schema();
            if (!$schema->hasColumn('mod_rexpay_pending', 'payment_url')) {
                return null;
            }
            $cutoff = time() - max(60, (int) $maxAgeSeconds);
            $row = \WHMCS\Database\Capsule::table('mod_rexpay_pending')
                ->where('invoice_id', (int) $invoiceId)
                ->where('status', 'pending')
                ->where('created_at', '>=', $cutoff)
                ->whereNotNull('payment_url')
                ->where('payment_url', '!=', '')
                ->orderBy('id', 'desc')
                ->first();
            if (!$row) {
                return null;
            }
            if (abs((float) $row->amount - (float) $amount) > 0.01) {
                return null;
            }
            if (strcasecmp((string) $row->currency, (string) $currency) !== 0) {
                return null;
            }
            return $row;
        } catch (\Throwable $e) {
            return null;
        }
    }
}

if (!function_exists('rexpay_mark_pending_status')) {
    /**
     * Update tracking status of a pending RexPay reference.
     *
     * @param string $reference
     * @param string $status
     * @return void
     */
    function rexpay_mark_pending_status($reference, $status)
    {
        if (!class_exists('WHMCS\\Database\\Capsule')) {
            return;
        }
        try {
            $schema = \WHMCS\Database\Capsule::schema();
            if (!$schema->hasTable('mod_rexpay_pending')) {
                return;
            }
            \WHMCS\Database\Capsule::table('mod_rexpay_pending')
                ->where('reference', trim((string) $reference))
                ->update(array(
                    'status' => substr(trim((string) $status), 0, 20),
                    'last_checked_at' => time(),
                ));
        } catch (\Throwable $e) {
            // Non-blocking cleanup update.
        }
    }
}

if (!function_exists('rexpay_forward_webhook')) {
    /**
     * Forward an unmatched webhook POST body to a secondary site sharing this RexPay merchant account.
     *
     * @param string $targetUrl
     * @param string $rawBody
     * @param string $contentType
     * @return array
     */
    function rexpay_forward_webhook($targetUrl, $rawBody, $contentType = 'application/json')
    {
        $url = trim((string) $targetUrl);
        if ($url === '' || !filter_var($url, FILTER_VALIDATE_URL) || !preg_match('#^https?://#i', $url)) {
            return array('ok' => false, 'httpCode' => 400, 'body' => '', 'error' => 'Invalid relay target URL.');
        }

        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, $url);
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, (string) $rawBody);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, 5);
        curl_setopt($ch, CURLOPT_TIMEOUT, 12);
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, true);
        curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, 2);
        curl_setopt($ch, CURLOPT_HTTPHEADER, array(
            'Content-Type: ' . ($contentType !== '' ? $contentType : 'application/json'),
            'X-RexPay-Relayed-By: Q4I-WHMCS',
        ));

        $respBody = curl_exec($ch);
        $httpCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $curlErr = curl_error($ch);
        curl_close($ch);

        return array(
            'ok' => ($curlErr === '' && $httpCode >= 200 && $httpCode < 400),
            'httpCode' => $httpCode > 0 ? $httpCode : 502,
            'body' => (string) $respBody,
            'error' => $curlErr,
        );
    }
}

if (!function_exists('rexpay_resolve_invoice_credit_amount')) {
    /**
     * Exclude RexPay's customer-paid service surcharge so the invoice receives exact order balance.
     *
     * @param float      $paidAmount
     * @param float      $paidFee
     * @param string     $reference
     * @param float|null $expectedOverride Optional expected amount override for testing.
     * @return float
     */
    function rexpay_resolve_invoice_credit_amount($paidAmount, $paidFee, $reference, $expectedOverride = null)
    {
        $paidAmount = (float) $paidAmount;
        $paidFee = max(0.0, (float) $paidFee);
        $expectedAmount = $expectedOverride !== null ? (float) $expectedOverride : 0.0;

        if ($expectedOverride === null && $reference !== '' && class_exists('WHMCS\\Database\\Capsule')) {
            try {
                if (\WHMCS\Database\Capsule::schema()->hasTable('mod_rexpay_pending')) {
                    $pendingAmt = \WHMCS\Database\Capsule::table('mod_rexpay_pending')
                        ->where('reference', trim((string) $reference))
                        ->value('amount');
                    if (is_numeric($pendingAmt)) {
                        $expectedAmount = (float) $pendingAmt;
                    }
                }
            } catch (\Throwable $e) {
                $expectedAmount = 0.0;
            }
        }

        if ($expectedAmount > 0 && $paidFee > 0 && $paidAmount > $expectedAmount) {
            $netWithoutFee = $paidAmount - $paidFee;
            $tolerance = max(1.0, $expectedAmount * 0.01);
            if (abs($netWithoutFee - $expectedAmount) <= $tolerance) {
                return $expectedAmount;
            }
        }

        return $paidAmount;
    }
}

if (!function_exists('rexpay_verify_and_credit_invoice')) {
    /**
     * Server-verify a RexPay reference via CPS getTransactionStatus and idempotently credit a WHMCS invoice.
     *
     * @param int    $invoiceId
     * @param string $reference
     * @param array  $gatewayParams
     * @param bool   $dieOnDuplicate Whether callback-mode strict checkCbInvoiceID/checkCbTransID die() guards apply.
     * @return array
     */
    function rexpay_verify_and_credit_invoice($invoiceId, $reference, array $gatewayParams, $dieOnDuplicate = false)
    {
        $creds = rexpay_resolve_credentials($gatewayParams);
        $gatewayLabel = (string) ($gatewayParams['name'] ?? 'RexPay');
        $gatewayModuleName = 'rexpay';
        $enableLogs = isset($gatewayParams['gatewayLogs']) && (
            $gatewayParams['gatewayLogs'] === 'on'
            || $gatewayParams['gatewayLogs'] === '1'
            || $gatewayParams['gatewayLogs'] === true
        );

        $invoiceId = (int) $invoiceId;
        $reference = trim((string) $reference);
        if ($invoiceId <= 0 || $reference === '') {
            return array('status' => 'invalid', 'message' => 'Missing invoice ID or reference.');
        }

        if ($dieOnDuplicate && function_exists('checkCbInvoiceID')) {
            $invoiceId = (int) checkCbInvoiceID($invoiceId, $gatewayLabel);
        } elseif (class_exists('WHMCS\\Database\\Capsule')) {
            $existsInv = \WHMCS\Database\Capsule::table('tblinvoices')->where('id', $invoiceId)->exists();
            if (!$existsInv) {
                return array('status' => 'invalid', 'message' => 'Invoice not found.');
            }
        }

        $cpsBase = $creds['cpsBaseUrl'] ?? ($creds['isTest'] ? $creds['baseUrl'] : 'https://cps.globalaccelerex.com');
        $verifyAttempts = array(
            array($cpsBase, '/api/cps/v1/getTransactionStatus', array('transactionReference' => $reference)),
            array($cpsBase, '/api/cps/v1/getTransactionStatus', array('reference' => $reference)),
        );
        if ($creds['baseUrl'] !== $cpsBase) {
            $verifyAttempts[] = array($creds['baseUrl'], '/api/pgs/payment/v1/getTransactionStatus', array('transactionReference' => $reference));
        }

        $verifyRes = array('ok' => false, 'httpCode' => 0, 'error' => 'Verification not executed', 'data' => null, 'raw' => '');
        $statusData = array();
        $responseCode = '';
        $isPaidResponse = false;

        foreach ($verifyAttempts as $attempt) {
            list($hostUrl, $pathUrl, $reqPayload) = $attempt;
            $attemptRes = rexpay_api_post(
                $hostUrl,
                $pathUrl,
                $reqPayload,
                $creds['username'],
                $creds['secretKey'],
                $creds['authMode']
            );
            $attemptData = is_array($attemptRes['data']) ? $attemptRes['data'] : array();
            if (isset($attemptData['data']) && is_array($attemptData['data']) && !isset($attemptData['responseCode'])) {
                $attemptData = $attemptData['data'];
            }

            $respMsg = (string) ($attemptData['responseMessage'] ?? '');
            if (stripos($respMsg, 'No static resource') !== false) {
                $verifyRes = $attemptRes;
                $statusData = $attemptData;
                continue;
            }

            $verifyRes = $attemptRes;
            $statusData = $attemptData;
            $responseCode = trim((string) ($statusData['responseCode'] ?? ''));
            $statusStr = strtolower(trim((string) ($statusData['status'] ?? '')));
            $isPaidResponse = ($responseCode === '00') || in_array($statusStr, array('successful', 'success', 'paid', 'approved'), true);
            if ($verifyRes['ok']) {
                break;
            }
        }

        if ($dieOnDuplicate && $verifyRes['ok'] && !$isPaidResponse && ($responseCode === 'TO' || $responseCode === '09' || $responseCode === '02' || $responseCode === '')) {
            usleep(1200000);
            $retryRes = rexpay_api_post(
                $cpsBase,
                '/api/cps/v1/getTransactionStatus',
                array('transactionReference' => $reference),
                $creds['username'],
                $creds['secretKey'],
                $creds['authMode']
            );
            $retryData = is_array($retryRes['data']) ? $retryRes['data'] : array();
            if (isset($retryData['data']) && is_array($retryData['data']) && !isset($retryData['responseCode'])) {
                $retryData = $retryData['data'];
            }
            if ($retryRes['ok']) {
                $verifyRes = $retryRes;
                $statusData = $retryData;
                $responseCode = trim((string) ($statusData['responseCode'] ?? ''));
                $statusStr = strtolower(trim((string) ($statusData['status'] ?? '')));
                $isPaidResponse = ($responseCode === '00') || in_array($statusStr, array('successful', 'success', 'paid', 'approved'), true);
            }
        }

        if (!$verifyRes['ok'] || !$isPaidResponse) {
            if ($dieOnDuplicate && function_exists('logTransaction')) {
                logTransaction($gatewayLabel, array(
                    'invoiceId' => $invoiceId,
                    'reference' => $reference,
                    'verifyResponse' => $statusData ?: $verifyRes['raw'],
                    'error' => $verifyRes['error'],
                ), 'Unsuccessful');
            }
            return array(
                'status' => 'unsuccessful',
                'responseCode' => $responseCode,
                'message' => (string) ($statusData['responseDescription'] ?? $verifyRes['error'] ?? 'Payment not completed'),
                'verifyData' => $statusData,
            );
        }

        $transactionId = trim((string) ($statusData['paymentReference'] ?? $statusData['transactionReference'] ?? $reference));
        if ($transactionId === '') {
            $transactionId = $reference;
        }

        $alreadyRecorded = false;
        if (class_exists('WHMCS\\Database\\Capsule')) {
            try {
                $alreadyRecorded = \WHMCS\Database\Capsule::table('tblaccounts')
                    ->where('transid', $transactionId)
                    ->exists();
                if (!$alreadyRecorded && $transactionId !== $reference) {
                    $alreadyRecorded = \WHMCS\Database\Capsule::table('tblaccounts')
                        ->where('transid', $reference)
                        ->exists();
                }
            } catch (\Throwable $e) {
                $alreadyRecorded = false;
            }
        }

        if ($alreadyRecorded) {
            rexpay_mark_pending_status($reference, 'paid');
            return array(
                'status' => 'already_paid',
                'invoiceId' => $invoiceId,
                'transactionId' => $transactionId,
                'message' => 'Already processed',
            );
        }

        if ($dieOnDuplicate && function_exists('checkCbTransID')) {
            checkCbTransID($transactionId);
        }

        $paidAmount = (float) ($statusData['amount'] ?? 0);
        $paidFee = isset($statusData['fees']) && is_numeric($statusData['fees']) ? max(0.0, (float) $statusData['fees']) : 0.0;
        $paidCurrency = strtoupper(trim((string) ($statusData['currency'] ?? '')));

        $invoiceCurrencyId = 0;
        $invoiceCurrencyCode = '';
        $convertToId = (int) ($gatewayParams['convertto'] ?? 0);
        $convertToCode = '';

        if (class_exists('WHMCS\\Database\\Capsule')) {
            try {
                $invRow = \WHMCS\Database\Capsule::table('tblinvoices')
                    ->join('tblclients', 'tblinvoices.userid', '=', 'tblclients.id')
                    ->join('tblcurrencies', 'tblclients.currency', '=', 'tblcurrencies.id')
                    ->where('tblinvoices.id', $invoiceId)
                    ->select('tblclients.currency as currency_id', 'tblcurrencies.code as currency_code')
                    ->first();
                if ($invRow) {
                    $invoiceCurrencyId = (int) $invRow->currency_id;
                    $invoiceCurrencyCode = strtoupper(trim((string) $invRow->currency_code));
                }
                if ($convertToId > 0) {
                    $convRow = \WHMCS\Database\Capsule::table('tblcurrencies')
                        ->where('id', $convertToId)
                        ->select('code')
                        ->first();
                    if ($convRow) {
                        $convertToCode = strtoupper(trim((string) $convRow->code));
                    }
                }
            } catch (\Throwable $e) {
                // Proceed cleanly if currency lookup fails.
            }
        }

        $expectedCurrency = $convertToCode !== '' ? $convertToCode : $invoiceCurrencyCode;
        if ($paidCurrency !== '' && $expectedCurrency !== '' && $paidCurrency !== $expectedCurrency) {
            if (function_exists('logTransaction')) {
                logTransaction($gatewayLabel, array(
                    'invoiceId' => $invoiceId,
                    'reference' => $reference,
                    'expectedCurrency' => $expectedCurrency,
                    'paidCurrency' => $paidCurrency,
                    'verifyResponse' => $statusData,
                ), 'Currency Mismatch');
            }
            return array(
                'status' => 'currency_mismatch',
                'message' => 'The settled currency (' . $paidCurrency . ') does not match the invoice processing currency.',
            );
        }

        if ($paidAmount <= 0) {
            if (function_exists('logTransaction')) {
                logTransaction($gatewayLabel, array(
                    'invoiceId' => $invoiceId,
                    'reference' => $reference,
                    'verifyResponse' => $statusData,
                ), 'Invalid Amount');
            }
            return array(
                'status' => 'invalid_amount',
                'message' => 'RexPay reported an invalid transaction amount.',
            );
        }

        $settledGatewayAmount = rexpay_resolve_invoice_credit_amount($paidAmount, $paidFee, $reference);

        $creditAmount = $settledGatewayAmount;
        $creditFee = ($settledGatewayAmount < $paidAmount) ? 0.0 : $paidFee;
        if ($convertToId > 0 && $invoiceCurrencyId > 0 && $convertToId !== $invoiceCurrencyId && function_exists('convertCurrency')) {
            $creditAmount = (float) convertCurrency($settledGatewayAmount, $convertToId, $invoiceCurrencyId);
            if ($creditFee > 0) {
                $creditFee = (float) convertCurrency($creditFee, $convertToId, $invoiceCurrencyId);
            }
            if (class_exists('WHMCS\\Database\\Capsule')) {
                try {
                    $invTotal = (float) \WHMCS\Database\Capsule::table('tblinvoices')->where('id', $invoiceId)->value('total');
                    $paidAlready = (float) \WHMCS\Database\Capsule::table('tblaccounts')
                        ->where('invoiceid', $invoiceId)
                        ->selectRaw('COALESCE(SUM(amountin - amountout), 0) as net')
                        ->value('net');
                    $balance = max(0.0, round($invTotal - $paidAlready, 2));
                    if ($balance > 0 && abs($creditAmount - $balance) <= max(0.05, $balance * 0.015)) {
                        $creditAmount = $balance;
                    }
                } catch (\Throwable $e) {
                    // Keep converted amount if balance lookup fails.
                }
            }
        }

        if ($enableLogs && function_exists('logTransaction')) {
            logTransaction($gatewayLabel, $statusData, 'Successful');
        }

        if (function_exists('addInvoicePayment')) {
            addInvoicePayment(
                $invoiceId,
                $transactionId,
                $creditAmount,
                $creditFee,
                $gatewayModuleName
            );
        }

        rexpay_mark_pending_status($reference, 'paid');

        return array(
            'status' => 'paid',
            'invoiceId' => $invoiceId,
            'transactionId' => $transactionId,
            'creditAmount' => $creditAmount,
            'message' => 'Payment recorded',
        );
    }
}

if (!function_exists('rexpay_is_definitive_failure')) {
    /**
     * Distinguish an explicitly failed RexPay attempt (01 / FAILED) from pending (02 / in progress).
     *
     * @param array $outcome
     * @return bool
     */
    function rexpay_is_definitive_failure(array $outcome)
    {
        if (($outcome['status'] ?? '') !== 'unsuccessful') {
            return false;
        }
        $data = (isset($outcome['verifyData']) && is_array($outcome['verifyData'])) ? $outcome['verifyData'] : array();
        $respCode = strtoupper(trim((string) ($outcome['responseCode'] ?? ($data['responseCode'] ?? ''))));
        $statusStr = strtolower(trim((string) ($data['status'] ?? ($data['responseStatus'] ?? ''))));
        $desc = strtolower(trim((string) ($outcome['message'] ?? ($data['responseDescription'] ?? ''))));

        if (in_array($respCode, array('02', '09', 'TO'), true)) {
            return false;
        }
        if (strpos($desc, 'in progress') !== false || strpos($desc, 'no data found') !== false || strpos($desc, 'pending') !== false) {
            return false;
        }
        if (in_array($statusStr, array('failed', 'fail', 'declined', 'cancelled', 'canceled', 'error'), true)) {
            return true;
        }
        if ($respCode === '01') {
            if (!empty($data['channel']) || !empty($data['transactionDate'])) {
                return true;
            }
            if (strpos($desc, 'not successful') !== false || strpos($desc, 'fail') !== false || strpos($desc, 'declin') !== false || strpos($desc, 'unsuccessful') !== false) {
                return true;
            }
        }
        return false;
    }
}

if (!function_exists('rexpay_link')) {
    /**
     * Render checkout payment form for viewinvoice.php and forwardpage.tpl auto-submit.
     *
     * Routing initialization through callback/rexpay.php?action=init ensures RexPay
     * createPayment sessions are only created when checkout actually submits, rather
     * than on passive invoice reloads.
     *
     * @param array $params
     * @return string
     */
    function rexpay_link($params)
    {
        $creds = rexpay_resolve_credentials($params);
        if ($creds['username'] === '' || $creds['secretKey'] === '') {
            return '<div class="alert alert-warning" style="margin:8px 0;">RexPay is not configured yet. Please set the '
                . ($creds['isTest'] ? 'Sandbox' : 'Live')
                . ' Username/Client ID and Secret Key under Billing/System Settings &rarr; Payment Gateways.</div>';
        }

        $invoiceId = (int) ($params['invoiceid'] ?? 0);
        $amountFormatted = number_format((float) ($params['amount'] ?? 0), 2, '.', '');
        $currency = strtoupper(trim((string) ($params['currency'] ?? 'NGN')));
        $email = trim((string) ($params['clientdetails']['email'] ?? ''));
        $clientName = trim((string) (($params['clientdetails']['firstname'] ?? '') . ' ' . ($params['clientdetails']['lastname'] ?? '')));
        $phone = trim((string) ($params['clientdetails']['phonenumber'] ?? ''));
        $systemUrl = rtrim((string) ($params['systemurl'] ?? ''), '/') . '/';

        $ts = time();
        $sig = rexpay_sign_init_payload($invoiceId, $amountFormatted, $currency, $email, $ts, $creds['secretKey']);

        $buttonLabel = trim((string) ($params['payButtonLabel'] ?? ''));
        if ($buttonLabel === '') {
            $buttonLabel = trim((string) ($params['langpaynow'] ?? 'Pay with RexPay'));
        }
        if ($buttonLabel === '') {
            $buttonLabel = 'Pay with RexPay';
        }

        $actionUrl = $systemUrl . 'modules/gateways/callback/rexpay.php?action=init';
        $sandboxBadge = $creds['isTest']
            ? ' <span class="label label-warning" style="margin-left:6px;vertical-align:middle;">Sandbox</span>'
            : '';

        $e = function ($value) {
            return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
        };

        $logoUrl = $systemUrl . 'modules/gateways/rexpay/logo.png';
        $html = '<form method="post" action="' . $e($actionUrl) . '" class="rexpay-checkout-form" style="display:inline-block;text-align:center;">';
        $html .= '<input type="hidden" name="invoiceid" value="' . $e($invoiceId) . '" />';
        $html .= '<input type="hidden" name="amount" value="' . $e($amountFormatted) . '" />';
        $html .= '<input type="hidden" name="currency" value="' . $e($currency) . '" />';
        $html .= '<input type="hidden" name="email" value="' . $e($email) . '" />';
        $html .= '<input type="hidden" name="name" value="' . $e($clientName) . '" />';
        $html .= '<input type="hidden" name="phone" value="' . $e($phone) . '" />';
        $html .= '<input type="hidden" name="ts" value="' . $e($ts) . '" />';
        $html .= '<input type="hidden" name="sig" value="' . $e($sig) . '" />';
        $html .= '<button type="submit" class="btn btn-success btn-lg q4i-rexpay-btn" style="display:inline-flex;align-items:center;justify-content:center;gap:10px;background:#00A859;border-color:#008F4B;color:#FFFFFF;font-weight:700;padding:8px 20px;border-radius:10px;box-shadow:0 4px 14px rgba(0,168,89,0.28);">'
            . '<span style="display:inline-flex;align-items:center;background:#FFFFFF;padding:4px 9px;border-radius:6px;line-height:1;">'
            . '<img src="' . $e($logoUrl) . '" alt="RexPay" style="height:20px;width:auto;display:block;object-fit:contain;" />'
            . '</span>'
            . '<span>' . $e($buttonLabel) . '</span></button>' . $sandboxBadge;
        $html .= '<div style="margin-top:6px;font-size:12px;color:#64748B;">Secured by RexPay &bull; Cards, Bank Transfer &amp; USSD (' . $e($currency) . ' ' . $e($amountFormatted) . ')</div>';
        $html .= '</form>';

        return $html;
    }
}
