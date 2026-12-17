<?php

use Q4I\AiSuite\Q4iAiEngine;
use WHMCS\Database\Capsule;

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly.');
}

require_once __DIR__ . '/lib/Q4iAiEngine.php';

function q4i_ai_config(): array
{
    return [
        'name' => 'Q4I AI Suite',
        'description' => 'Unified AI Plan Advisor, Real-Time DNS/SSL Site Health Diagnostics, Knowledgebase Ticket Deflection, Staff Ticket Triage & Billing Recovery.',
        'version' => '1.1.0',
        'author' => 'Q4I Ltd',
        'language' => 'english',
        'fields' => [
            'ai_provider' => [
                'FriendlyName' => 'AI Provider Mode',
                'Type' => 'dropdown',
                'Options' => [
                    'auto' => 'Auto (Gemini primary, OpenAI fallback, Local smart fallback)',
                    'gemini' => 'Google Gemini API Only (with local fallback)',
                    'openai' => 'OpenAI API Only (with local fallback)',
                ],
                'Default' => 'auto',
                'Description' => 'Choose which AI backend powers natural-language recommendations, triage, and recovery drafts.',
            ],
            'gemini_api_key' => [
                'FriendlyName' => 'Google Gemini API Key',
                'Type' => 'password',
                'Size' => '64',
                'Default' => '',
                'Description' => 'Optional. Leave blank to use OpenAI or the built-in local Q4 engine.',
            ],
            'gemini_model' => [
                'FriendlyName' => 'Gemini Model',
                'Type' => 'dropdown',
                'Options' => [
                    'gemini-4-hydrogen' => 'gemini-4-hydrogen (Recommended — Fast & Balanced)',
                    'gemini-3.5-flash-lite' => 'gemini-3.5-flash-lite (Ultra-Fast, Lowest Cost)',
                    'gemini-4-argon' => 'gemini-4-argon (Efficient Reasoning)',
                    'gemini-4-neon' => 'gemini-4-neon (Frontier Speed — Paid Tier)',
                    'gemini-4-carbon' => 'gemini-4-carbon (Deepest Frontier Reasoning)',
                ],
                'Default' => 'gemini-4-hydrogen',
                'Description' => 'Current active Gemini model (uses Interactions API; legacy gemini-2.x auto-routes to gemini-4-hydrogen).',
            ],
            'openai_api_key' => [
                'FriendlyName' => 'OpenAI API Key',
                'Type' => 'password',
                'Size' => '64',
                'Default' => '',
                'Description' => 'Optional fallback or primary OpenAI key.',
            ],
            'openai_model' => [
                'FriendlyName' => 'OpenAI Model',
                'Type' => 'dropdown',
                'Options' => [
                    'gpt-6-luna' => 'gpt-6-luna (Recommended — Fast & Cost-Efficient)',
                    'gpt-6.1-terra' => 'gpt-6.1-terra (Fast General Purpose)',
                    'gpt-6.2-sol' => 'gpt-6.2-sol (Default Engineering Workhorse)',
                    'gpt-6.2-astra' => 'gpt-6.2-astra (Highest Reasoning Tier)',
                ],
                'Default' => 'gpt-6-luna',
                'Description' => 'Current active OpenAI model (uses Responses API; legacy gpt-4* auto-routes to gpt-6-luna).',
            ],
            'enable_hub' => [
                'FriendlyName' => 'Floating Glass AI Hub',
                'Type' => 'yesno',
                'Default' => 'yes',
                'Description' => 'Show the unified Q4I AI Assistant dock across frontend and Client Area pages.',
            ],
            'enable_inline_advisor' => [
                'FriendlyName' => 'Contextual Page Embeds',
                'Type' => 'yesno',
                'Default' => 'yes',
                'Description' => 'Show unambiguous AI triggers inside Pricing, Client Area Quick Launch, and Submit Ticket.',
            ],
            'enable_client_diagnostics' => [
                'FriendlyName' => 'Client Area DNS & SSL Diagnostics',
                'Type' => 'yesno',
                'Default' => 'yes',
                'Description' => 'Allow logged-in clients and visitors to run live DNS, HTTPS, and SSL certificate checks.',
            ],
            'enable_ticket_triage' => [
                'FriendlyName' => 'Support Ticket Triage & Drafts',
                'Type' => 'yesno',
                'Default' => 'yes',
                'Description' => 'Summarize new/replied tickets and queue a ready-to-send draft reply for staff approval.',
            ],
            'auto_send_ticket_reply' => [
                'FriendlyName' => 'Auto-Send Ticket Replies',
                'Type' => 'yesno',
                'Default' => '',
                'Description' => 'UNCHECKED (Recommended): Staff approve & send drafts in 1 click. Check ONLY if you want automatic public replies.',
            ],
            'enable_churn_recovery' => [
                'FriendlyName' => 'Overdue Invoice Recovery Queue',
                'Type' => 'yesno',
                'Default' => 'yes',
                'Description' => 'Scan unpaid overdue invoices daily and prepare personalized renewal recovery drafts.',
            ],
            'auto_send_churn_email' => [
                'FriendlyName' => 'Auto-Send Recovery Emails',
                'Type' => 'yesno',
                'Default' => '',
                'Description' => 'UNCHECKED (Recommended): Admins review recovery emails before sending.',
            ],
            'brand_voice' => [
                'FriendlyName' => 'Brand Voice & Instructions',
                'Type' => 'textarea',
                'Rows' => '3',
                'Cols' => '60',
                'Default' => 'Helpful, concise, senior cloud hosting engineer at Q4 Hosting. Never invent prices or features not listed in context.',
                'Description' => 'System tone applied across all AI outputs. Remember to tick Full Administrator under Access Control below, save, then use the Live Test button or open Addons -> Q4I AI Suite.',
            ],
        ],
    ];
}

