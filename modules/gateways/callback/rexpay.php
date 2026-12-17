<?php
/**
 * Q4Hosting RexPay WHMCS Payment Gateway Callback, Relay & Init Handler
 *
 * Handles four scenarios safely:
 *  1) POST ?action=init        -> Validates HMAC payload, records pending attempt, initializes RexPay V2, redirects.
 *  2) Shared-account webhook   -> Relays non-WHMCS webhook references to configured relayWebhookUrl (or ignores cleanly).
 *  3) GET / browser redirect   -> Extracts reference + invoiceid, verifies via /api/cps/v1/getTransactionStatus, redirects.
 *  4) POST JSON webhook        -> Verifies reference via /api/cps/v1/getTransactionStatus, credits idempotently, returns JSON.
 */

require_once __DIR__ . '/../../../init.php';
require_once __DIR__ . '/../../../includes/gatewayfunctions.php';
require_once __DIR__ . '/../../../includes/invoicefunctions.php';

$gatewayModuleName = basename(__FILE__, '.php');
$gatewayParams = getGatewayVariables($gatewayModuleName);

if (empty($gatewayParams['type'])) {
    http_response_code(403);
    die('Module Not Activated');
}

if (!function_exists('rexpay_resolve_credentials')) {
    require_once __DIR__ . '/../rexpay.php';
}

$creds = rexpay_resolve_credentials($gatewayParams);
$refPrefix = rexpay_get_reference_prefix($gatewayParams);
$enableLogs = isset($gatewayParams['gatewayLogs']) && (
    $gatewayParams['gatewayLogs'] === 'on'
    || $gatewayParams['gatewayLogs'] === '1'
    || $gatewayParams['gatewayLogs'] === true
);

$systemUrl = rtrim((string) ($gatewayParams['systemurl'] ?? ''), '/');
if ($systemUrl === '' && class_exists('WHMCS\\Config\\Setting')) {
    try {
        $systemUrl = rtrim((string) \WHMCS\Config\Setting::getValue('SystemURL'), '/');
    } catch (\Throwable $e) {
        $systemUrl = '';
    }
}
if ($systemUrl === '' && !empty($_SERVER['HTTP_HOST'])) {
    $isHttps = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') || ((int) ($_SERVER['SERVER_PORT'] ?? 0) === 443);
    $reqScript = str_replace('\\', '/', (string) ($_SERVER['SCRIPT_NAME'] ?? ''));
    $baseDir = preg_replace('#/modules/gateways/callback/[^/]+$#', '', $reqScript);
    $systemUrl = ($isHttps ? 'https' : 'http') . '://' . $_SERVER['HTTP_HOST'] . rtrim((string) $baseDir, '/');
}

$buildInvoiceUrl = function ($invoiceId, $extraQuery = '') use ($systemUrl) {
    $base = $systemUrl !== '' ? $systemUrl . '/viewinvoice.php' : '../../../viewinvoice.php';
    $qs = 'id=' . (int) $invoiceId;
    if ($extraQuery !== '') {
        $qs .= '&' . ltrim($extraQuery, '&');
    }
    return $base . '?' . $qs;
};

$renderNoticeAndExit = function ($title, $message, $invoiceId = 0, $httpStatus = 400) use ($buildInvoiceUrl) {
    http_response_code($httpStatus);
    $safeTitle = htmlspecialchars((string) $title, ENT_QUOTES, 'UTF-8');
    $safeMsg = htmlspecialchars((string) $message, ENT_QUOTES, 'UTF-8');
    $backHref = $invoiceId > 0
        ? htmlspecialchars($buildInvoiceUrl($invoiceId), ENT_QUOTES, 'UTF-8')
        : '../../../clientarea.php';

    echo '<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
        . '<title>' . $safeTitle . '</title>'
        . '<style>body{font-family:Inter,Arial,sans-serif;background:#f1f5f9;color:#0f172a;display:flex;align-items:center;justify-content:center;min-height:100vh;margin:0;padding:20px;}'
        . '.card{background:#fff;border-radius:14px;padding:28px;max-width:460px;width:100%;box-shadow:0 12px 32px rgba(15,23,42,.08);text-align:center;}'
        . 'h2{margin:0 0 10px;font-size:20px;}p{margin:0 0 20px;color:#475569;font-size:14px;line-height:1.5;}'
        . 'a.btn{display:inline-block;background:#0f172a;color:#fff;text-decoration:none;font-weight:600;padding:10px 20px;border-radius:8px;font-size:14px;}</style>'
        . '</head><body><div class="card"><h2>' . $safeTitle . '</h2><p>' . $safeMsg . '</p>'
        . '<a class="btn" href="' . $backHref . '">Return to Invoice</a></div></body></html>';
    exit;
};

$action = trim((string) ($_GET['action'] ?? ''));

