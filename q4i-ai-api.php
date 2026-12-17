<?php

use Q4I\AiSuite\Q4iAiEngine;
use WHMCS\Database\Capsule;

define('CLIENTAREA', true);

require __DIR__ . '/init.php';
require_once __DIR__ . '/modules/addons/q4i_ai/lib/Q4iAiEngine.php';

header('Content-Type: application/json; charset=UTF-8');
header('X-Content-Type-Options: nosniff');
header('Cache-Control: no-store, no-cache, must-revalidate, max-age=0');

$respond = static function (array $payload, int $statusCode = 200): void {
    http_response_code($statusCode);
    echo json_encode($payload, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
    exit;
};

if (($_SERVER['REQUEST_METHOD'] ?? 'GET') !== 'POST') {
    $respond(['ok' => false, 'error' => 'Method not allowed. Use POST.'], 405);
}

// Same-origin defense against cross-site abuse
$fetchSite = strtolower((string) ($_SERVER['HTTP_SEC_FETCH_SITE'] ?? ''));
if ($fetchSite === 'cross-site') {
    $respond(['ok' => false, 'error' => 'Cross-origin requests are not allowed.'], 403);
}
if (!empty($_SERVER['HTTP_ORIGIN'])) {
    $originHost = parse_url((string) $_SERVER['HTTP_ORIGIN'], PHP_URL_HOST);
    $serverHost = preg_replace('/:\d+$/', '', (string) ($_SERVER['HTTP_HOST'] ?? ''));
    if ($originHost && $serverHost && strcasecmp($originHost, $serverHost) !== 0) {
        $respond(['ok' => false, 'error' => 'Origin mismatch blocked.'], 403);
    }
}

if (!Q4iAiEngine::checkRateLimit('q4i_ai', 20, 120)) {
    $respond(['ok' => false, 'error' => 'Too many AI requests in a short time. Please wait a minute and try again.'], 429);
}

try {
    $rawInput = file_get_contents('php://input');
    $input = [];
    if (is_string($rawInput) && trim($rawInput) !== '' && stripos((string) ($_SERVER['CONTENT_TYPE'] ?? ''), 'application/json') !== false) {
        $decoded = json_decode($rawInput, true);
        if (is_array($decoded)) {
            $input = $decoded;
        }
    }
    if (empty($input)) {
        $input = $_POST;
    }

    $action = strtolower(trim((string) ($input['action'] ?? '')));
    $clientId = isset($_SESSION['uid']) ? (int) $_SESSION['uid'] : 0;
    $currencyId = isset($_SESSION['currency']) ? (int) $_SESSION['currency'] : 0;
    if ($clientId === 0 && $currencyId <= 0 && !empty($input['currency_id'])) {
        $currencyId = (int) $input['currency_id'];
    }

    if ($clientId > 0 && $currencyId <= 0) {
        $currencyId = (int) (Capsule::table('tblclients')->where('id', $clientId)->value('currency') ?? 0);
    }

    // Strict WHMCS CSRF token check for authenticated actions
    $expectedToken = function_exists('generate_token') ? (string) generate_token('plain') : '';
    $providedToken = (string) ($input['token'] ?? ($_SERVER['HTTP_X_Q4I_TOKEN'] ?? ''));
    if ($clientId > 0 && $expectedToken !== '' && !hash_equals($expectedToken, $providedToken)) {
        $respond(['ok' => false, 'error' => 'Session token expired. Please refresh the page.'], 403);
    }

    $settings = Q4iAiEngine::getSettings();

    if ($action === 'advisor') {
        $query = substr(trim((string) ($input['query'] ?? '')), 0, 320);
        $workload = strtolower(trim((string) ($input['workload'] ?? 'website')));
        if (!in_array($workload, ['website', 'wordpress', 'ecommerce', 'vps', 'starter'], true)) {
            $workload = 'website';
        }
        $budget = strtolower(trim((string) ($input['budget'] ?? 'any')));
        if (!in_array($budget, ['any', 'starter', 'growth', 'scale'], true)) {
            $budget = 'any';
        }
        $res = Q4iAiEngine::recommendPlans($query, $workload, $budget, $currencyId, $clientId);
        $respond($res);
    }

    if ($action === 'diagnose') {
        if (($settings['enable_client_diagnostics'] ?? 'on') !== 'on') {
            $respond(['ok' => false, 'error' => 'Site Health Diagnostics is currently disabled in WHMCS Admin.'], 403);
        }
        $domain = substr(trim((string) ($input['domain'] ?? '')), 0, 253);
        $res = Q4iAiEngine::diagnoseDomain($domain, $clientId);
        $respond($res, ($res['ok'] ?? false) ? 200 : 400);
    }

    if ($action === 'support') {
        $question = substr(trim((string) ($input['question'] ?? '')), 0, 650);
        $res = Q4iAiEngine::deflectSupport($question, $clientId);
        $respond($res, ($res['ok'] ?? false) ? 200 : 400);
    }

    if ($action === 'client_domains') {
        if ($clientId <= 0) {
            $respond(['ok' => true, 'domains' => []]);
        }
        $respond(['ok' => true, 'domains' => Q4iAiEngine::getClientDomains($clientId)]);
    }

    $respond(['ok' => false, 'error' => 'Unknown Q4I AI action. Select Plan Advisor, Site Health, or Instant Help.'], 400);
} catch (\Throwable $e) {
    $respond(['ok' => false, 'error' => 'Unable to process AI request cleanly right now.'], 500);
}
