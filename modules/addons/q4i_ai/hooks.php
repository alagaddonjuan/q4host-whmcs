<?php

use Q4I\AiSuite\Q4iAiEngine;
use WHMCS\Database\Capsule;

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly.');
}

require_once __DIR__ . '/lib/Q4iAiEngine.php';
require_once __DIR__ . '/lib/Q4iThemeLang.php';

/**
 * Expose unified Q4I AI config & client domains cleanly to the frontend template.
 */
add_hook('ClientAreaPage', 1, function ($vars) {
    $settings = Q4iAiEngine::getSettings();
    $clientId = isset($_SESSION['uid']) ? (int) $_SESSION['uid'] : 0;
    $templateFile = strtolower((string) ($vars['templatefile'] ?? ''));

    // Persist currency selection on all marketing & WHMCS pages for both guests and signed-in visitors
    $reqCurrId = isset($_REQUEST['currency']) ? (int) $_REQUEST['currency'] : 0;
    if ($reqCurrId > 0) {
        try {
            $validCurr = Capsule::table('tblcurrencies')->where('id', $reqCurrId)->value('id');
            if ($validCurr) {
                $_SESSION['q4i_view_currency'] = (int) $validCurr;
                if ($clientId === 0) {
                    $_SESSION['currency'] = (int) $validCurr;
                }
            }
        } catch (\Throwable $e) {
        }
    }

    $clientBillingCurrId = 0;
    if ($clientId > 0) {
        $clientBillingCurrId = (int) ($vars['activeCurrency']['id'] ?? 0);
        if ($clientBillingCurrId <= 0) {
            try {
                $clientBillingCurrId = (int) (Capsule::table('tblclients')->where('id', $clientId)->value('currency') ?? 0);
            } catch (\Throwable $e) {
            }
        }
    }

    $viewCurrId = isset($_SESSION['q4i_view_currency']) ? (int) $_SESSION['q4i_view_currency'] : 0;
    if ($viewCurrId > 0) {
        $effectiveCurrId = $viewCurrId;
    } elseif ($clientId > 0) {
        $effectiveCurrId = $clientBillingCurrId;
    } else {
        $effectiveCurrId = (int) ($_SESSION['currency'] ?? ($vars['activeCurrency']['id'] ?? 0));
    }

    $catalog = Q4iAiEngine::getLiveFrontendCatalog($effectiveCurrId);
    $domainPrices = Q4iAiEngine::getLiveDomainPricing($effectiveCurrId);

    // Auto-select unambiguous default mode based on page context
    $defaultMode = 'advisor';
    if (strpos($templateFile, 'ticket') !== false || strpos($templateFile, 'knowledgebase') !== false || $templateFile === 'contact') {
        $defaultMode = 'support';
    } elseif ($clientId > 0 && (strpos($templateFile, 'clientarea') !== false || strpos($templateFile, 'domain') !== false)) {
        $defaultMode = 'diagnose';
    }

    $payload = [
        'q4iL' => \Q4I\AiSuite\Q4iThemeLang::resolve($vars),
        'q4iCurrencies' => $catalog['currencies'],
        'q4iActiveCurrency' => $catalog['active_currency'],
        'q4iLiveGroups' => $catalog['groups'],
        'q4iPlanSets' => $catalog['plan_sets'],
        'q4iStartingPrice' => $catalog['starting_price'],
        'q4iStartingCycle' => $catalog['starting_cycle'],
        'q4iDomainPrices' => $domainPrices,
        'q4iFxFromUsd' => $catalog['fx_from_usd'],
        'q4iAiConfig' => [
            'hubEnabled' => ($settings['enable_hub'] ?? 'on') === 'on',
            'inlineEnabled' => ($settings['enable_inline_advisor'] ?? 'on') === 'on',
            'diagnosticsEnabled' => ($settings['enable_client_diagnostics'] ?? 'on') === 'on',
            'defaultMode' => $defaultMode,
            'loggedIn' => $clientId > 0,
            'currencyId' => (int) ($catalog['active_currency']['id'] ?? 1),
            'clientDomains' => $clientId > 0 ? Q4iAiEngine::getClientDomains($clientId) : [],
        ],
    ];

    if (empty($vars['currencies'])) {
        $payload['currencies'] = $catalog['currencies'];
    }
    if (empty($vars['activeCurrency']) || ($clientId === 0 && !empty($_SESSION['currency']))) {
        $payload['activeCurrency'] = $catalog['active_currency'];
    }

    return $payload;
});

/**
 * Automatic Staff Triage & Draft Generation on New Support Tickets.
 */