$renderCheckoutPage = function (
    $invoiceId,
    $reference,
    $paymentUrl,
    $numericAmount,
    $currency,
    $customerEmail,
    $clientName,
    $phone
) use ($creds, $buildInvoiceUrl, $systemUrl) {
    if (isset($_SESSION) && is_array($_SESSION)) {
        $_SESSION['q4_rexpay_last_ref'] = (string) $reference;
        $_SESSION['q4_rexpay_last_inv'] = (int) $invoiceId;
    }
    $callbackBase = $systemUrl !== '' ? ($systemUrl . '/modules/gateways/callback/rexpay.php') : 'rexpay.php';
    $pollTs = time();
    $pollSig = rexpay_sign_ref_payload($invoiceId, $reference, $pollTs, (string) $creds['secretKey']);
    $pollUrl = $callbackBase . '?action=status&invoiceid=' . (int) $invoiceId . '&ref=' . rawurlencode($reference) . '&ts=' . $pollTs . '&sig=' . urlencode($pollSig);

    $amountFormatted = number_format((float) $numericAmount, 2, '.', '');
    if ($customerEmail === '' && class_exists('WHMCS\\Database\\Capsule')) {
        try {
            $cli = \WHMCS\Database\Capsule::table('tblinvoices as i')
                ->join('tblclients as c', 'i.userid', '=', 'c.id')
                ->where('i.id', (int) $invoiceId)
                ->select('c.email', 'c.firstname', 'c.lastname', 'c.phonenumber')
                ->first();
            if ($cli) {
                $customerEmail = trim((string) ($cli->email ?? ''));
                if ($clientName === '') {
                    $clientName = trim((string) (($cli->firstname ?? '') . ' ' . ($cli->lastname ?? '')));
                }
                if ($phone === '') {
                    $phone = trim((string) ($cli->phonenumber ?? ''));
                }
            }
        } catch (\Throwable $e) {
            // Optional lookup for Retry prefill.
        }
    }
    $retryEmail = $customerEmail !== '' ? $customerEmail : ('client' . (int) $invoiceId . '@q4iltd.com');
    $retryTs = time();
    $retrySig = rexpay_sign_init_payload((int) $invoiceId, $amountFormatted, $currency, $retryEmail, $retryTs, (string) $creds['secretKey']);
    $retryActionUrl = $callbackBase . '?action=init';

    $e = function ($v) {
        return htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8');
    };
    $safePayUrl = $e($paymentUrl);
    $safeBackUrl = $e($buildInvoiceUrl($invoiceId));
    $safeLogoUrl = $e(($systemUrl !== '' ? $systemUrl : '') . '/templates/q4i/assets/img/logo/q4i-logo-white.png');
    $safeRef = $e($reference);
    $safeAmount = $e($currency . ' ' . number_format((float) $numericAmount, 2));
    $pollUrlJson = json_encode($pollUrl, JSON_UNESCAPED_SLASHES);

    echo '<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
        . '<title>Complete RexPay Payment - Invoice #' . (int) $invoiceId . '</title>'
        . '<style>'
        . '*{box-sizing:border-box}body{margin:0;padding:24px 16px;font-family:Inter,-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,sans-serif;background:linear-gradient(135deg,#06142e 0%,#0b2b5e 100%);color:#0f172a;min-height:100vh;display:flex;align-items:center;justify-content:center}'
        . '.wrap{width:100%;max-width:500px;background:#fff;border-radius:18px;overflow:hidden;box-shadow:0 24px 60px rgba(2,12,32,.38)}'
        . '.hd{background:linear-gradient(135deg,#071a38 0%,#0d3b7a 100%);padding:22px 26px;display:flex;align-items:center;justify-content:space-between;gap:12px}'
        . '.hd img{height:34px;width:auto;display:block}.hd span{color:#bae6fd;font-size:12px;font-weight:700;letter-spacing:.04em;text-transform:uppercase}'
        . '.bd{padding:26px;text-align:center}'
        . '.amt{font-size:30px;font-weight:800;color:#0b2b5e;margin:4px 0 6px}.meta{font-size:13px;color:#64748b;margin-bottom:6px}'
        . '.meta code{background:#f1f5f9;color:#0f172a;padding:3px 7px;border-radius:6px;font-size:12px;font-weight:600}'
        . '.ref-note{font-size:11px;color:#94a3b8;margin-bottom:16px}'
        . '.btn-pay{display:inline-flex;align-items:center;justify-content:center;gap:8px;width:100%;padding:14px 20px;border-radius:12px;background:#00a859;color:#fff;font-size:16px;font-weight:700;text-decoration:none;box-shadow:0 10px 24px rgba(0,168,89,.28);transition:background .18s}'
        . '.btn-pay:hover{background:#008f4b}'
        . '.tip{margin-top:12px;padding:10px 12px;border-radius:10px;background:#f0f9ff;border:1px solid #bae6fd;font-size:12px;color:#075985;line-height:1.45}'
        . '.status-box{margin-top:16px;padding:14px 16px;border-radius:12px;background:#f8fafc;border:1px solid #e2e8f0;font-size:13px;color:#334155;line-height:1.5}'
        . '.status-box.ok{background:#ecfdf5;border-color:#6ee7b7;color:#065f46;font-weight:600}'
        . '.status-box.err{background:#fef2f2;border-color:#fecaca;color:#991b1b;font-weight:500}'
        . '.spin{display:inline-block;width:13px;height:13px;border:2px solid #cbd5e1;border-top-color:#0878f8;border-radius:50%;animation:sp .8s linear infinite;vertical-align:-2px;margin-right:6px}'
        . '@keyframes sp{to{transform:rotate(360deg)}}'
        . '.actions{margin-top:16px;display:flex;align-items:center;justify-content:center;gap:12px;flex-wrap:wrap;font-size:13px}'
        . '.btn-sec{background:#eef2ff;border:1px solid #c7d2fe;color:#1d4ed8;font-weight:600;padding:8px 14px;border-radius:8px;cursor:pointer;font-size:13px;text-decoration:none}'
        . '.btn-retry{background:#0b3a75;border:1px solid #0b3a75;color:#fff;font-weight:600;padding:9px 15px;border-radius:8px;cursor:pointer;font-size:13px}'
        . '.btn-retry.hidden{display:none}'
        . '.lnk{color:#64748b;text-decoration:underline}'
        . '</style></head><body>'
        . '<div class="wrap"><div class="hd"><img src="' . $safeLogoUrl . '" alt="Q4 Hosting"><span>RexPay Checkout</span></div>'
        . '<div class="bd"><div style="font-size:13px;font-weight:700;color:#64748b;text-transform:uppercase;letter-spacing:.05em">Invoice #' . (int) $invoiceId . '</div>'
        . '<div class="amt">' . $safeAmount . '</div>'
        . '<div class="meta">Reference: <code>' . $safeRef . '</code></div>'
        . '<div class="ref-note">RexPay URL codes encode this same reference automatically.</div>'
        . '<a href="' . $safePayUrl . '" target="_blank" rel="noopener noreferrer" id="rexpayLaunchBtn" class="btn-pay">Pay Now with RexPay &rarr;</a>'
        . '<div class="tip"><strong>Recommended:</strong> Select <strong>Account transfer</strong> or <strong>Card</strong> inside RexPay for fastest confirmation. For <strong>OPay</strong>, you can also return to the invoice and pay via <strong>Paystack</strong>.</div>'
        . '<div id="rexpayStatusBox" class="status-box"><span class="spin" id="rexpaySpinner"></span><span id="rexpayStatusText">Click above to pay in a new tab, then keep this page open &mdash; we automatically confirm payments and credit your invoice.</span></div>'
        . '<div class="actions">'
        . '<button type="button" id="rexpayCheckNowBtn" class="btn-sec">I Have Paid &mdash; Verify Now</button>'
        . '<form method="post" action="' . $e($retryActionUrl) . '" id="rexpayRetryForm" style="margin:0;display:inline;">'
        . '<input type="hidden" name="invoiceid" value="' . (int) $invoiceId . '" />'
        . '<input type="hidden" name="amount" value="' . $e($amountFormatted) . '" />'
        . '<input type="hidden" name="currency" value="' . $e($currency) . '" />'
        . '<input type="hidden" name="email" value="' . $e($retryEmail) . '" />'
        . '<input type="hidden" name="name" value="' . $e($clientName) . '" />'
        . '<input type="hidden" name="phone" value="' . $e($phone) . '" />'
        . '<input type="hidden" name="ts" value="' . $e($retryTs) . '" />'
        . '<input type="hidden" name="sig" value="' . $e($retrySig) . '" />'
        . '<input type="hidden" name="retry" value="1" />'
        . '<button type="submit" id="rexpayRetryBtn" class="btn-retry hidden">Try Again (New Attempt)</button>'
        . '</form>'
        . '<a href="' . $safePayUrl . '" id="rexpaySameTabLink" class="lnk">Open in this tab</a>'
        . '<a href="' . $safeBackUrl . '" id="rexpayBackLink" class="lnk">Back to Invoice / Other Methods</a>'
        . '</div></div></div>'
        . '<script>(function(){var u=' . $pollUrlJson . ',box=document.getElementById("rexpayStatusBox"),txt=document.getElementById("rexpayStatusText"),sp=document.getElementById("rexpaySpinner"),btn=document.getElementById("rexpayCheckNowBtn"),retryBtn=document.getElementById("rexpayRetryBtn"),done=false,busy=false,timer=null;'
        . 'function stopTimer(){if(timer){clearInterval(timer);timer=null;}}'
        . 'function poll(manual){if(done||busy)return;busy=true;if(manual&&txt)txt.textContent="Verifying payment status with RexPay...";'
        . 'fetch(u,{credentials:"same-origin"}).then(function(r){return r.json();}).then(function(d){busy=false;if(d&&d.status==="paid"&&d.redirectUrl){done=true;stopTimer();if(sp)sp.style.display="none";if(box)box.className="status-box ok";if(txt)txt.textContent="Payment confirmed! Crediting invoice and redirecting...";setTimeout(function(){window.location.href=d.redirectUrl;},900);}else if(d&&d.status==="failed"){stopTimer();if(sp)sp.style.display="none";if(box)box.className="status-box err";var ch=d.channel?(" ("+d.channel+")"):"";if(txt)txt.textContent="RexPay reported this attempt failed"+ch+": "+(d.message||"Transaction not successful")+". Click Try Again using Account transfer or Card, or go Back to Invoice to use Paystack.";if(retryBtn)retryBtn.className="btn-retry";}else if(manual&&txt){if(sp)sp.style.display="inline-block";if(box)box.className="status-box";txt.textContent="Payment not confirmed yet. Keep this tab open or check again in a few seconds after completing transfer.";}}).catch(function(){busy=false;});}'
        . 'if(btn)btn.addEventListener("click",function(){poll(true);});'
        . 'timer=setInterval(function(){poll(false);},3500);setTimeout(function(){poll(false);},900);'
        . '})();</script></body></html>';
    exit;
};