function q4i_ai_activate(): array
{
    try {
        Q4iAiEngine::ensureTables();
        return [
            'status' => 'success',
            'description' => 'Q4I AI Suite activated and database queue/audit tables initialized cleanly.',
        ];
    } catch (\Throwable $e) {
        return [
            'status' => 'error',
            'description' => 'Unable to activate Q4I AI Suite: ' . $e->getMessage(),
        ];
    }
}

function q4i_ai_deactivate(): array
{
    return [
        'status' => 'success',
        'description' => 'Q4I AI Suite deactivated cleanly (queued history tables retained safely).',
    ];
}

function q4i_ai_upgrade(array $vars): void
{
    Q4iAiEngine::ensureTables();
    try {
        $currGemini = (string) Capsule::table('tbladdonmodules')
            ->where('module', Q4iAiEngine::MODULE_NAME)
            ->where('setting', 'gemini_model')
            ->value('value');
        $normGemini = Q4iAiEngine::normalizeGeminiModel($currGemini);
        if ($currGemini !== '' && $normGemini !== $currGemini) {
            Capsule::table('tbladdonmodules')
                ->where('module', Q4iAiEngine::MODULE_NAME)
                ->where('setting', 'gemini_model')
                ->update(['value' => $normGemini]);
        }
        $currOpenAi = (string) Capsule::table('tbladdonmodules')
            ->where('module', Q4iAiEngine::MODULE_NAME)
            ->where('setting', 'openai_model')
            ->value('value');
        $normOpenAi = Q4iAiEngine::normalizeOpenAiModel($currOpenAi);
        if ($currOpenAi !== '' && $normOpenAi !== $currOpenAi) {
            Capsule::table('tbladdonmodules')
                ->where('module', Q4iAiEngine::MODULE_NAME)
                ->where('setting', 'openai_model')
                ->update(['value' => $normOpenAi]);
        }
    } catch (\Throwable $e) {
    }
}