add_hook('TicketOpen', 20, function ($vars) {
    $ticketId = (int) ($vars['ticketid'] ?? 0);
    if ($ticketId > 0) {
        Q4iAiEngine::triageTicket($ticketId);
    }
});

/**
 * Refresh AI Draft when customer submits a follow-up ticket reply.
 */
add_hook('TicketUserReply', 20, function ($vars) {
    $ticketId = (int) ($vars['ticketid'] ?? 0);
    if ($ticketId > 0) {
        Q4iAiEngine::triageTicket($ticketId);
    }
});

/**
 * Show pending AI reply draft & 1-click Approve/Send panel directly inside WHMCS Admin Ticket View.
 */
add_hook('AdminAreaViewTicketPage', 15, function ($vars) {
    $ticketId = (int) ($vars['ticketid'] ?? 0);
    if ($ticketId <= 0 || !Q4iAiEngine::tablesExist()) {
        return '';
    }

    try {
        $draft = Capsule::table(Q4iAiEngine::TABLE_QUEUE)
            ->where('type', 'ticket_reply')
            ->where('target_id', $ticketId)
            ->where('status', 'pending')
            ->orderBy('id', 'desc')
            ->first();

        if (!$draft) {
            return '';
        }

        if (empty($_SESSION['q4i_ai_admin_nonce'])) {
            $_SESSION['q4i_ai_admin_nonce'] = bin2hex(random_bytes(24));
        }
        $nonce = (string) $_SESSION['q4i_ai_admin_nonce'];

        return '<div style="margin:12px 0;padding:16px 18px;border-radius:10px;background:linear-gradient(135deg,#F0F7FF 0%,#FFFFFF 100%);border:1.5px solid #0878F8;box-shadow:0 6px 18px rgba(11,58,117,0.08);">
            <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:8px;">
                <strong style="color:#0B3A75;font-size:14px;"><i class="fas fa-sparkles" style="color:#0878F8;"></i> Q4I AI Suite — Suggested Ticket Reply (Awaiting Approval)</strong>
                <span class="label label-info">Suggested Priority: ' . htmlspecialchars((string) $draft->recommended_priority) . '</span>
            </div>
            <p style="font-size:12.5px;color:#374151;margin-bottom:8px;"><strong>Summary:</strong> ' . htmlspecialchars((string) $draft->ai_summary) . '</p>
            <form method="post" action="addonmodules.php?module=q4i_ai" style="margin:0;">
                <input type="hidden" name="q4i_nonce" value="' . htmlspecialchars($nonce) . '">
                <input type="hidden" name="draft_id" value="' . (int) $draft->id . '">
                <textarea name="draft_body" rows="4" class="form-control" style="margin-bottom:8px;">' . htmlspecialchars((string) $draft->draft_body) . '</textarea>
                <button type="submit" name="q4i_action" value="send_draft" class="btn btn-primary btn-sm"><i class="fas fa-paper-plane"></i> Approve &amp; Send Reply</button>
                <button type="submit" name="q4i_action" value="dismiss_draft" class="btn btn-default btn-sm">Dismiss</button>
                <a href="addonmodules.php?module=q4i_ai" class="btn btn-link btn-sm">Open Q4I AI Center</a>
            </form>
        </div>';
    } catch (\Throwable $e) {
        return '';
    }
});

/**
 * Daily Automated Overdue Invoice Churn Recovery Scanner.
 */
add_hook('DailyCronJob', 30, function ($vars) {
    Q4iAiEngine::scanOverdueInvoices(25);
});

/**
 * Derive a deterministic per-session admin nonce that works even when AdminAreaFooterOutput runs after session_write_close().
 */
function q4i_ai_admin_nonce(): string
{
    $adminId = (int) ($_SESSION['adminid'] ?? 0);
    $tkVal = (string) ($_SESSION['tkval'] ?? '');
    $sid = function_exists('session_id') ? (string) session_id() : '';
    return hash_hmac('sha256', $adminId . '|' . $tkVal . '|' . $sid . '|q4i_ai_inline_v2', __FILE__);
}

/**
 * Handle inline "Test AI Keys Now" AJAX call right inside System Settings -> Addon Modules.
 */