// =========================================================================
// 0. LIVE STATUS POLLING ENDPOINT (?action=status)
// =========================================================================
if ($action === 'status') {
    header('Content-Type: application/json; charset=UTF-8');
    $pollInv = (int) ($_GET['invoiceid'] ?? 0);
    $pollRef = trim((string) ($_GET['ref'] ?? ''));
    $pollTs = (int) ($_GET['ts'] ?? 0);
    $pollSig = trim((string) ($_GET['sig'] ?? ''));

    if ($pollInv <= 0 || $pollRef === '' || $pollTs <= 0 || abs(time() - $pollTs) > 86400 || $pollSig === '') {
        http_response_code(400);
        echo json_encode(array('status' => 'error', 'message' => 'Invalid status request.'));
        exit;
    }

    $expectedPollSig = rexpay_sign_ref_payload($pollInv, $pollRef, $pollTs, (string) $creds['secretKey']);
    if (!hash_equals($expectedPollSig, $pollSig)) {
        http_response_code(403);
        echo json_encode(array('status' => 'error', 'message' => 'Invalid signature.'));
        exit;
    }

    try {
        $invStatus = (string) \WHMCS\Database\Capsule::table('tblinvoices')->where('id', $pollInv)->value('status');
        if (strcasecmp($invStatus, 'Paid') === 0) {
            rexpay_mark_pending_status($pollRef, 'paid');
            echo json_encode(array(
                'status' => 'paid',
                'redirectUrl' => $buildInvoiceUrl($pollInv, 'paymentsuccess=true'),
            ));
            exit;
        }
    } catch (\Throwable $e) {
        // Continue to CPS verification check.
    }

    $outcome = rexpay_verify_and_credit_invoice($pollInv, $pollRef, $gatewayParams, false);
    if (($outcome['status'] ?? '') === 'paid' || ($outcome['status'] ?? '') === 'already_paid') {
        echo json_encode(array(
            'status' => 'paid',
            'transactionId' => $outcome['transactionId'] ?? $pollRef,
            'redirectUrl' => $buildInvoiceUrl($pollInv, 'paymentsuccess=true'),
        ));
        exit;
    }

    if (rexpay_is_definitive_failure($outcome)) {
        $vData = is_array($outcome['verifyData'] ?? null) ? $outcome['verifyData'] : array();
        $failChannel = strtoupper(trim((string) ($vData['channel'] ?? '')));
        $failMsg = trim((string) ($outcome['message'] ?? ($vData['responseDescription'] ?? 'Transaction not successful')));
        echo json_encode(array(
            'status' => 'failed',
            'responseCode' => $outcome['responseCode'] ?? '',
            'channel' => $failChannel,
            'message' => $failMsg !== '' ? $failMsg : 'Transaction not successful.',
        ));
        exit;
    }

    echo json_encode(array(
        'status' => 'pending',
        'responseCode' => $outcome['responseCode'] ?? '',
        'message' => 'Awaiting payment confirmation from RexPay.',
    ));
    exit;
}