function q4i_ai_output(array $vars): void
{
    Q4iAiEngine::ensureTables();
    $moduleLink = $vars['modulelink'] ?? 'addonmodules.php?module=q4i_ai';
    $settings = Q4iAiEngine::getSettings();

    if (empty($_SESSION['q4i_ai_admin_nonce'])) {
        $_SESSION['q4i_ai_admin_nonce'] = bin2hex(random_bytes(24));
    }
    $nonce = (string) $_SESSION['q4i_ai_admin_nonce'];

    $flash = '';
    $flashType = 'info';

    if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['q4i_action'])) {
        $postedNonce = (string) ($_POST['q4i_nonce'] ?? '');
        if (!hash_equals($nonce, $postedNonce)) {
            $flash = 'Security check failed. Please reload the page and try again.';
            $flashType = 'danger';
        } else {
            $action = (string) $_POST['q4i_action'];
            $draftId = (int) ($_POST['draft_id'] ?? 0);

            if ($action === 'send_draft' && $draftId > 0) {
                $draft = Capsule::table(Q4iAiEngine::TABLE_QUEUE)->where('id', $draftId)->first();
                if ($draft && $draft->status === 'pending') {
                    $finalBody = trim((string) ($_POST['draft_body'] ?? $draft->draft_body));
                    $ok = false;
                    $err = '';

                    if ($draft->type === 'ticket_reply' && function_exists('localAPI')) {
                        $res = localAPI('AddTicketReply', [
                            'ticketid' => (int) $draft->target_id,
                            'message' => $finalBody,
                            'status' => 'Answered',
                        ]);
                        $ok = (($res['result'] ?? '') === 'success');
                        $err = (string) ($res['message'] ?? '');
                    } elseif ($draft->type === 'billing_recovery' && function_exists('localAPI')) {
                        $res = localAPI('SendEmail', [
                            'id' => (int) $draft->client_id,
                            'customtype' => 'general',
                            'customsubject' => (string) $draft->subject,
                            'custommessage' => nl2br(htmlspecialchars($finalBody, ENT_QUOTES, 'UTF-8')),
                        ]);
                        $ok = (($res['result'] ?? '') === 'success');
                        $err = (string) ($res['message'] ?? '');
                    }

                    if ($ok) {
                        Capsule::table(Q4iAiEngine::TABLE_QUEUE)->where('id', $draftId)->update([
                            'status' => 'sent',
                            'draft_body' => $finalBody,
                            'actioned_at' => date('Y-m-d H:i:s'),
                        ]);
                        $flash = 'Draft #' . $draftId . ' approved and sent cleanly.';
                        $flashType = 'success';
                    } else {
                        $flash = 'Could not send draft #' . $draftId . ($err !== '' ? (': ' . $err) : '. Check WHMCS API permissions.');
                        $flashType = 'danger';
                    }
                }
            } elseif ($action === 'dismiss_draft' && $draftId > 0) {
                Capsule::table(Q4iAiEngine::TABLE_QUEUE)->where('id', $draftId)->update([
                    'status' => 'dismissed',
                    'actioned_at' => date('Y-m-d H:i:s'),
                ]);
                $flash = 'Draft #' . $draftId . ' dismissed.';
                $flashType = 'info';
            } elseif ($action === 'scan_overdue') {
                $created = Q4iAiEngine::scanOverdueInvoices(20);
                $flash = "Overdue invoice scan complete. Queued {$created} new billing recovery draft(s).";
                $flashType = 'success';
            } elseif ($action === 'test_provider') {
                $probe = Q4iAiEngine::callLlm(
                    'Reply with exactly 8 words confirming Q4I AI Suite connection is healthy.',
                    'Status check for Q4 Hosting WHMCS integration.',
                    $settings
                );
                if ($probe['ok']) {
                    $flash = 'Connected cleanly to ' . strtoupper($probe['provider']) . ' (' . htmlspecialchars($probe['model'] ?? '') . ', ' . $probe['latency_ms'] . ' ms): "' . htmlspecialchars($probe['text']) . '"';
                    $flashType = 'success';
                } else {
                    $flash = 'Fallback Active (no external key responded): ' . htmlspecialchars($probe['error'] ?? '');
                    $flashType = 'warning';
                }
                Q4iAiEngine::logEvent('test', 0, 'Admin provider test: ' . ($probe['provider'] ?? 'local'), $probe['provider'] ?? 'local', (int) ($probe['latency_ms'] ?? 0), $probe['ok'] ? 'ok' : 'fallback');
            }
        }
    }

    $tab = (string) ($_GET['tab'] ?? 'queue');
    $pendingCount = (int) Capsule::table(Q4iAiEngine::TABLE_QUEUE)->where('status', 'pending')->count();
    $sentCount = (int) Capsule::table(Q4iAiEngine::TABLE_QUEUE)->where('status', 'sent')->count();
    $advisorLogs = (int) Capsule::table(Q4iAiEngine::TABLE_LOGS)->where('mode', 'advisor')->count();
    $diagLogs = (int) Capsule::table(Q4iAiEngine::TABLE_LOGS)->where('mode', 'diagnose')->count();

    q4i_ai_upgrade($vars);
    $settings = Q4iAiEngine::getSettings();
    $hasGemini = trim($settings['gemini_api_key'] ?? '') !== '';
    $hasOpenAi = trim($settings['openai_api_key'] ?? '') !== '';
    $gLabel = 'Gemini (' . $settings['gemini_model'] . ')';
    $oLabel = 'OpenAI (' . $settings['openai_model'] . ')';
    $providerBadge = $hasGemini && $hasOpenAi
        ? ($gLabel . ' + ' . $oLabel . ' Ready')
        : ($hasGemini ? ($gLabel . ' Connected') : ($hasOpenAi ? ($oLabel . ' Connected') : 'Local Engine Only (No API Key)'));

    echo '<style>
        .q4i-admin-wrap { font-family: Inter, -apple-system, sans-serif; color: #1F2937; }
        .q4i-admin-hero { background: linear-gradient(125deg, #072348 0%, #0B3A75 55%, #0878F8 100%); color: #fff; border-radius: 14px; padding: 22px 26px; margin-bottom: 20px; display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 16px; }
        .q4i-admin-hero h2 { margin: 0 0 4px; font-weight: 800; color: #fff; font-size: 22px; }
        .q4i-admin-hero p { margin: 0; color: rgba(255,255,255,0.85); font-size: 13.5px; }
        .q4i-admin-stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(175px, 1fr)); gap: 14px; margin-bottom: 20px; }
        .q4i-admin-stat { background: #fff; border: 1px solid #D1D5DB; border-radius: 12px; padding: 16px; }
        .q4i-admin-stat .num { font-size: 26px; font-weight: 800; color: #0B3A75; line-height: 1.1; }
        .q4i-admin-stat .lbl { font-size: 12px; font-weight: 600; color: #6B7280; text-transform: uppercase; letter-spacing: 0.04em; margin-top: 4px; }
        .q4i-draft-card { background: #fff; border: 1px solid #D1D5DB; border-radius: 12px; padding: 18px; margin-bottom: 14px; box-shadow: 0 4px 12px rgba(11,58,117,0.04); }
        .q4i-draft-meta { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 10px; margin-bottom: 10px; padding-bottom: 10px; border-bottom: 1px solid #F1F5F9; }
        .q4i-pill { display: inline-block; padding: 3px 10px; border-radius: 999px; font-size: 11px; font-weight: 700; text-transform: uppercase; }
        .q4i-pill-ticket { background: #DBEAFE; color: #1E40AF; }
        .q4i-pill-billing { background: #FEF3C7; color: #92400E; }
        .q4i-tabs { display: flex; gap: 8px; margin-bottom: 18px; border-bottom: 2px solid #E5E7EB; padding-bottom: 10px; }
        .q4i-tab-btn { padding: 8px 16px; border-radius: 8px; font-weight: 600; font-size: 13.5px; text-decoration: none !important; color: #374151; background: #F8FAFC; border: 1px solid #E5E7EB; }
        .q4i-tab-btn.active { background: #0878F8; color: #fff !important; border-color: #0878F8; }
    </style>';

    echo '<div class="q4i-admin-wrap">';
    echo '<div class="q4i-admin-hero">';
    echo '<div><h2>Q4I AI Suite — Unified Command Center</h2><p>All 4 Q4 AI features in one place: Plan Advisor, Live DNS/SSL Diagnostics, Ticket Triage Drafts &amp; Overdue Recovery. Engine: <strong>' . htmlspecialchars($providerBadge) . '</strong></p></div>';
    echo '<div style="display:flex;gap:10px;flex-wrap:wrap;">';
    echo '<form method="post" action="' . htmlspecialchars($moduleLink) . '" style="margin:0;">
            <input type="hidden" name="q4i_nonce" value="' . htmlspecialchars($nonce) . '">
            <input type="hidden" name="q4i_action" value="test_provider">
            <button type="submit" class="btn btn-light btn-sm"><i class="fas fa-plug"></i> Test AI Connection</button>
          </form>';
    echo '<form method="post" action="' . htmlspecialchars($moduleLink) . '" style="margin:0;">
            <input type="hidden" name="q4i_nonce" value="' . htmlspecialchars($nonce) . '">
            <input type="hidden" name="q4i_action" value="scan_overdue">
            <button type="submit" class="btn btn-info btn-sm"><i class="fas fa-sync-alt"></i> Scan Overdue Invoices Now</button>
          </form>';
    echo '<a href="configaddonmods.php#q4i_ai" class="btn btn-outline-light btn-sm"><i class="fas fa-cog"></i> API Keys &amp; Toggles</a>';
    echo '</div></div>';

    if ($flash !== '') {
        echo '<div class="alert alert-' . htmlspecialchars($flashType) . '">' . $flash . '</div>';
    }

    echo '<div class="q4i-admin-stats">
        <div class="q4i-admin-stat"><div class="num">' . $pendingCount . '</div><div class="lbl">Pending Approval Drafts</div></div>
        <div class="q4i-admin-stat"><div class="num">' . $sentCount . '</div><div class="lbl">Sent AI Automations</div></div>
        <div class="q4i-admin-stat"><div class="num">' . $advisorLogs . '</div><div class="lbl">Plan Advisor Queries</div></div>
        <div class="q4i-admin-stat"><div class="num">' . $diagLogs . '</div><div class="lbl">DNS / SSL Health Scans</div></div>
    </div>';

    echo '<div class="q4i-tabs">
        <a href="' . htmlspecialchars($moduleLink) . '&tab=queue" class="q4i-tab-btn ' . ($tab === 'queue' ? 'active' : '') . '">Pending Drafts (' . $pendingCount . ')</a>
        <a href="' . htmlspecialchars($moduleLink) . '&tab=history" class="q4i-tab-btn ' . ($tab === 'history' ? 'active' : '') . '">Sent &amp; Dismissed History</a>
        <a href="' . htmlspecialchars($moduleLink) . '&tab=logs" class="q4i-tab-btn ' . ($tab === 'logs' ? 'active' : '') . '">Activity Logs</a>
    </div>';

    if ($tab === 'logs') {
        $logs = Capsule::table(Q4iAiEngine::TABLE_LOGS)->orderBy('id', 'desc')->limit(50)->get();
        echo '<div class="table-responsive"><table class="table table-bordered table-striped"><thead><tr>
            <th>Time</th><th>Mode</th><th>Client ID</th><th>Provider</th><th>Latency</th><th>Summary</th><th>Status</th>
        </tr></thead><tbody>';
        foreach ($logs as $log) {
            echo '<tr>
                <td>' . htmlspecialchars((string) $log->created_at) . '</td>
                <td><span class="label label-info">' . htmlspecialchars((string) $log->mode) . '</span></td>
                <td>' . ((int) $log->client_id > 0 ? '<a href="clientssummary.php?userid=' . (int) $log->client_id . '">#' . (int) $log->client_id . '</a>' : 'Guest') . '</td>
                <td>' . htmlspecialchars((string) $log->provider) . '</td>
                <td>' . (int) $log->latency_ms . ' ms</td>
                <td>' . htmlspecialchars((string) $log->summary) . '</td>
                <td>' . htmlspecialchars((string) $log->status) . '</td>
            </tr>';
        }
        if (count($logs) === 0) {
            echo '<tr><td colspan="7" class="text-center text-muted">No AI activity logged yet.</td></tr>';
        }
        echo '</tbody></table></div>';
    } elseif ($tab === 'history') {
        $items = Capsule::table(Q4iAiEngine::TABLE_QUEUE)
            ->whereIn('status', ['sent', 'dismissed'])
            ->orderBy('actioned_at', 'desc')
            ->limit(40)
            ->get();
        echo '<div class="table-responsive"><table class="table table-bordered table-striped"><thead><tr>
            <th>ID</th><th>Type</th><th>Client</th><th>Subject</th><th>Provider</th><th>Status</th><th>Actioned</th>
        </tr></thead><tbody>';
        foreach ($items as $it) {
            echo '<tr>
                <td>#' . (int) $it->id . '</td>
                <td>' . htmlspecialchars((string) $it->type) . '</td>
                <td>' . htmlspecialchars((string) $it->client_name) . '</td>
                <td>' . htmlspecialchars((string) $it->subject) . '</td>
                <td>' . htmlspecialchars((string) $it->provider_used) . '</td>
                <td><span class="label label-' . ($it->status === 'sent' ? 'success' : 'default') . '">' . htmlspecialchars((string) $it->status) . '</span></td>
                <td>' . htmlspecialchars((string) ($it->actioned_at ?? $it->created_at)) . '</td>
            </tr>';
        }
        if (count($items) === 0) {
            echo '<tr><td colspan="7" class="text-center text-muted">No sent or dismissed drafts yet.</td></tr>';
        }
        echo '</tbody></table></div>';
    } else {
        $drafts = Capsule::table(Q4iAiEngine::TABLE_QUEUE)
            ->where('status', 'pending')
            ->orderBy('id', 'desc')
            ->limit(30)
            ->get();
        if (count($drafts) === 0) {
            echo '<div class="alert alert-info">No pending AI drafts awaiting approval right now. New support tickets and overdue invoices appear here automatically for 1-click approval (unless auto-send is enabled).</div>';
        }
        foreach ($drafts as $d) {
            $isTicket = ($d->type === 'ticket_reply');
            $targetUrl = $isTicket
                ? ('supporttickets.php?action=view&id=' . (int) $d->target_id)
                : ('invoices.php?action=edit&id=' . (int) $d->target_id);
            echo '<div class="q4i-draft-card">';
            echo '<div class="q4i-draft-meta">';
            echo '<div>
                <span class="q4i-pill ' . ($isTicket ? 'q4i-pill-ticket' : 'q4i-pill-billing') . '">' . ($isTicket ? 'Ticket Draft' : 'Billing Recovery Draft') . '</span>
                <strong style="margin-left:8px;">' . htmlspecialchars((string) $d->subject) . '</strong>
                <span class="text-muted" style="margin-left:8px;">Client: ' . htmlspecialchars((string) $d->client_name) . '</span>
            </div>';
            echo '<div><a href="' . $targetUrl . '" target="_blank" class="btn btn-xs btn-default">Open Record #' . (int) $d->target_id . '</a></div>';
            echo '</div>';
            echo '<p style="font-size:13px;color:#4B5563;margin-bottom:10px;"><strong>AI Digest:</strong> ' . htmlspecialchars((string) $d->ai_summary) . ' <em>(Priority: ' . htmlspecialchars((string) $d->recommended_priority) . ' | Engine: ' . htmlspecialchars((string) $d->provider_used) . ')</em></p>';
            echo '<form method="post" action="' . htmlspecialchars($moduleLink) . '">
                <input type="hidden" name="q4i_nonce" value="' . htmlspecialchars($nonce) . '">
                <input type="hidden" name="draft_id" value="' . (int) $d->id . '">
                <textarea name="draft_body" rows="5" class="form-control" style="margin-bottom:10px;">' . htmlspecialchars((string) $d->draft_body) . '</textarea>
                <div style="display:flex;gap:8px;">
                    <button type="submit" name="q4i_action" value="send_draft" class="btn btn-success btn-sm"><i class="fas fa-paper-plane"></i> Approve &amp; Send Now</button>
                    <button type="submit" name="q4i_action" value="dismiss_draft" class="btn btn-default btn-sm">Dismiss</button>
                </div>
            </form>';
            echo '</div>';
        }
    }

    echo '</div>';
}