add_hook('AdminAreaPage', 1, function ($vars) {
    if (empty($_SESSION['adminid']) || (int) $_SESSION['adminid'] <= 0) {
        return;
    }

    if (empty($_SESSION['q4i_ai_admin_nonce'])) {
        $_SESSION['q4i_ai_admin_nonce'] = q4i_ai_admin_nonce();
    }

    if (
        ($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST' ||
        !isset($_POST['q4i_ai_inline_test'])
    ) {
        return;
    }

    while (ob_get_level() > 0) {
        @ob_end_clean();
    }
    header('Content-Type: application/json; charset=UTF-8');

    $expectedNonce = q4i_ai_admin_nonce();
    $sessionNonce = (string) ($_SESSION['q4i_ai_admin_nonce'] ?? '');
    $postedNonce = (string) ($_POST['q4i_nonce'] ?? '');
    $postedWhmcsToken = (string) ($_POST['token'] ?? '');
    $nativeWhmcsToken = function_exists('generate_token') ? (string) generate_token('plain') : '';

    $nonceValid =
        ($postedNonce !== '' && hash_equals($expectedNonce, $postedNonce)) ||
        ($sessionNonce !== '' && $postedNonce !== '' && hash_equals($sessionNonce, $postedNonce)) ||
        ($nativeWhmcsToken !== '' && $postedWhmcsToken !== '' && hash_equals($nativeWhmcsToken, $postedWhmcsToken));

    if (!$nonceValid) {
        echo json_encode(['ok' => false, 'error' => 'Admin session expired. Reload the page and retry.']);
        exit;
    }

    $saved = Q4iAiEngine::getSettings();
    $gKey = trim((string) ($_POST['gemini_key'] ?? ''));
    if ($gKey === '' || preg_match('/^\*+$/', $gKey) || strpos($gKey, '••••') !== false) {
        $gKey = trim((string) ($saved['gemini_api_key'] ?? ''));
    }
    $oKey = trim((string) ($_POST['openai_key'] ?? ''));
    if ($oKey === '' || preg_match('/^\*+$/', $oKey) || strpos($oKey, '••••') !== false) {
        $oKey = trim((string) ($saved['openai_api_key'] ?? ''));
    }

    $gModel = Q4iAiEngine::normalizeGeminiModel((string) ($_POST['gemini_model'] ?? $saved['gemini_model'] ?? 'gemini-4-hydrogen'));
    $oModel = Q4iAiEngine::normalizeOpenAiModel((string) ($_POST['openai_model'] ?? $saved['openai_model'] ?? 'gpt-6-luna'));

    $results = [];
    if ($gKey !== '') {
        $testSettings = array_merge($saved, [
            'ai_provider' => 'gemini',
            'gemini_api_key' => $gKey,
            'gemini_model' => $gModel,
        ]);
        $r = Q4iAiEngine::callLlm('Reply in 6 words confirming connection.', 'Test Q4I AI Suite connection.', $testSettings);
        $results['gemini'] = [
            'configured' => true,
            'ok' => !empty($r['ok']),
            'model' => $gModel,
            'latency_ms' => (int) ($r['latency_ms'] ?? 0),
            'message' => !empty($r['ok']) ? ($r['text'] ?? 'OK') : ($r['error'] ?? 'Failed'),
        ];
    } else {
        $results['gemini'] = ['configured' => false, 'ok' => false, 'model' => $gModel, 'message' => 'No Gemini API key entered/saved'];
    }

    if ($oKey !== '') {
        $testSettings = array_merge($saved, [
            'ai_provider' => 'openai',
            'openai_api_key' => $oKey,
            'openai_model' => $oModel,
        ]);
        $r = Q4iAiEngine::callLlm('Reply in 6 words confirming connection.', 'Test Q4I AI Suite connection.', $testSettings);
        $results['openai'] = [
            'configured' => true,
            'ok' => !empty($r['ok']),
            'model' => $oModel,
            'latency_ms' => (int) ($r['latency_ms'] ?? 0),
            'message' => !empty($r['ok']) ? ($r['text'] ?? 'OK') : ($r['error'] ?? 'Failed'),
        ];
    } else {
        $results['openai'] = ['configured' => false, 'ok' => false, 'model' => $oModel, 'message' => 'No OpenAI API key entered/saved'];
    }

    $anyOk = ($results['gemini']['ok'] || $results['openai']['ok']);
    Q4iAiEngine::logEvent('test', 0, 'Inline Configure key test', $results['gemini']['ok'] ? 'gemini' : ($results['openai']['ok'] ? 'openai' : 'local'), 0, $anyOk ? 'ok' : 'error');

    echo json_encode(['ok' => $anyOk, 'results' => $results], JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
    exit;
});

/**
 * Inject "Test AI Keys Now" + "Open Q4I AI Command Center" button directly into Addon Modules Configure screen.
 */
add_hook('AdminAreaFooterOutput', 20, function ($vars) {
    if (empty($_SESSION['adminid']) || strpos((string) ($_SERVER['SCRIPT_NAME'] ?? ''), 'configaddonmods.php') === false) {
        return '';
    }

    $nonce = json_encode(q4i_ai_admin_nonce());

    return '<script>
(function() {
    function injectQ4iTestRow() {
        if (document.getElementById("q4iInlineTestRow")) return;
        var anchor = document.querySelector("[name=\"fields[q4i_ai][brand_voice]\"]") || document.querySelector("[name^=\"fields[q4i_ai]\"]");
        if (!anchor) return;
        var row = anchor.closest("tr");
        if (!row || !row.parentNode) return;

        var testRow = document.createElement("tr");
        testRow.id = "q4iInlineTestRow";

        var tdLabel = document.createElement("td");
        tdLabel.className = "fieldlabel";
        tdLabel.textContent = "Live AI Key Test & Dashboard";

        var tdArea = document.createElement("td");
        tdArea.className = "fieldarea";

        var btnTest = document.createElement("button");
        btnTest.type = "button";
        btnTest.id = "q4iInlineTestBtn";
        btnTest.className = "btn btn-primary btn-sm";
        btnTest.innerHTML = "<i class=\"fas fa-plug\"></i> Test AI Keys Now";
        btnTest.style.marginRight = "8px";

        var btnDash = document.createElement("a");
        btnDash.href = "addonmodules.php?module=q4i_ai";
        btnDash.className = "btn btn-default btn-sm";
        btnDash.innerHTML = "<i class=\"fas fa-robot\"></i> Open Q4I AI Command Center";

        var out = document.createElement("div");
        out.id = "q4iInlineTestOut";
        out.style.marginTop = "8px";
        out.style.fontSize = "12.5px";

        tdArea.appendChild(btnTest);
        tdArea.appendChild(btnDash);
        tdArea.appendChild(out);
        testRow.appendChild(tdLabel);
        testRow.appendChild(tdArea);

        row.parentNode.insertBefore(testRow, row.nextSibling);

        btnTest.addEventListener("click", function() {
            btnTest.disabled = true;
            out.innerHTML = "<span class=\"text-info\"><i class=\"fas fa-spinner fa-spin\"></i> Testing Gemini &amp; OpenAI connection...</span>";

            var fd = new FormData();
            fd.append("q4i_ai_inline_test", "1");
            fd.append("q4i_nonce", ' . $nonce . ');
            var whmcsTok = document.querySelector("#frmConfigureAddonModules input[name=\"token\"], form input[name=\"token\"]");
            if (whmcsTok && whmcsTok.value) fd.append("token", whmcsTok.value);
            var gk = document.querySelector("[name=\"fields[q4i_ai][gemini_api_key]\"]");
            var gm = document.querySelector("[name=\"fields[q4i_ai][gemini_model]\"]");
            var ok = document.querySelector("[name=\"fields[q4i_ai][openai_api_key]\"]");
            var om = document.querySelector("[name=\"fields[q4i_ai][openai_model]\"]");
            if (gk) fd.append("gemini_key", gk.value);
            if (gm) fd.append("gemini_model", gm.value);
            if (ok) fd.append("openai_key", ok.value);
            if (om) fd.append("openai_model", om.value);

            fetch("configaddonmods.php", {
                method: "POST",
                credentials: "same-origin",
                body: fd
            })
            .then(function(r) { return r.json(); })
            .then(function(data) {
                btnTest.disabled = false;
                out.innerHTML = "";
                if (!data || !data.results) {
                    var err = document.createElement("div");
                    err.className = "alert alert-danger";
                    err.style.margin = "6px 0 0";
                    err.textContent = (data && data.error) || "Test failed.";
                    out.appendChild(err);
                    return;
                }
                ["gemini", "openai"].forEach(function(p) {
                    var info = data.results[p];
                    var line = document.createElement("div");
                    line.style.padding = "6px 10px";
                    line.style.marginTop = "4px";
                    line.style.borderRadius = "6px";
                    if (!info.configured) {
                        line.style.background = "#F3F4F6";
                        line.style.color = "#4B5563";
                        line.textContent = p.toUpperCase() + ": Not configured (" + info.message + ")";
                    } else if (info.ok) {
                        line.style.background = "#ECFDF5";
                        line.style.border = "1px solid #10B981";
                        line.style.color = "#065F46";
                        line.textContent = p.toUpperCase() + " (" + info.model + ") CONNECTED (" + info.latency_ms + " ms): " + info.message;
                    } else {
                        line.style.background = "#FEF2F2";
                        line.style.border = "1px solid #EF4444";
                        line.style.color = "#991B1B";
                        line.textContent = p.toUpperCase() + " (" + info.model + ") FAILED: " + info.message;
                    }
                    out.appendChild(line);
                });
            })
            .catch(function() {
                btnTest.disabled = false;
                out.textContent = "Network error while testing keys. Please try again.";
            });
        });
    }
    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", injectQ4iTestRow);
    } else {
        injectQ4iTestRow();
    }
})();
</script>';
});