// =========================================================================
// 0b. POST/REDIRECT/GET CHECKOUT VIEW (?action=checkout)
// =========================================================================
if ($action === 'checkout') {
    $chkInv = (int) ($_GET['invoiceid'] ?? 0);
    $chkRef = trim((string) ($_GET['ref'] ?? ''));
    $chkTs = (int) ($_GET['ts'] ?? 0);
    $chkSig = trim((string) ($_GET['sig'] ?? ''));

    if ($chkInv <= 0 || $chkRef === '' || $chkTs <= 0 || abs(time() - $chkTs) > 86400 || $chkSig === '') {
        header('Location: ' . $buildInvoiceUrl($chkInv));
        exit;
    }

    $expectedChkSig = rexpay_sign_ref_payload($chkInv, $chkRef, $chkTs, (string) $creds['secretKey']);
    if (!hash_equals($expectedChkSig, $chkSig)) {
        $renderNoticeAndExit('Invalid Request', 'Could not verify the checkout session signature. Please return to your invoice and try again.', $chkInv, 403);
    }

    try {
        $invStatus = (string) \WHMCS\Database\Capsule::table('tblinvoices')->where('id', $chkInv)->value('status');
        if (strcasecmp($invStatus, 'Paid') === 0) {
            header('Location: ' . $buildInvoiceUrl($chkInv, 'paymentsuccess=true'));
            exit;
        }
        $pendingRow = \WHMCS\Database\Capsule::table('mod_rexpay_pending')
            ->where('invoice_id', $chkInv)
            ->where('reference', $chkRef)
            ->first();
    } catch (\Throwable $e) {
        $pendingRow = null;
    }

    $storedPayUrl = $pendingRow ? trim((string) ($pendingRow->payment_url ?? '')) : '';
    if (!$pendingRow || $storedPayUrl === '' || !filter_var($storedPayUrl, FILTER_VALIDATE_URL)) {
        header('Location: ' . $buildInvoiceUrl($chkInv));
        exit;
    }

    $renderCheckoutPage(
        $chkInv,
        $chkRef,
        $storedPayUrl,
        (float) $pendingRow->amount,
        strtoupper(trim((string) ($pendingRow->currency ?? 'NGN'))),
        '',
        '',
        ''
    );
}

// =========================================================================
// 1. INITIALIZE CHECKOUT REDIRECT (?action=init)
// =========================================================================
if ($action === 'init') {
    if (strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? '')) !== 'POST') {
        $fallbackInv = (int) ($_GET['invoiceid'] ?? 0);
        header('Location: ' . $buildInvoiceUrl($fallbackInv));
        exit;
    }

    $invoiceId = (int) ($_POST['invoiceid'] ?? 0);
    $amountFormatted = number_format((float) ($_POST['amount'] ?? 0), 2, '.', '');
    $currency = strtoupper(trim((string) ($_POST['currency'] ?? 'NGN')));
    $email = trim((string) ($_POST['email'] ?? ''));
    $clientName = trim((string) ($_POST['name'] ?? ''));
    $phone = trim((string) ($_POST['phone'] ?? ''));
    $ts = (int) ($_POST['ts'] ?? 0);
    $sig = trim((string) ($_POST['sig'] ?? ''));
    $isRetry = (($_POST['retry'] ?? '') === '1');

    if ($creds['username'] === '' || $creds['secretKey'] === '') {
        $renderNoticeAndExit('RexPay Not Configured', 'Gateway credentials are missing. Please contact support.', $invoiceId, 500);
    }

    if ($invoiceId <= 0 || (float) $amountFormatted <= 0 || $ts <= 0 || abs(time() - $ts) > 86400 || $sig === '') {
        $renderNoticeAndExit('Session Expired', 'This payment session has expired or is invalid. Please reload your invoice and try again.', $invoiceId, 400);
    }

    $expectedSig = rexpay_sign_init_payload($invoiceId, $amountFormatted, $currency, $email, $ts, $creds['secretKey']);
    if (!hash_equals($expectedSig, $sig)) {
        $renderNoticeAndExit('Invalid Request', 'Could not verify the payment request signature. Please reload your invoice and retry.', $invoiceId, 403);
    }

    $invoiceId = (int) checkCbInvoiceID($invoiceId, $gatewayParams['name']);
    $callbackBase = $systemUrl !== '' ? ($systemUrl . '/modules/gateways/callback/rexpay.php') : '';
    $numericAmount = round((float) $amountFormatted, 2);
    $customerEmail = $email !== '' ? $email : ('client' . $invoiceId . '@q4iltd.com');

    if ($clientName === '' && class_exists('WHMCS\\Database\\Capsule')) {
        try {
            $cli = \WHMCS\Database\Capsule::table('tblinvoices as i')
                ->join('tblclients as c', 'i.userid', '=', 'c.id')
                ->where('i.id', $invoiceId)
                ->select('c.firstname', 'c.lastname')
                ->first();
            if ($cli) {
                $clientName = trim((string) (($cli->firstname ?? '') . ' ' . ($cli->lastname ?? '')));
            }
        } catch (\Throwable $e) {
            // Non-blocking fallback.
        }
    }

    if (!$isRetry) {
        $reusable = rexpay_find_reusable_pending_attempt($invoiceId, $numericAmount, $currency, 900);
        if ($reusable && filter_var((string) $reusable->payment_url, FILTER_VALIDATE_URL)) {
            $reuseCheck = rexpay_verify_and_credit_invoice($invoiceId, (string) $reusable->reference, $gatewayParams, false);
            $reuseState = (string) ($reuseCheck['status'] ?? '');
            if ($reuseState === 'paid' || $reuseState === 'already_paid') {
                header('Location: ' . $buildInvoiceUrl($invoiceId, 'paymentsuccess=true'));
                exit;
            }
            if (rexpay_is_definitive_failure($reuseCheck)) {
                rexpay_mark_pending_status((string) $reusable->reference, 'failed');
            } else {
                if (isset($_SESSION) && is_array($_SESSION)) {
                    $_SESSION['q4_rexpay_last_ref'] = (string) $reusable->reference;
                    $_SESSION['q4_rexpay_last_inv'] = (int) $invoiceId;
                }
                $chkTs = time();
                $chkSig = rexpay_sign_ref_payload($invoiceId, (string) $reusable->reference, $chkTs, (string) $creds['secretKey']);
                $checkoutUrl = $callbackBase . '?action=checkout&invoiceid=' . $invoiceId
                    . '&ref=' . rawurlencode((string) $reusable->reference)
                    . '&ts=' . $chkTs
                    . '&sig=' . urlencode($chkSig);
                header('Location: ' . $checkoutUrl);
                exit;
            }
        }
    }

    $reference = rexpay_generate_reference($refPrefix, $invoiceId);
    $callbackUrl = $callbackBase !== ''
        ? ($callbackBase . '?invoiceid=' . $invoiceId . '&q4ref=' . rawurlencode($reference))
        : '';
    if (isset($_SESSION) && is_array($_SESSION)) {
        $_SESSION['q4_rexpay_last_ref'] = $reference;
        $_SESSION['q4_rexpay_last_inv'] = (int) $invoiceId;
    }

    $payload = array(
        'reference' => $reference,
        'customerReference' => $reference,
        'userId' => $customerEmail,
        'amount' => $numericAmount,
        'currency' => $currency,
        'email' => $customerEmail,
        'callbackUrl' => $callbackUrl,
        'callback_url' => $callbackUrl,
        'returnUrl' => $callbackUrl,
        'return_url' => $callbackUrl,
        'redirectUrl' => $callbackUrl,
        'redirect_url' => $callbackUrl,
        'metadata' => array(
            'email' => $customerEmail,
            'customerName' => $clientName !== '' ? $clientName : $customerEmail,
            'invoiceId' => (string) $invoiceId,
        ),
    );

    rexpay_save_pending_attempt($invoiceId, $reference, $numericAmount, $currency);

    $initRes = rexpay_api_post(
        $creds['baseUrl'],
        '/api/pgs/payment/v2/createPayment',
        $payload,
        $creds['username'],
        $creds['secretKey'],
        $creds['authMode']
    );

    $paymentUrl = '';
    if ($initRes['ok'] && is_array($initRes['data'])) {
        $paymentUrl = trim((string) ($initRes['data']['paymentUrl'] ?? ($initRes['data']['data']['paymentUrl'] ?? '')));
    }

    if ($paymentUrl !== '' && filter_var($paymentUrl, FILTER_VALIDATE_URL) && preg_match('#^https?://#i', $paymentUrl)) {
        if ($enableLogs) {
            logTransaction($gatewayParams['name'], array(
                'action' => 'createPayment',
                'endpoint' => $creds['baseUrl'] . '/api/pgs/payment/v2/createPayment',
                'invoiceId' => $invoiceId,
                'reference' => $reference,
                'amount' => $numericAmount,
                'currency' => $currency,
                'callbackUrl' => $callbackUrl,
                'paymentUrl' => $paymentUrl,
            ), 'Pending Redirect');
        }

        if (rexpay_attach_payment_url($reference, $paymentUrl)) {
            $chkTs = time();
            $chkSig = rexpay_sign_ref_payload($invoiceId, $reference, $chkTs, (string) $creds['secretKey']);
            $checkoutUrl = $callbackBase . '?action=checkout&invoiceid=' . $invoiceId
                . '&ref=' . rawurlencode($reference)
                . '&ts=' . $chkTs
                . '&sig=' . urlencode($chkSig);
            header('Location: ' . $checkoutUrl);
            exit;
        }

        $renderCheckoutPage(
            $invoiceId,
            $reference,
            $paymentUrl,
            $numericAmount,
            $currency,
            $customerEmail,
            $clientName,
            $phone
        );
    }

    rexpay_mark_pending_status($reference, 'init_failed');
    $errMsg = $initRes['error'] !== '' ? $initRes['error'] : 'RexPay did not return a payment checkout URL.';
    if ((int) ($initRes['httpCode'] ?? 0) === 400 && $currency !== 'NGN') {
        $errMsg .= ' (Sent currency ' . $currency . ' ' . $amountFormatted . '. If your RexPay merchant settles in NGN, enable "Convert To For Processing: NGN" under WHMCS Payment Gateways -> RexPay.)';
    }

    logTransaction($gatewayParams['name'], array(
        'action' => 'createPayment',
        'endpoint' => $creds['baseUrl'] . '/api/pgs/payment/v2/createPayment',
        'authMode' => $creds['authMode'],
        'usernameUsed' => $creds['username'],
        'invoiceId' => $invoiceId,
        'reference' => $reference,
        'request' => $payload,
        'httpCode' => $initRes['httpCode'] ?? 0,
        'error' => $errMsg,
        'response' => $initRes['data'] ?? $initRes['raw'],
    ), 'Initialize Failed');

    $renderNoticeAndExit('Unable to Start RexPay Checkout', $errMsg, $invoiceId, 502);
}

// =========================================================================
// 2. CALLBACK REDIRECT, SHARED-ACCOUNT WEBHOOK RELAY OR VERIFICATION
// =========================================================================
$rawInput = (string) @file_get_contents('php://input');
$jsonPayload = null;
if ($rawInput !== '') {
    $decodedInput = json_decode($rawInput, true);
    if (is_array($decodedInput)) {
        $jsonPayload = $decodedInput;
    }
}

$isWebhook = ($jsonPayload !== null && strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? '')) === 'POST');

$normalizedQuery = $_GET;
if (!empty($_SERVER['REQUEST_URI'])) {
    $uriQueryPos = strpos((string) $_SERVER['REQUEST_URI'], '?');
    if ($uriQueryPos !== false) {
        $rawQuery = substr((string) $_SERVER['REQUEST_URI'], $uriQueryPos + 1);
        $fixedQuery = str_replace('?', '&', $rawQuery);
        $parsedParams = array();
        parse_str($fixedQuery, $parsedParams);
        if (is_array($parsedParams)) {
            $normalizedQuery = array_merge($normalizedQuery, $parsedParams);
        }
    }
}

$cleanParam = function ($val) {
    $str = trim((string) $val);
    if ($str === '') {
        return '';
    }
    $parts = explode('?', $str, 2);
    return trim($parts[0]);
};

$reference = '';
if (is_array($jsonPayload)) {
    $dataNode = (isset($jsonPayload['data']) && is_array($jsonPayload['data'])) ? $jsonPayload['data'] : array();
    foreach (array('reference', 'transactionReference', 'paymentReference', 'paymentUrlReference') as $k) {
        if (!empty($jsonPayload[$k])) {
            $reference = $cleanParam($jsonPayload[$k]);
            break;
        }
        if (!empty($dataNode[$k])) {
            $reference = $cleanParam($dataNode[$k]);
            break;
        }
    }
}

if ($reference === '') {
    foreach (array('reference', 'transactionReference', 'paymentReference', 'trxref', 'q4ref') as $k) {
        if (!empty($normalizedQuery[$k])) {
            $reference = $cleanParam($normalizedQuery[$k]);
            break;
        }
        if (!empty($_POST[$k])) {
            $reference = $cleanParam($_POST[$k]);
            break;
        }
    }
}

$invoiceId = 0;
if (is_array($jsonPayload)) {
    $metaNode = $jsonPayload['metadata'] ?? ($jsonPayload['data']['metadata'] ?? array());
    if (is_array($metaNode) && !empty($metaNode['invoiceId'])) {
        $invoiceId = (int) $metaNode['invoiceId'];
    }
}
if ($invoiceId <= 0 && !empty($normalizedQuery['invoiceid'])) {
    $invoiceId = (int) $cleanParam($normalizedQuery['invoiceid']);
}
if ($invoiceId <= 0 && !empty($_POST['invoiceid'])) {
    $invoiceId = (int) $cleanParam($_POST['invoiceid']);
}

if (!$isWebhook && $reference === '' && isset($_SESSION) && is_array($_SESSION) && !empty($_SESSION['q4_rexpay_last_ref'])) {
    $reference = $cleanParam($_SESSION['q4_rexpay_last_ref']);
    if ($invoiceId <= 0 && !empty($_SESSION['q4_rexpay_last_inv'])) {
        $invoiceId = (int) $_SESSION['q4_rexpay_last_inv'];
    }
}

if (!$isWebhook && $reference === '' && isset($_SESSION) && is_array($_SESSION) && !empty($_SESSION['uid']) && class_exists('WHMCS\\Database\\Capsule')) {
    try {
        if (\WHMCS\Database\Capsule::schema()->hasTable('mod_rexpay_pending')) {
            $latestPending = \WHMCS\Database\Capsule::table('mod_rexpay_pending as p')
                ->join('tblinvoices as i', 'p.invoice_id', '=', 'i.id')
                ->where('i.userid', (int) $_SESSION['uid'])
                ->where('p.created_at', '>=', time() - 7200)
                ->whereIn('p.status', array('pending', 'paid'))
                ->orderBy('p.id', 'desc')
                ->select('p.reference', 'p.invoice_id')
                ->first();
            if ($latestPending) {
                $reference = trim((string) $latestPending->reference);
                if ($invoiceId <= 0) {
                    $invoiceId = (int) $latestPending->invoice_id;
                }
            }
        }
    } catch (\Throwable $e) {
        // Non-blocking fallback.
    }
}
$refParsedInvoiceId = rexpay_extract_invoice_id_from_ref($reference, $refPrefix);
if ($invoiceId <= 0 && $refParsedInvoiceId > 0) {
    $invoiceId = $refParsedInvoiceId;
}
if ($invoiceId <= 0 && $reference !== '' && class_exists('WHMCS\\Database\\Capsule')) {
    try {
        if (\WHMCS\Database\Capsule::schema()->hasTable('mod_rexpay_pending')) {
            $pendingInv = \WHMCS\Database\Capsule::table('mod_rexpay_pending')
                ->where('reference', $reference)
                ->value('invoice_id');
            if ($pendingInv) {
                $invoiceId = (int) $pendingInv;
            }
        }
    } catch (\Throwable $e) {
        // Fallback lookup failure is non-blocking.
    }
}

// Relay non-WHMCS webhooks if this callback serves as the shared dashboard Webhook URL.
if ($isWebhook && $reference !== '' && $invoiceId <= 0 && $refParsedInvoiceId <= 0) {
    $relayTarget = trim((string) ($gatewayParams['relayWebhookUrl'] ?? ''));
    if ($relayTarget !== '') {
        $contentType = trim((string) ($_SERVER['CONTENT_TYPE'] ?? 'application/json'));
        $relayRes = rexpay_forward_webhook($relayTarget, $rawInput, $contentType);
        if ($enableLogs) {
            logTransaction($gatewayParams['name'], array(
                'action' => 'relayWebhook',
                'reference' => $reference,
                'targetUrl' => $relayTarget,
                'httpCode' => $relayRes['httpCode'],
                'error' => $relayRes['error'],
            ), $relayRes['ok'] ? 'Relayed Other-App Webhook' : 'Relay Failed');
        }
        header('Content-Type: application/json');
        http_response_code($relayRes['ok'] ? 200 : 502);
        echo json_encode(array(
            'status' => $relayRes['ok'] ? 'relayed' : 'relay_failed',
            'reference' => $reference,
            'upstreamStatus' => $relayRes['httpCode'],
        ));
        exit;
    }

    header('Content-Type: application/json');
    http_response_code(200);
    echo json_encode(array('status' => 'ignored', 'reason' => 'Reference belongs to another app'));
    exit;
}

if ($reference === '' || $invoiceId <= 0) {
    logTransaction($gatewayParams['name'], array(
        'query' => $normalizedQuery,
        'webhook' => $jsonPayload,
    ), 'Callback Missing Reference');

    if ($isWebhook) {
        header('Content-Type: application/json');
        http_response_code(400);
        echo json_encode(array('status' => 'error', 'message' => 'Missing reference or invoice ID'));
        exit;
    }
    $renderNoticeAndExit('Verification Error', 'Transaction reference or invoice ID was not provided by the gateway.', $invoiceId, 400);
}

// Guard against substituting a transaction reference belonging to another invoice.
if ($refParsedInvoiceId > 0 && $refParsedInvoiceId !== $invoiceId) {
    logTransaction($gatewayParams['name'], array(
        'reference' => $reference,
        'claimedInvoiceId' => $invoiceId,
    ), 'Invoice Reference Mismatch');

    if ($isWebhook) {
        header('Content-Type: application/json');
        http_response_code(400);
        echo json_encode(array('status' => 'error', 'message' => 'Reference does not match invoice'));
        exit;
    }
    $renderNoticeAndExit('Verification Error', 'The transaction reference does not match this invoice.', $invoiceId, 400);
}

$verifyOutcome = rexpay_verify_and_credit_invoice($invoiceId, $reference, $gatewayParams, true);

if ($verifyOutcome['status'] === 'paid' || $verifyOutcome['status'] === 'already_paid') {
    if ($isWebhook) {
        header('Content-Type: application/json');
        http_response_code(200);
        echo json_encode(array(
            'status' => 'ok',
            'invoiceId' => $invoiceId,
            'transactionId' => $verifyOutcome['transactionId'] ?? $reference,
            'message' => $verifyOutcome['message'] ?? 'Payment recorded',
        ));
        exit;
    }
    header('Location: ' . $buildInvoiceUrl($invoiceId, 'paymentsuccess=true'));
    exit;
}

if ($verifyOutcome['status'] === 'unsuccessful') {
    if ($isWebhook) {
        header('Content-Type: application/json');
        http_response_code(200);
        echo json_encode(array(
            'status' => 'unsuccessful',
            'responseCode' => $verifyOutcome['responseCode'] ?? '',
            'message' => $verifyOutcome['message'] ?? 'Payment not completed',
        ));
        exit;
    }
    if (!rexpay_is_definitive_failure($verifyOutcome) && class_exists('WHMCS\\Database\\Capsule')) {
        try {
            if (\WHMCS\Database\Capsule::schema()->hasColumn('mod_rexpay_pending', 'payment_url')) {
                $pendingPayUrl = (string) \WHMCS\Database\Capsule::table('mod_rexpay_pending')
                    ->where('invoice_id', $invoiceId)
                    ->where('reference', $reference)
                    ->value('payment_url');
                if ($pendingPayUrl !== '') {
                    $chkTs = time();
                    $chkSig = rexpay_sign_ref_payload($invoiceId, $reference, $chkTs, (string) $creds['secretKey']);
                    $callbackBase = $systemUrl !== '' ? ($systemUrl . '/modules/gateways/callback/rexpay.php') : 'rexpay.php';
                    header('Location: ' . $callbackBase . '?action=checkout&invoiceid=' . $invoiceId . '&ref=' . rawurlencode($reference) . '&ts=' . $chkTs . '&sig=' . urlencode($chkSig));
                    exit;
                }
            }
        } catch (\Throwable $e) {
            // Fall through to invoice failed redirect.
        }
    }
    header('Location: ' . $buildInvoiceUrl($invoiceId, 'paymentfailed=true'));
    exit;
}

if ($isWebhook) {
    header('Content-Type: application/json');
    http_response_code(400);
    echo json_encode(array('status' => 'error', 'message' => $verifyOutcome['message'] ?? 'Verification failed'));
    exit;
}

$renderNoticeAndExit('Verification Error', $verifyOutcome['message'] ?? 'Could not verify this payment.', $invoiceId, 400);
