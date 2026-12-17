<?php

namespace Q4I\AiSuite;

use WHMCS\Database\Capsule;

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly.');
}

class Q4iAiEngine
{
    public const MODULE_NAME = 'q4i_ai';
    public const TABLE_QUEUE = 'mod_q4i_ai_queue';
    public const TABLE_LOGS = 'mod_q4i_ai_logs';

    /**
     * Load addon configuration from tbladdonmodules with safe defaults.
     */
    public static function getSettings(): array
    {
        $defaults = [
            'ai_provider' => 'auto',
            'gemini_api_key' => '',
            'gemini_model' => 'gemini-4-hydrogen',
            'openai_api_key' => '',
            'openai_model' => 'gpt-6-luna',
            'enable_hub' => 'on',
            'enable_inline_advisor' => 'on',
            'enable_client_diagnostics' => 'on',
            'enable_ticket_triage' => 'on',
            'auto_send_ticket_reply' => '',
            'enable_churn_recovery' => 'on',
            'auto_send_churn_email' => '',
            'brand_voice' => 'Helpful, concise, senior cloud hosting engineer at Q4 Hosting. Never invent prices or features not listed in context.',
        ];

        try {
            $rows = Capsule::table('tbladdonmodules')
                ->where('module', self::MODULE_NAME)
                ->pluck('value', 'setting');

            if ($rows) {
                foreach ($rows as $key => $val) {
                    $defaults[$key] = (string) $val;
                }
            }
        } catch (\Throwable $e) {
            // Addon may not be activated yet; fall back cleanly to defaults.
        }

        $defaults['gemini_model'] = self::normalizeGeminiModel($defaults['gemini_model']);
        $defaults['openai_model'] = self::normalizeOpenAiModel($defaults['openai_model']);

        return $defaults;
    }

    public static function normalizeGeminiModel(string $model): string
    {
        $m = strtolower(trim($model));
        if ($m === '' || preg_match('/^(gemini-1\.|gemini-2\.|gemini-3\.5-flash$|gemini-3\.6|gemini-3\.7|gemini-3\.8-flash$|gemini-3-flash)/', $m)) {
            if (strpos($m, 'flash-lite') !== false) {
                return 'gemini-3.5-flash-lite';
            }
            if (strpos($m, 'pro') !== false) {
                return 'gemini-4-argon';
            }
            return 'gemini-4-hydrogen';
        }
        return trim($model);
    }

    public static function normalizeOpenAiModel(string $model): string
    {
        $m = strtolower(trim($model));
        if ($m === '' || preg_match('/^(gpt-3\.5|gpt-4o|gpt-4\.|gpt-4-|gpt-5-mini|o1-|o3-|o4-)/', $m)) {
            return 'gpt-6-luna';
        }
        return trim($model);
    }

    public static function isModuleActive(): bool
    {
        try {
            $exists = Capsule::table('tbladdonmodules')
                ->where('module', self::MODULE_NAME)
                ->exists();
            return (bool) $exists;
        } catch (\Throwable $e) {
            return false;
        }
    }

    public static function tablesExist(): bool
    {
        try {
            $schema = Capsule::schema();
            return $schema->hasTable(self::TABLE_QUEUE) && $schema->hasTable(self::TABLE_LOGS);
        } catch (\Throwable $e) {
            return false;
        }
    }

    public static function ensureTables(): void
    {
        $schema = Capsule::schema();

        if (!$schema->hasTable(self::TABLE_QUEUE)) {
            $schema->create(self::TABLE_QUEUE, function ($table) {
                $table->increments('id');
                $table->string('type', 32)->index(); // 'ticket_reply' | 'billing_recovery'
                $table->string('status', 24)->default('pending')->index(); // 'pending' | 'sent' | 'dismissed'
                $table->integer('target_id')->default(0)->index(); // ticketid or invoiceid
                $table->integer('client_id')->default(0)->index();
                $table->string('client_name', 160)->default('');
                $table->string('subject', 255)->default('');
                $table->text('ai_summary')->nullable();
                $table->mediumText('draft_body')->nullable();
                $table->string('recommended_priority', 32)->default('Medium');
                $table->string('provider_used', 32)->default('local');
                $table->dateTime('created_at')->nullable();
                $table->dateTime('actioned_at')->nullable();
            });
        }

        if (!$schema->hasTable(self::TABLE_LOGS)) {
            $schema->create(self::TABLE_LOGS, function ($table) {
                $table->increments('id');
                $table->string('mode', 32)->index(); // advisor | diagnose | support | triage | billing | test
                $table->integer('client_id')->default(0)->index();
                $table->string('ip_hash', 64)->default('');
                $table->string('summary', 255)->default('');
                $table->string('provider', 32)->default('local');
                $table->integer('latency_ms')->default(0);
                $table->string('status', 24)->default('ok');
                $table->dateTime('created_at')->nullable();
            });
        }
    }

    public static function logEvent(
        string $mode,
        int $clientId,
        string $summary,
        string $provider = 'local',
        int $latencyMs = 0,
        string $status = 'ok'
    ): void {
        if (!self::tablesExist()) {
            return;
        }
        try {
            $ip = (string) ($_SERVER['REMOTE_ADDR'] ?? '');
            Capsule::table(self::TABLE_LOGS)->insert([
                'mode' => substr($mode, 0, 32),
                'client_id' => $clientId,
                'ip_hash' => $ip !== '' ? substr(hash('sha256', $ip . 'q4i_salt'), 0, 16) : '',
                'summary' => substr(trim($summary), 0, 250),
                'provider' => substr($provider, 0, 32),
                'latency_ms' => max(0, $latencyMs),
                'status' => substr($status, 0, 24),
                'created_at' => date('Y-m-d H:i:s'),
            ]);
        } catch (\Throwable $e) {
            // Never interrupt core UX on audit log failure.
        }
    }

    /**
     * Sliding-window session rate limit for public/client AI actions.
     */
    public static function checkRateLimit(string $bucket = 'api', int $maxRequests = 16, int $windowSec = 120): bool
    {
        if (session_status() !== PHP_SESSION_ACTIVE) {
            return true;
        }
        $now = time();
        $key = 'q4i_ai_rl_' . $bucket;
        $timestamps = isset($_SESSION[$key]) && is_array($_SESSION[$key]) ? $_SESSION[$key] : [];
        $timestamps = array_values(array_filter($timestamps, static function ($ts) use ($now, $windowSec) {
            return ($now - (int) $ts) < $windowSec;
        }));
        if (count($timestamps) >= $maxRequests) {
            $_SESSION[$key] = $timestamps;
            return false;
        }
        $timestamps[] = $now;
        $_SESSION[$key] = $timestamps;
        return true;
    }

    /**
     * Call configured AI provider (Gemini, OpenAI, or Auto fallback) with graceful local fallback.
     */
    public static function callLlm(string $systemPrompt, string $userPrompt, ?array $settings = null): array
    {
        $settings = $settings ?? self::getSettings();
        $mode = strtolower(trim($settings['ai_provider'] ?? 'auto'));
        $geminiKey = trim($settings['gemini_api_key'] ?? '');
        $openaiKey = trim($settings['openai_api_key'] ?? '');
        $geminiModel = self::normalizeGeminiModel((string) ($settings['gemini_model'] ?? 'gemini-4-hydrogen'));
        $openaiModel = self::normalizeOpenAiModel((string) ($settings['openai_model'] ?? 'gpt-6-luna'));

        $attempts = [];
        if ($mode === 'gemini') {
            if ($geminiKey !== '') {
                $attempts[] = ['provider' => 'gemini', 'key' => $geminiKey, 'model' => $geminiModel];
            }
        } elseif ($mode === 'openai') {
            if ($openaiKey !== '') {
                $attempts[] = ['provider' => 'openai', 'key' => $openaiKey, 'model' => $openaiModel];
            }
        } else {
            if ($geminiKey !== '') {
                $attempts[] = ['provider' => 'gemini', 'key' => $geminiKey, 'model' => $geminiModel];
            }
            if ($openaiKey !== '') {
                $attempts[] = ['provider' => 'openai', 'key' => $openaiKey, 'model' => $openaiModel];
            }
        }

        if (empty($attempts)) {
            return [
                'ok' => false,
                'provider' => 'local',
                'text' => '',
                'error' => 'No external LLM API key configured; using built-in Q4 deterministic engine.',
                'latency_ms' => 0,
            ];
        }

        $lastError = '';
        foreach ($attempts as $attempt) {
            $start = microtime(true);
            if ($attempt['provider'] === 'gemini') {
                $res = self::postGemini($attempt['key'], $attempt['model'], $systemPrompt, $userPrompt);
            } else {
                $res = self::postOpenAi($attempt['key'], $attempt['model'], $systemPrompt, $userPrompt);
            }
            $elapsed = (int) round((microtime(true) - $start) * 1000);
            if ($res['ok'] && $res['text'] !== '') {
                return [
                    'ok' => true,
                    'provider' => $attempt['provider'],
                    'model' => $attempt['model'],
                    'text' => $res['text'],
                    'error' => '',
                    'latency_ms' => $elapsed,
                ];
            }
            $lastError = $res['error'] ?: ($attempt['provider'] . ' request failed');
        }

        return [
            'ok' => false,
            'provider' => 'local',
            'text' => '',
            'error' => $lastError,
            'latency_ms' => 0,
        ];
    }

    private static function postGemini(string $apiKey, string $model, string $systemPrompt, string $userPrompt): array
    {
        if (!function_exists('curl_init')) {
            return ['ok' => false, 'text' => '', 'error' => 'PHP cURL extension is required.'];
        }
        $safeModel = preg_replace('/[^a-zA-Z0-9._-]/', '', self::normalizeGeminiModel($model));
        $url = 'https://generativelanguage.googleapis.com/v1/interactions';

        $payload = [
            'model' => $safeModel,
            'system_instruction' => $systemPrompt,
            'input' => $userPrompt,
            'store' => false,
            'generation_config' => [
                'thinking_level' => 'low',
            ],
        ];

        $ch = curl_init($url);
        curl_setopt_array($ch, [
            CURLOPT_POST => true,
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT => 18,
            CURLOPT_CONNECTTIMEOUT => 5,
            CURLOPT_HTTPHEADER => [
                'Content-Type: application/json',
                'x-goog-api-key: ' . $apiKey,
                'Api-Revision: 2026-05-20',
            ],
            CURLOPT_POSTFIELDS => json_encode($payload),
        ]);
        $raw = curl_exec($ch);
        $httpCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $curlErr = curl_error($ch);
        curl_close($ch);

        if ($raw === false || $curlErr !== '') {
            return ['ok' => false, 'text' => '', 'error' => 'Gemini connection error: ' . $curlErr];
        }

        $data = json_decode((string) $raw, true);
        if ($httpCode >= 400 || !is_array($data)) {
            $apiMsg = $data['error']['message'] ?? ('HTTP ' . $httpCode);
            return ['ok' => false, 'text' => '', 'error' => 'Gemini API error: ' . $apiMsg];
        }

        // Interactions API (Api-Revision: 2026-05-20) returns typed steps[] with model_output
        $text = '';
        if (!empty($data['steps']) && is_array($data['steps'])) {
            $parts = [];
            foreach ($data['steps'] as $step) {
                if (($step['type'] ?? '') === 'model_output' && !empty($step['content']) && is_array($step['content'])) {
                    foreach ($step['content'] as $cItem) {
                        if (($cItem['type'] ?? '') === 'text' && isset($cItem['text'])) {
                            $parts[] = (string) $cItem['text'];
                        }
                    }
                }
            }
            $text = trim(implode("\n", $parts));
        }

        // Defensive fallbacks across response formats
        if ($text === '' && !empty($data['outputs']) && is_array($data['outputs'])) {
            $last = end($data['outputs']);
            $text = trim((string) ($last['text'] ?? ($last['content'][0]['text'] ?? '')));
        }
        if ($text === '' && !empty($data['candidates'])) {
            $text = trim((string) ($data['candidates'][0]['content']['parts'][0]['text'] ?? ''));
        }

        if ($text === '') {
            return ['ok' => false, 'text' => '', 'error' => 'Empty response from Gemini Interactions API.'];
        }

        return ['ok' => true, 'text' => $text, 'error' => ''];
    }

    private static function postOpenAi(string $apiKey, string $model, string $systemPrompt, string $userPrompt): array
    {
        if (!function_exists('curl_init')) {
            return ['ok' => false, 'text' => '', 'error' => 'PHP cURL extension is required.'];
        }
        $safeModel = self::normalizeOpenAiModel($model);

        $payload = [
            'model' => $safeModel,
            'instructions' => $systemPrompt,
            'input' => $userPrompt,
            'store' => false,
        ];

        $ch = curl_init('https://api.openai.com/v1/responses');
        curl_setopt_array($ch, [
            CURLOPT_POST => true,
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT => 18,
            CURLOPT_CONNECTTIMEOUT => 5,
            CURLOPT_HTTPHEADER => [
                'Content-Type: application/json',
                'Authorization: Bearer ' . $apiKey,
            ],
            CURLOPT_POSTFIELDS => json_encode($payload),
        ]);
        $raw = curl_exec($ch);
        $httpCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $curlErr = curl_error($ch);
        curl_close($ch);

        if ($raw === false || $curlErr !== '') {
            return ['ok' => false, 'text' => '', 'error' => 'OpenAI connection error: ' . $curlErr];
        }

        $data = json_decode((string) $raw, true);
        if ($httpCode >= 400 || !is_array($data)) {
            $apiMsg = $data['error']['message'] ?? ('HTTP ' . $httpCode);
            return ['ok' => false, 'text' => '', 'error' => 'OpenAI API error: ' . $apiMsg];
        }

        $text = trim((string) ($data['output_text'] ?? ''));
        if ($text === '' && !empty($data['output']) && is_array($data['output'])) {
            $parts = [];
            foreach ($data['output'] as $outItem) {
                if (!empty($outItem['content']) && is_array($outItem['content'])) {
                    foreach ($outItem['content'] as $cItem) {
                        if (isset($cItem['text']) && in_array($cItem['type'] ?? 'output_text', ['output_text', 'text'], true)) {
                            $parts[] = (string) $cItem['text'];
                        }
                    }
                }
            }
            $text = trim(implode("\n", $parts));
        }

        if ($text === '') {
            return ['ok' => false, 'text' => '', 'error' => 'Empty response from OpenAI.'];
        }

        return ['ok' => true, 'text' => $text, 'error' => ''];
    }

    /**
     * Resolve active WHMCS currency record safely.
     */
    public static function getCurrencyRecord(int $currencyId = 0): array
    {
        try {
            if ($currencyId > 0) {
                $row = Capsule::table('tblcurrencies')->where('id', $currencyId)->first();
                if ($row) {
                    return (array) $row;
                }
            }
            $row = Capsule::table('tblcurrencies')->where('default', 1)->first();
            if (!$row) {
                $row = Capsule::table('tblcurrencies')->orderBy('id', 'asc')->first();
            }
            if ($row) {
                return (array) $row;
            }
        } catch (\Throwable $e) {
        }

        return ['id' => 1, 'code' => 'USD', 'prefix' => '$', 'suffix' => '', 'rate' => 1.0, 'default' => 1];
    }

    public static function getAllCurrencies(): array
    {
        try {
            $rows = Capsule::table('tblcurrencies')
                ->orderBy('default', 'desc')
                ->orderBy('id', 'asc')
                ->get();
            $out = [];
            foreach ($rows as $row) {
                $out[] = (array) $row;
            }
            if (!empty($out)) {
                return $out;
            }
        } catch (\Throwable $e) {
        }

        return [['id' => 1, 'code' => 'USD', 'prefix' => '$', 'suffix' => '', 'rate' => 1.0, 'default' => 1]];
    }

    public static function formatMoney(float $amount, array $currency, bool $includeSuffix = true): string
    {
        $prefix = trim((string) ($currency['prefix'] ?? '$'));
        if ($prefix === '') {
            $prefix = '$';
        }
        if (preg_match('/^[A-Za-z]{2,6}$/', $prefix)) {
            $prefix .= ' ';
        }
        $suffix = trim((string) ($currency['suffix'] ?? ''));
        $code = strtoupper(trim((string) ($currency['code'] ?? '')));
        $decimals = (abs($amount - round($amount)) < 0.005 && $amount >= 100) ? 0 : 2;
        $formatted = $prefix . number_format($amount, $decimals);

        if ($includeSuffix && $suffix !== '' && stripos(trim($prefix), $suffix) === false && strcasecmp(trim($prefix), $code) !== 0) {
            $formatted .= ' ' . $suffix;
        }
        return $formatted;
    }

    public static function getCurrencyConversionRatio(array $targetCurrency, array $sourceCurrency): float
    {
        $targetRate = (float) ($targetCurrency['rate'] ?? 1.0);
        $sourceRate = (float) ($sourceCurrency['rate'] ?? 1.0);
        if ($targetRate > 0 && $sourceRate > 0) {
            return $targetRate / $sourceRate;
        }
        return 1.0;
    }

    /**
     * Load live WHMCS product groups, plans, pricing & page-mapped plan sets in the active currency.
     */
    public static function getLiveFrontendCatalog(int $currencyId = 0): array
    {
        $currencies = self::getAllCurrencies();
        $activeCurrency = self::getCurrencyRecord($currencyId);
        $activeCurrId = (int) ($activeCurrency['id'] ?? 1);

        $defaultCurrency = $currencies[0] ?? $activeCurrency;
        $usdCurrency = null;
        foreach ($currencies as $c) {
            if (!empty($c['default'])) {
                $defaultCurrency = $c;
            }
            if (strtoupper((string) ($c['code'] ?? '')) === 'USD') {
                $usdCurrency = $c;
            }
        }
        if ($usdCurrency === null) {
            $usdCurrency = $defaultCurrency;
        }

        $defaultCurrId = (int) ($defaultCurrency['id'] ?? $activeCurrId);
        $fxFromDefault = self::getCurrencyConversionRatio($activeCurrency, $defaultCurrency);
        $fxFromUsd = self::getCurrencyConversionRatio($activeCurrency, $usdCurrency);

        $groupsById = [];
        $allProducts = [];
        $lowestPrice = null;
        $lowestCycle = '/mo';

        try {
            $groupRows = Capsule::table('tblproductgroups')
                ->where('hidden', '=', 0)
                ->orderBy('order', 'asc')
                ->orderBy('id', 'asc')
                ->get();

            foreach ($groupRows as $g) {
                $gid = (int) $g->id;
                $groupsById[$gid] = [
                    'id' => $gid,
                    'name' => trim(html_entity_decode(strip_tags((string) $g->name), ENT_QUOTES, 'UTF-8')),
                    'headline' => trim(html_entity_decode(strip_tags((string) ($g->headline ?? '')), ENT_QUOTES, 'UTF-8')),
                    'tagline' => trim(html_entity_decode(strip_tags((string) ($g->tagline ?? '')), ENT_QUOTES, 'UTF-8')),
                    'slug' => (string) ($g->slug ?? ''),
                    'url' => 'cart.php?gid=' . $gid,
                    'products' => [],
                    'starting_price' => '',
                    'starting_cycle' => '/mo',
                ];
            }

            $productRows = Capsule::table('tblproducts')
                ->where('hidden', '=', 0)
                ->where('retired', '=', 0)
                ->orderBy('order', 'asc')
                ->orderBy('id', 'asc')
                ->get();

            $currIds = array_values(array_unique([$activeCurrId, $defaultCurrId]));
            $pricingRows = Capsule::table('tblpricing')
                ->where('type', '=', 'product')
                ->whereIn('currency', $currIds)
                ->get();

            $pricingMap = [];
            foreach ($pricingRows as $pr) {
                $pricingMap[(int) $pr->relid][(int) $pr->currency] = (array) $pr;
            }

            $pickPrice = static function (array $activePr, array $defaultPr, string $col, float $ratio): float {
                if (isset($activePr[$col]) && (float) $activePr[$col] >= 0) {
                    return (float) $activePr[$col];
                }
                if (isset($defaultPr[$col]) && (float) $defaultPr[$col] >= 0) {
                    return round((float) $defaultPr[$col] * $ratio, 2);
                }
                return -1.0;
            };

            foreach ($productRows as $p) {
                $gid = (int) $p->gid;
                if (!isset($groupsById[$gid])) {
                    continue;
                }
                $pid = (int) $p->id;
                $paytype = strtolower((string) ($p->paytype ?? 'recurring'));
                $activePr = $pricingMap[$pid][$activeCurrId] ?? [];
                $defaultPr = $pricingMap[$pid][$defaultCurrId] ?? [];

                $monthly = $pickPrice($activePr, $defaultPr, 'monthly', $fxFromDefault);
                $quarterly = $pickPrice($activePr, $defaultPr, 'quarterly', $fxFromDefault);
                $semiannually = $pickPrice($activePr, $defaultPr, 'semiannually', $fxFromDefault);
                $annually = $pickPrice($activePr, $defaultPr, 'annually', $fxFromDefault);
                $biennially = $pickPrice($activePr, $defaultPr, 'biennially', $fxFromDefault);
                $triennially = $pickPrice($activePr, $defaultPr, 'triennially', $fxFromDefault);
                $setupFee = max(0.0, $pickPrice($activePr, $defaultPr, 'msetupfee', $fxFromDefault));

                $monthlyPriceStr = 'Free';
                $monthlyPriceShort = 'Free';
                $monthlyCycle = '/mo';
                $annualPriceStr = 'Free';
                $annualPriceShort = 'Free';
                $annualCycle = '/yr';
                $minAmount = 0.0;
                $minCycle = '/mo';
                $saveBadge = '';

                if ($paytype === 'free') {
                    $monthlyPriceStr = 'Free';
                    $monthlyPriceShort = 'Free';
                    $monthlyCycle = 'account';
                    $annualPriceStr = 'Free';
                    $annualPriceShort = 'Free';
                    $annualCycle = 'account';
                } elseif ($paytype === 'onetime') {
                    $val = max(0.0, $monthly);
                    $monthlyPriceStr = self::formatMoney($val, $activeCurrency);
                    $monthlyPriceShort = self::formatMoney($val, $activeCurrency, false);
                    $monthlyCycle = 'one-time';
                    $annualPriceStr = $monthlyPriceStr;
                    $annualPriceShort = $monthlyPriceShort;
                    $annualCycle = 'one-time';
                    $minAmount = $val;
                    $minCycle = 'once';
                } else {
                    $cycles = [
                        ['/month', $monthly, 1.0],
                        ['/quarter', $quarterly, 3.0],
                        ['/6 mos', $semiannually, 6.0],
                        ['/year', $annually, 12.0],
                        ['/2 yrs', $biennially, 24.0],
                        ['/3 yrs', $triennially, 36.0],
                    ];
                    $primaryFound = null;
                    foreach ($cycles as $c) {
                        if ($c[1] >= 0) {
                            $primaryFound = $c;
                            break;
                        }
                    }

                    if ($monthly >= 0) {
                        $monthlyPriceStr = self::formatMoney($monthly, $activeCurrency);
                        $monthlyPriceShort = self::formatMoney($monthly, $activeCurrency, false);
                        $monthlyCycle = '/month';
                        $minAmount = $monthly;
                        $minCycle = '/mo';
                    } elseif ($primaryFound !== null) {
                        $monthlyPriceStr = self::formatMoney($primaryFound[1], $activeCurrency);
                        $monthlyPriceShort = self::formatMoney($primaryFound[1], $activeCurrency, false);
                        $monthlyCycle = $primaryFound[0];
                        $minAmount = $primaryFound[1];
                        $minCycle = $primaryFound[0];
                    } else {
                        $monthlyPriceStr = 'Free';
                        $monthlyPriceShort = 'Free';
                        $monthlyCycle = '';
                    }

                    if ($annually >= 0) {
                        $annualPriceStr = self::formatMoney($annually, $activeCurrency);
                        $annualPriceShort = self::formatMoney($annually, $activeCurrency, false);
                        $annualCycle = '/year';
                        if ($monthly > 0 && $annually < ($monthly * 12.0)) {
                            $pct = (int) round((1.0 - ($annually / ($monthly * 12.0))) * 100.0);
                            if ($pct >= 5 && $pct <= 85) {
                                $saveBadge = 'Save ' . $pct . '%';
                            }
                        }
                        if ($monthly < 0) {
                            $minAmount = $annually;
                            $minCycle = '/yr';
                        }
                    } else {
                        $annualPriceStr = $monthlyPriceStr;
                        $annualPriceShort = $monthlyPriceShort;
                        $annualCycle = $monthlyCycle;
                    }
                }

                // Track lowest positive order price for hero banners
                if ($minAmount > 0 && ($lowestPrice === null || $minAmount < $lowestPrice)) {
                    $lowestPrice = $minAmount;
                    $lowestCycle = $minCycle;
                }

                // Parse HTML/text description into clean bullets
                $rawDesc = (string) ($p->description ?? '');
                $normalizedDesc = preg_replace('/<\/?(li|p|div|tr|br)\s*\/?>/i', "\n", $rawDesc);
                $rawLines = preg_split('/\r\n|\r|\n/', (string) $normalizedDesc) ?: [];
                $features = [];
                foreach ($rawLines as $ln) {
                    $clean = trim(preg_replace('/^[\s\-\*\x{2022}\x{2713}\x{2714}]+/u', '', html_entity_decode(strip_tags($ln), ENT_QUOTES, 'UTF-8')));
                    if ($clean !== '' && count($features) < 18) {
                        $features[] = $clean;
                    }
                }
                if (empty($features)) {
                    $features = [
                        'Instant Automated Provisioning',
                        'Free SSL Security Certificate',
                        '99.99% Uptime SLA Guarantee',
                        '24/7 Q4 Engineering Support',
                    ];
                }
                $tagline = $features[0] ?? 'High-speed managed hosting';

                $plan = [
                    'pid' => $pid,
                    'gid' => $gid,
                    'group_name' => $groupsById[$gid]['name'],
                    'currency_code' => strtoupper((string) ($activeCurrency['code'] ?? 'USD')),
                    'name' => trim(html_entity_decode(strip_tags((string) $p->name), ENT_QUOTES, 'UTF-8')),
                    'tagline' => $tagline,
                    'paytype' => $paytype,
                    'min_amount' => round($minAmount, 2),
                    'monthly_price' => $monthlyPriceStr,
                    'monthly_price_short' => $monthlyPriceShort,
                    'monthly_cycle' => $monthlyCycle,
                    'annual_price' => $annualPriceStr,
                    'annual_price_short' => $annualPriceShort,
                    'annual_cycle' => $annualCycle,
                    'setup_fee' => $setupFee > 0 ? self::formatMoney($setupFee, $activeCurrency, false) : '',
                    'save_badge' => $saveBadge,
                    'is_popular' => false,
                    'features' => $features,
                    'order_url' => 'cart.php?a=add&pid=' . $pid,
                ];

                $groupsById[$gid]['products'][] = $plan;
                $allProducts[] = $plan;
            }
        } catch (\Throwable $e) {
        }

        // Compute group-level lowest starting prices and mark middle plan as Popular
        $groups = [];
        foreach ($groupsById as $g) {
            if (empty($g['products'])) {
                continue;
            }
            $count = count($g['products']);
            $popularIdx = $count >= 3 ? 1 : 0;
            $gMin = null;
            $gCycle = '/mo';
            foreach ($g['products'] as $idx => &$gp) {
                if ($idx === $popularIdx) {
                    $gp['is_popular'] = true;
                }
                if ($gp['min_amount'] > 0 && ($gMin === null || $gp['min_amount'] < $gMin)) {
                    $gMin = $gp['min_amount'];
                    $gCycle = ($gp['monthly_cycle'] === '/month') ? '/mo' : $gp['monthly_cycle'];
                }
            }
            unset($gp);
            $g['starting_price'] = $gMin !== null ? self::formatMoney($gMin, $activeCurrency) : ($g['products'][0]['monthly_price'] ?? '');
            $g['starting_cycle'] = $gMin !== null ? $gCycle : ($g['products'][0]['monthly_cycle'] ?? '');
            $groups[] = $g;
        }

        $startingPriceStr = $lowestPrice !== null
            ? self::formatMoney($lowestPrice, $activeCurrency)
            : self::formatMoney(round(2.59 * $fxFromUsd, 2), $activeCurrency);

        $matchCategory = static function (array $groupList, string $pattern): array {
            $matched = [];
            foreach ($groupList as $g) {
                $hay = strtolower($g['name'] . ' ' . $g['headline'] . ' ' . $g['tagline']);
                if (preg_match($pattern, $hay)) {
                    foreach ($g['products'] as $pl) {
                        $matched[] = $pl;
                    }
                }
            }
            return $matched;
        };

        $hasCatalogProducts = !empty($allProducts);
        $buildSet = static function (array $plans, array $fallbackPlans, string $label, string $fallbackUrl, array $activeCurr, float $defaultUsd, float $fxUsd) use ($startingPriceStr, $lowestCycle, $hasCatalogProducts): array {
            $isMatched = !empty($plans);
            $finalPlans = $isMatched ? $plans : $fallbackPlans;
            $minAmt = null;
            $minCyc = '/mo';
            foreach ($finalPlans as $pl) {
                if ($pl['min_amount'] > 0 && ($minAmt === null || $pl['min_amount'] < $minAmt)) {
                    $minAmt = $pl['min_amount'];
                    $minCyc = ($pl['monthly_cycle'] === '/month') ? '/mo' : $pl['monthly_cycle'];
                }
            }
            $startPrice = $minAmt !== null
                ? self::formatMoney($minAmt, $activeCurr)
                : ($hasCatalogProducts ? $startingPriceStr : self::formatMoney(round($defaultUsd * $fxUsd, 2), $activeCurr));
            return [
                'matched' => $isMatched,
                'label' => $label,
                'group_url' => !empty($finalPlans) ? ('cart.php?gid=' . $finalPlans[0]['gid']) : $fallbackUrl,
                'starting_price' => $startPrice,
                'starting_cycle' => $minAmt !== null ? $minCyc : $lowestCycle,
                'plans' => array_slice($finalPlans, 0, 8),
            ];
        };

        // Pick up to 4 varied hosting plans for Homepage
        $homePlans = [];
        $seenPids = [];
        foreach ($groups as $g) {
            foreach (array_slice($g['products'], 0, 2) as $pl) {
                if (count($homePlans) < 4 && !isset($seenPids[$pl['pid']])) {
                    $homePlans[] = $pl;
                    $seenPids[$pl['pid']] = true;
                }
            }
        }
        foreach ($allProducts as $pl) {
            if (count($homePlans) < 4 && !isset($seenPids[$pl['pid']])) {
                $homePlans[] = $pl;
                $seenPids[$pl['pid']] = true;
            }
        }
        if (count($homePlans) >= 3) {
            foreach ($homePlans as $hi => &$hp) {
                $hp['is_popular'] = ($hi === 1);
            }
            unset($hp);
        }

        $fallback4 = array_slice($allProducts, 0, 4);
        $nvmeMatched = $matchCategory($groups, '/nvme/');
        $webMatched = $matchCategory($groups, '/\b(web|ssd|shared|cpanel|starter)\b/');
        $wpMatched = $matchCategory($groups, '/\b(wordpress|wp|woocommerce)\b/');
        $cloudMatched = $matchCategory($groups, '/\bcloud\b/');
        $vpsMatched = $matchCategory($groups, '/\b(vps|kvm|virtual)\b/');
        $dedMatched = $matchCategory($groups, '/\b(dedicated|bare|metal|server)\b/');

        $planSets = [
            'home' => $buildSet($homePlans, $fallback4, 'Live Hosting Plans', 'cart.php', $activeCurrency, 2.59, $fxFromUsd),
            'web' => $buildSet($webMatched, $fallback4, 'Web Hosting Plans', 'cart.php', $activeCurrency, 4.50, $fxFromUsd),
            'shared' => $buildSet($webMatched, $fallback4, 'Shared Hosting Plans', 'cart.php', $activeCurrency, 2.99, $fxFromUsd),
            'nvme' => $buildSet($nvmeMatched, $fallback4, 'NVMe Hosting Plans', 'cart.php', $activeCurrency, 6.50, $fxFromUsd),
            'wordpress' => $buildSet($wpMatched, $fallback4, 'WordPress Hosting Plans', 'cart.php', $activeCurrency, 5.50, $fxFromUsd),
            'cloud' => $buildSet($cloudMatched, $nvmeMatched ?: $fallback4, 'Cloud Hosting Plans', 'cart.php', $activeCurrency, 12.00, $fxFromUsd),
            'vps' => $buildSet($vpsMatched, $fallback4, 'VPS Hosting Plans', 'cart.php', $activeCurrency, 14.00, $fxFromUsd),
            'dedicated' => $buildSet($dedMatched, $fallback4, 'Dedicated Server Plans', 'cart.php', $activeCurrency, 89.00, $fxFromUsd),
        ];

        return [
            'currencies' => $currencies,
            'active_currency' => $activeCurrency,
            'fx_from_usd' => $fxFromUsd,
            'starting_price' => $startingPriceStr,
            'starting_cycle' => $lowestCycle,
            'groups' => $groups,
            'plan_sets' => $planSets,
        ];
    }

    /**
     * Load live domain registration & transfer pricing in the active currency from WHMCS tbldomainpricing.
     */
    public static function getLiveDomainPricing(int $currencyId = 0): array
    {
        $currencies = self::getAllCurrencies();
        $activeCurrency = self::getCurrencyRecord($currencyId);
        $activeCurrId = (int) ($activeCurrency['id'] ?? 1);

        $defaultCurrency = $currencies[0] ?? $activeCurrency;
        $usdCurrency = null;
        foreach ($currencies as $c) {
            if (!empty($c['default'])) {
                $defaultCurrency = $c;
            }
            if (strtoupper((string) ($c['code'] ?? '')) === 'USD') {
                $usdCurrency = $c;
            }
        }
        if ($usdCurrency === null) {
            $usdCurrency = $defaultCurrency;
        }
        $defaultCurrId = (int) ($defaultCurrency['id'] ?? $activeCurrId);
        $fxFromDefault = self::getCurrencyConversionRatio($activeCurrency, $defaultCurrency);
        $fxFromUsd = self::getCurrencyConversionRatio($activeCurrency, $usdCurrency);

        $byTld = [];
        try {
            $tlds = Capsule::table('tbldomainpricing')
                ->orderBy('order', 'asc')
                ->orderBy('id', 'asc')
                ->get();

            $currIds = array_values(array_unique([$activeCurrId, $defaultCurrId]));
            $prRows = Capsule::table('tblpricing')
                ->whereIn('type', ['domainregister', 'domaintransfer'])
                ->whereIn('currency', $currIds)
                ->get();

            $prMap = [];
            foreach ($prRows as $r) {
                $prMap[(int) $r->relid][(string) $r->type][(int) $r->currency] = (float) ($r->msetupfee ?? -1);
            }

            foreach ($tlds as $t) {
                $ext = strtolower(trim((string) $t->extension));
                if ($ext === '') {
                    continue;
                }
                if ($ext[0] !== '.') {
                    $ext = '.' . $ext;
                }
                $id = (int) $t->id;

                $regAmt = $prMap[$id]['domainregister'][$activeCurrId] ?? -1.0;
                if ($regAmt < 0 && isset($prMap[$id]['domainregister'][$defaultCurrId]) && $prMap[$id]['domainregister'][$defaultCurrId] >= 0) {
                    $regAmt = round($prMap[$id]['domainregister'][$defaultCurrId] * $fxFromDefault, 2);
                }

                $txAmt = $prMap[$id]['domaintransfer'][$activeCurrId] ?? -1.0;
                if ($txAmt < 0 && isset($prMap[$id]['domaintransfer'][$defaultCurrId]) && $prMap[$id]['domaintransfer'][$defaultCurrId] >= 0) {
                    $txAmt = round($prMap[$id]['domaintransfer'][$defaultCurrId] * $fxFromDefault, 2);
                }

                if ($regAmt < 0) {
                    continue;
                }

                $byTld[$ext] = [
                    'tld' => $ext,
                    'label' => strtoupper(ltrim($ext, '.')) . ' Domain',
                    'register' => self::formatMoney($regAmt, $activeCurrency),
                    'transfer' => $txAmt >= 0 ? self::formatMoney($txAmt, $activeCurrency) : self::formatMoney($regAmt, $activeCurrency),
                ];
            }
        } catch (\Throwable $e) {
        }

        $preferredOrder = ['.com', '.com.ng', '.ng', '.net', '.org', '.io'];
        $top = [];
        $used = [];
        foreach ($preferredOrder as $pref) {
            if (isset($byTld[$pref]) && count($top) < 4) {
                $top[] = $byTld[$pref];
                $used[$pref] = true;
            }
        }
        foreach ($byTld as $ext => $info) {
            if (count($top) >= 4) {
                break;
            }
            if (!isset($used[$ext])) {
                $top[] = $info;
                $used[$ext] = true;
            }
        }

        if (empty($top)) {
            $defaults = [
                ['.com', 'Popular', 11.99],
                ['.net', 'Tech Standard', 13.99],
                ['.org', 'Organizations', 12.99],
                ['.io', 'Developer Fav', 39.00],
            ];
            foreach ($defaults as $d) {
                $top[] = [
                    'tld' => $d[0],
                    'label' => $d[1],
                    'register' => self::formatMoney(round($d[2] * $fxFromUsd, 2), $activeCurrency),
                    'transfer' => self::formatMoney(round($d[2] * $fxFromUsd, 2), $activeCurrency),
                ];
            }
        }

        return [
            'top' => $top,
            'by_tld' => $byTld,
        ];
    }

    /**
     * Mode 1: Unambiguous Plan Advisor backed by live WHMCS product catalog + optional LLM polish.
     */
    public static function recommendPlans(
        string $query,
        string $workload = 'website',
        string $budgetTier = 'any',
        int $currencyId = 0,
        int $clientId = 0
    ): array {
        $start = microtime(true);
        $currency = self::getCurrencyRecord($currencyId);
        $currId = (int) ($currency['id'] ?? 1);

        $rows = Capsule::table('tblproducts as p')
            ->join('tblproductgroups as g', 'g.id', '=', 'p.gid')
            ->leftJoin('tblpricing as pr', function ($join) use ($currId) {
                $join->on('pr.relid', '=', 'p.id')
                    ->where('pr.type', '=', 'product')
                    ->where('pr.currency', '=', $currId);
            })
            ->where('p.hidden', '=', 0)
            ->where('g.hidden', '=', 0)
            ->where('p.retired', '=', 0)
            ->select([
                'p.id',
                'p.name',
                'p.description',
                'p.paytype',
                'g.name as group_name',
                'pr.monthly',
                'pr.quarterly',
                'pr.annually',
                'pr.msetupfee',
            ])
            ->orderBy('g.order', 'asc')
            ->orderBy('p.order', 'asc')
            ->orderBy('p.id', 'asc')
            ->limit(60)
            ->get();

        $needle = strtolower(trim($query . ' ' . $workload));
        $tokens = preg_split('/[^a-z0-9.]+/i', $needle, -1, PREG_SPLIT_NO_EMPTY) ?: [];

        // Detect domain candidate in query so user gets instant availability link if typed
        $detectedDomain = '';
        if (preg_match('/\b([a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\.(?:com|net|org|ng|com\.ng|io|co|uk|dev|ai|online|store|tech|xyz|app))\b/i', $query, $m)) {
            $detectedDomain = strtolower($m[1]);
        }

        $candidates = [];
        foreach ($rows as $row) {
            $monthly = (float) ($row->monthly ?? -1);
            $annually = (float) ($row->annually ?? -1);
            $displayPrice = 'Free';
            $cycleLabel = 'Free';
            $effectiveMonthly = 0.0;

            if ($row->paytype === 'onetime') {
                $effectiveMonthly = max(0.0, $monthly);
                $displayPrice = self::formatMoney($effectiveMonthly, $currency);
                $cycleLabel = 'one-time';
            } elseif ($monthly >= 0) {
                $effectiveMonthly = $monthly;
                $displayPrice = self::formatMoney($monthly, $currency);
                $cycleLabel = '/month';
            } elseif ($annually >= 0) {
                $effectiveMonthly = $annually / 12.0;
                $displayPrice = self::formatMoney($annually, $currency);
                $cycleLabel = '/year';
            } elseif ((float) ($row->quarterly ?? -1) >= 0) {
                $effectiveMonthly = ((float) $row->quarterly) / 3.0;
                $displayPrice = self::formatMoney((float) $row->quarterly, $currency);
                $cycleLabel = '/quarter';
            }

            $haystack = strtolower($row->name . ' ' . $row->group_name . ' ' . strip_tags((string) $row->description));
            $score = 10.0;

            foreach ($tokens as $tok) {
                if (strlen($tok) < 3) {
                    continue;
                }
                if (strpos($haystack, $tok) !== false) {
                    $score += 12.0;
                }
            }

            // Explicit workload intent weighting
            if ($workload === 'ecommerce' && preg_match('/cloud|business|pro|agba|growth|scale|vps|nvme|woocommerce/', $haystack)) {
                $score += 18.0;
            } elseif ($workload === 'wordpress' && preg_match('/wordpress|wp|web|shared|nvme|litespeed|agba|orient/', $haystack)) {
                $score += 18.0;
            } elseif ($workload === 'vps' && preg_match('/vps|cloud|dedicated|server|cpu|ram/', $haystack)) {
                $score += 22.0;
            } elseif ($workload === 'starter' && preg_match('/starter|basic|personal|jjc|light|shared|web/', $haystack)) {
                $score += 18.0;
            }

            // Budget weighting normalized via active currency rate so NGN/USD tiers evaluate fairly
            $allCurr = self::getAllCurrencies();
            $usdCurr = $allCurr[0] ?? $currency;
            foreach ($allCurr as $cr) {
                if (strtoupper((string) ($cr['code'] ?? '')) === 'USD') {
                    $usdCurr = $cr;
                    break;
                }
            }
            $usdRatio = self::getCurrencyConversionRatio($currency, $usdCurr);
            $effectiveUsd = $usdRatio > 0 ? ($effectiveMonthly / $usdRatio) : $effectiveMonthly;

            if ($budgetTier === 'starter' && $effectiveUsd > 0 && $effectiveUsd <= 10) {
                $score += 14.0;
            } elseif ($budgetTier === 'growth' && $effectiveUsd >= 5 && $effectiveUsd <= 25) {
                $score += 14.0;
            } elseif ($budgetTier === 'scale' && $effectiveUsd >= 15) {
                $score += 12.0;
            }

            $cleanDesc = trim(preg_replace('/\s+/', ' ', strip_tags((string) $row->description)));
            if (strlen($cleanDesc) > 155) {
                $cleanDesc = substr($cleanDesc, 0, 152) . '...';
            }

            $candidates[] = [
                'pid' => (int) $row->id,
                'name' => (string) $row->name,
                'group' => (string) $row->group_name,
                'price_formatted' => $displayPrice,
                'cycle' => $cycleLabel,
                'effective_monthly' => round($effectiveMonthly, 2),
                'description' => $cleanDesc,
                'cart_url' => 'cart.php?a=add&pid=' . (int) $row->id,
                'score' => $score,
            ];
        }

        usort($candidates, static function ($a, $b) {
            if ($b['score'] !== $a['score']) {
                return $b['score'] <=> $a['score'];
            }
            return $a['effective_monthly'] <=> $b['effective_monthly'];
        });

        $topPlans = array_slice($candidates, 0, 3);
        $settings = self::getSettings();

        $summary = '';
        $provider = 'local';

        if (!empty($topPlans)) {
            $catalogSummary = [];
            foreach ($topPlans as $idx => $p) {
                $catalogSummary[] = ($idx + 1) . ". {$p['name']} ({$p['group']}) — {$p['price_formatted']} {$p['cycle']}: {$p['description']}";
            }
            $sysPrompt = ($settings['brand_voice'] ?? '') . ' Role: Q4 Hosting Plan Advisor. Recommend clearly using ONLY the live plans listed below. Mention exact plan name and price, explain who each option fits in 2-3 short clear sentences. Never fabricate plans or discounts.';
            $userPrompt = "Visitor workload: {$workload}. Budget preference: {$budgetTier}. Question: {$query}\nLive WHMCS Plans:\n" . implode("\n", $catalogSummary);
            $llm = self::callLlm($sysPrompt, $userPrompt, $settings);
            if ($llm['ok']) {
                $summary = $llm['text'];
                $provider = $llm['provider'];
            }
        }

        if ($summary === '') {
            if (empty($topPlans)) {
                $summary = 'No public hosting plans were found in the active catalog yet. Contact Q4 Support or open our full Pricing page to inspect custom server packages.';
            } else {
                $best = $topPlans[0];
                $summary = "Best Match: {$best['name']} in {$best['group']} at {$best['price_formatted']} {$best['cycle']}. It matches your '{$workload}' workload cleanly; compare up to 3 live WHMCS options below and click Order Plan to launch checkout directly.";
            }
        }

        $latency = (int) round((microtime(true) - $start) * 1000);
        self::logEvent('advisor', $clientId, 'Plan advisor: ' . ($query ?: $workload), $provider, $latency, 'ok');

        return [
            'ok' => true,
            'mode' => 'advisor',
            'provider' => $provider,
            'summary' => $summary,
            'plans' => $topPlans,
            'detected_domain' => $detectedDomain,
            'domain_check_url' => $detectedDomain !== '' ? ('cart.php?a=add&domain=register&query=' . rawurlencode($detectedDomain)) : '',
        ];
    }

    /**
     * Mode 2: Real-Time Client Domain, DNS, HTTP/HTTPS & SSL Diagnostics (strict SSRF guard).
     */
    public static function diagnoseDomain(string $rawDomain, int $clientId = 0): array
    {
        $start = microtime(true);
        $clean = strtolower(trim($rawDomain));
        $clean = (string) preg_replace('~^https?://~i', '', $clean);
        $clean = (string) preg_replace('~[/?#].*$~', '', $clean);
        $clean = (string) preg_replace('~:\d+$~', '', $clean);
        $clean = trim($clean, ". \t\n\r\0\x0B");

        if (
            $clean === '' ||
            strpos($clean, '.') === false ||
            strlen($clean) > 253 ||
            !filter_var($clean, FILTER_VALIDATE_DOMAIN, FILTER_FLAG_HOSTNAME) ||
            preg_match('/^(localhost|127\.|10\.|192\.168\.|169\.254\.)/i', $clean)
        ) {
            return [
                'ok' => false,
                'mode' => 'diagnose',
                'error' => 'Please enter a valid public domain name (for example: mycompany.com).',
            ];
        }

        // 1. Live DNS records & SSRF guard
        $aRecords = @dns_get_record($clean, DNS_A) ?: [];
        $aaaaRecords = @dns_get_record($clean, DNS_AAAA) ?: [];
        $nsRecords = @dns_get_record($clean, DNS_NS) ?: [];
        $mxRecords = @dns_get_record($clean, DNS_MX) ?: [];
        $txtRecords = @dns_get_record($clean, DNS_TXT) ?: [];

        $ips = [];
        foreach ($aRecords as $r) {
            if (!empty($r['ip'])) {
                $ips[] = $r['ip'];
            }
        }
        foreach ($aaaaRecords as $r) {
            if (!empty($r['ipv6'])) {
                $ips[] = $r['ipv6'];
            }
        }

        foreach ($ips as $ip) {
            if (!filter_var($ip, FILTER_VALIDATE_IP, FILTER_FLAG_NO_PRIV_RANGE | FILTER_FLAG_NO_RES_RANGE)) {
                return [
                    'ok' => false,
                    'mode' => 'diagnose',
                    'error' => 'Refused: domain resolves to a private or reserved network address.',
                ];
            }
        }

        $nsList = array_values(array_unique(array_filter(array_map(static function ($r) {
            return $r['target'] ?? '';
        }, $nsRecords))));

        $mxList = array_values(array_filter(array_map(static function ($r) {
            return isset($r['target']) ? (($r['pri'] ?? '') . ' ' . $r['target']) : '';
        }, $mxRecords)));

        $hasSpf = false;
        foreach ($txtRecords as $r) {
            if (!empty($r['txt']) && stripos($r['txt'], 'v=spf1') !== false) {
                $hasSpf = true;
                break;
            }
        }

        $checks = [];
        $checks[] = [
            'label' => 'DNS Resolution (A / AAAA)',
            'status' => !empty($ips) ? 'pass' : 'fail',
            'detail' => !empty($ips)
                ? ('Resolves to: ' . implode(', ', array_slice($ips, 0, 3)))
                : 'No A/AAAA record found. Website traffic cannot reach a server yet.',
        ];
        $checks[] = [
            'label' => 'Authoritative Nameservers (NS)',
            'status' => !empty($nsList) ? 'pass' : 'warn',
            'detail' => !empty($nsList)
                ? implode(', ', array_slice($nsList, 0, 4))
                : 'Nameserver records unavailable or propagating.',
        ];
        $checks[] = [
            'label' => 'Email Routing & SPF (MX / TXT)',
            'status' => (!empty($mxList) && $hasSpf) ? 'pass' : (!empty($mxList) ? 'warn' : 'warn'),
            'detail' => !empty($mxList)
                ? ('MX: ' . implode(', ', array_slice($mxList, 0, 2)) . ($hasSpf ? ' | SPF present' : ' | Missing v=spf1 SPF TXT record'))
                : 'No MX record detected (outbound/inbound domain email is not configured).',
        ];

        // 2. HTTPS Connectivity & Latency Check (only if resolves publicly)
        $httpCode = 0;
        $ttfbMs = 0;
        $httpDetail = 'Skipped HTTPS probe because domain does not resolve in DNS.';
        $httpStatus = 'fail';

        if (!empty($ips) && function_exists('curl_init')) {
            $ch = curl_init('https://' . $clean . '/');
            curl_setopt_array($ch, [
                CURLOPT_NOBODY => true,
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_FOLLOWLOCATION => false,
                CURLOPT_MAXREDIRS => 0,
                CURLOPT_TIMEOUT => 6,
                CURLOPT_CONNECTTIMEOUT => 4,
                CURLOPT_SSL_VERIFYPEER => true,
                CURLOPT_SSL_VERIFYHOST => 2,
                CURLOPT_USERAGENT => 'Q4I-HealthCheck/1.0',
            ]);
            curl_exec($ch);
            $httpCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
            $ttfbMs = (int) round(((float) curl_getinfo($ch, CURLINFO_STARTTRANSFER_TIME)) * 1000);
            $curlErr = curl_error($ch);
            curl_close($ch);

            if ($httpCode >= 200 && $httpCode < 400) {
                $httpStatus = 'pass';
                $httpDetail = "HTTPS responded HTTP {$httpCode} in {$ttfbMs} ms.";
            } elseif ($httpCode >= 400 && $httpCode < 600) {
                $httpStatus = 'warn';
                $httpDetail = "HTTPS reached origin but returned HTTP {$httpCode} ({$ttfbMs} ms).";
            } else {
                $httpStatus = 'fail';
                $httpDetail = 'HTTPS probe failed' . ($curlErr !== '' ? (': ' . $curlErr) : '.');
            }
        }
        $checks[] = [
            'label' => 'HTTPS Reachability',
            'status' => $httpStatus,
            'detail' => $httpDetail,
        ];

        // 3. TLS/SSL Peer Certificate Inspection
        $sslStatus = 'fail';
        $sslDetail = 'Skipped SSL check because DNS A record is missing.';
        if (!empty($ips) && function_exists('stream_socket_client')) {
            $ctx = stream_context_create([
                'ssl' => [
                    'capture_peer_cert' => true,
                    'verify_peer' => false,
                    'verify_peer_name' => false,
                    'SNI_enabled' => true,
                    'peer_name' => $clean,
                ],
            ]);
            $errno = 0;
            $errstr = '';
            $sock = @stream_socket_client("ssl://{$clean}:443", $errno, $errstr, 5, STREAM_CLIENT_CONNECT, $ctx);
            if ($sock) {
                $params = stream_context_get_params($sock);
                fclose($sock);
                if (!empty($params['options']['ssl']['peer_certificate']) && function_exists('openssl_x509_parse')) {
                    $cert = @openssl_x509_parse($params['options']['ssl']['peer_certificate']);
                    if (is_array($cert)) {
                        $validTo = (int) ($cert['validTo_time_t'] ?? 0);
                        $daysLeft = (int) floor(($validTo - time()) / 86400);
                        $issuer = (string) ($cert['issuer']['O'] ?? $cert['issuer']['CN'] ?? 'Certificate Authority');
                        if ($daysLeft > 14) {
                            $sslStatus = 'pass';
                            $sslDetail = "Valid SSL ({$issuer}), expires in {$daysLeft} days (" . date('Y-m-d', $validTo) . ').';
                        } elseif ($daysLeft >= 0) {
                            $sslStatus = 'warn';
                            $sslDetail = "SSL expires soon in {$daysLeft} days ({$issuer}). Renew AutoSSL promptly.";
                        } else {
                            $sslStatus = 'fail';
                            $sslDetail = "SSL certificate EXPIRED (" . date('Y-m-d', $validTo) . ") issued by {$issuer}.";
                        }
                    }
                }
            } else {
                $sslStatus = 'fail';
                $sslDetail = 'Port 443 TLS handshake failed (' . ($errstr ?: 'connection timed out') . ').';
            }
        }
        $checks[] = [
            'label' => 'SSL / TLS Certificate',
            'status' => $sslStatus,
            'detail' => $sslDetail,
        ];

        // 4. WHMCS Account Correlation (only if domain belongs to logged-in client's services or domains)
        $accountNotes = [];
        if ($clientId > 0) {
            try {
                $service = Capsule::table('tblhosting')
                    ->where('userid', $clientId)
                    ->where('domain', $clean)
                    ->first(['id', 'domainstatus', 'nextduedate']);
                $domRecord = Capsule::table('tbldomains')
                    ->where('userid', $clientId)
                    ->where('domain', $clean)
                    ->first(['id', 'status', 'expirydate']);

                if ($service) {
                    $accountNotes[] = "Hosting service status: {$service->domainstatus}" . (!empty($service->nextduedate) ? " (Next due: {$service->nextduedate})" : '');
                }
                if ($domRecord) {
                    $accountNotes[] = "Domain registration status: {$domRecord->status}" . (!empty($domRecord->expirydate) ? " (Expires: {$domRecord->expirydate})" : '');
                }
                if ($service || $domRecord) {
                    $unpaid = Capsule::table('tblinvoices')
                        ->where('userid', $clientId)
                        ->where('status', 'Unpaid')
                        ->count();
                    if ($unpaid > 0) {
                        $accountNotes[] = "Account has {$unpaid} unpaid invoice(s) — check Billing to prevent service interruption.";
                    }
                }
            } catch (\Throwable $e) {
            }
        }
        if (!empty($accountNotes)) {
            $checks[] = [
                'label' => 'Q4 Account Status',
                'status' => count(array_filter($accountNotes, static function ($n) {
                    return stripos($n, 'unpaid') !== false || stripos($n, 'Suspended') !== false;
                })) > 0 ? 'warn' : 'pass',
                'detail' => implode(' | ', $accountNotes),
            ];
        }

        // Plain-English AI remediation
        $settings = self::getSettings();
        $provider = 'local';
        $checklistText = [];
        foreach ($checks as $c) {
            $checklistText[] = "[{$c['status']}] {$c['label']}: {$c['detail']}";
        }
        $sysPrompt = ($settings['brand_voice'] ?? '') . ' Role: Q4 Site Health Engineer. Given exact live DNS/HTTPS/SSL results, summarize what is healthy and list 2-3 specific next actions for any warn/fail items. Be direct and avoid fluff.';
        $llm = self::callLlm($sysPrompt, "Domain: {$clean}\nLive Checks:\n" . implode("\n", $checklistText), $settings);

        if ($llm['ok']) {
            $summary = $llm['text'];
            $provider = $llm['provider'];
        } else {
            $fails = array_filter($checks, static function ($c) {
                return $c['status'] === 'fail';
            });
            $warns = array_filter($checks, static function ($c) {
                return $c['status'] === 'warn';
            });
            if (empty($fails) && empty($warns)) {
                $summary = "All DNS, HTTPS, and SSL checks passed cleanly for {$clean}. Your domain and encryption are live.";
            } else {
                $summary = "Found " . count($fails) . " critical issue(s) and " . count($warns) . " warning(s) on {$clean}. Review the flagged items below or attach this report directly to a Q4 Support Ticket.";
            }
        }

        $ticketReport = "Automated Q4 Site Health Diagnostic for {$clean}:\n" . implode("\n", $checklistText);
        $latency = (int) round((microtime(true) - $start) * 1000);
        self::logEvent('diagnose', $clientId, "Diagnosed {$clean}", $provider, $latency, 'ok');

        return [
            'ok' => true,
            'mode' => 'diagnose',
            'domain' => $clean,
            'provider' => $provider,
            'summary' => $summary,
            'checks' => $checks,
            'ticket_prefill_url' => 'submitticket.php?subject=' . rawurlencode("Site Health Assistance: {$clean}") . '&message=' . rawurlencode($ticketReport),
        ];
    }

    /**
     * Mode 3: Pre-submit Ticket Deflection & Knowledgebase Instant Fix Engine.
     */
    public static function deflectSupport(string $question, int $clientId = 0): array
    {
        $start = microtime(true);
        $cleanQ = trim($question);
        if (strlen($cleanQ) < 3) {
            return [
                'ok' => false,
                'mode' => 'support',
                'error' => 'Please describe your issue or question briefly (e.g., email setup, SSL error, invoice payment).',
            ];
        }

        $words = preg_split('/[^a-z0-9]+/i', strtolower($cleanQ), -1, PREG_SPLIT_NO_EMPTY) ?: [];
        $stopwords = ['the', 'and', 'for', 'with', 'how', 'can', 'not', 'my', 'your', 'this', 'that', 'are', 'was', 'have', 'from', 'help', 'please', 'website', 'hosting'];
        $keywords = array_values(array_filter($words, static function ($w) use ($stopwords) {
            return strlen($w) >= 3 && !in_array($w, $stopwords, true);
        }));
        $keywords = array_slice($keywords, 0, 5);

        $articles = [];
        try {
            $kbQuery = Capsule::table('tblknowledgebase')
                ->where('private', '=', 0)
                ->select(['id', 'title', 'article', 'views']);

            if (!empty($keywords)) {
                $kbQuery->where(function ($q) use ($keywords) {
                    foreach ($keywords as $kw) {
                        $like = '%' . $kw . '%';
                        $q->orWhere('title', 'like', $like)
                          ->orWhere('article', 'like', $like);
                    }
                });
            }

            $kbRows = $kbQuery->orderBy('views', 'desc')->limit(5)->get();
            foreach ($kbRows as $r) {
                $snippet = trim(preg_replace('/\s+/', ' ', strip_tags((string) $r->article)));
                $articles[] = [
                    'id' => (int) $r->id,
                    'title' => (string) $r->title,
                    'snippet' => strlen($snippet) > 180 ? (substr($snippet, 0, 177) . '...') : $snippet,
                    'url' => 'knowledgebase.php?action=displayarticle&id=' . (int) $r->id,
                ];
            }
        } catch (\Throwable $e) {
        }

        $networkIssues = [];
        try {
            $issues = Capsule::table('tblnetworkissues')
                ->whereIn('status', ['Scheduled', 'Investigating', 'In Progress'])
                ->orderBy('startdate', 'desc')
                ->limit(3)
                ->get(['id', 'title', 'status', 'startdate']);
            foreach ($issues as $iss) {
                $networkIssues[] = [
                    'id' => (int) $iss->id,
                    'title' => (string) $iss->title,
                    'status' => (string) $iss->status,
                ];
            }
        } catch (\Throwable $e) {
        }

        $settings = self::getSettings();
        $provider = 'local';
        $kbContext = array_map(static function ($a) {
            return "- {$a['title']}: {$a['snippet']}";
        }, array_slice($articles, 0, 3));
        $netContext = array_map(static function ($n) {
            return "- [{$n['status']}] {$n['title']}";
        }, $networkIssues);

        $sysPrompt = ($settings['brand_voice'] ?? '') . ' Role: Q4 Tier-1 Technical Support Assistant. Give a crisp step-by-step fix based on the matched Knowledgebase articles and server status below. If billing/account intervention is required, explicitly tell the user to submit a Support Ticket.';
        $prompt = "Customer Question: {$cleanQ}\nMatched Q4 Knowledgebase Articles:\n" .
            (!empty($kbContext) ? implode("\n", $kbContext) : 'None found.') .
            "\nActive Network Notices:\n" .
            (!empty($netContext) ? implode("\n", $netContext) : 'All servers operational.');

        $llm = self::callLlm($sysPrompt, $prompt, $settings);
        if ($llm['ok']) {
            $summary = $llm['text'];
            $provider = $llm['provider'];
        } else {
            if (!empty($articles)) {
                $summary = "We found " . count($articles) . " Knowledgebase guide(s) matching your question. Review the articles below first, or click Open Support Ticket if you still need an engineer to investigate.";
            } else {
                $summary = "No exact Knowledgebase match was found for your issue. Submit a Support Ticket below and our engineering team will review your account details.";
            }
        }

        $latency = (int) round((microtime(true) - $start) * 1000);
        self::logEvent('support', $clientId, 'Support deflection: ' . substr($cleanQ, 0, 120), $provider, $latency, 'ok');

        return [
            'ok' => true,
            'mode' => 'support',
            'provider' => $provider,
            'summary' => $summary,
            'articles' => array_slice($articles, 0, 3),
            'network_issues' => $networkIssues,
            'open_ticket_url' => 'submitticket.php?subject=' . rawurlencode(substr($cleanQ, 0, 80)),
        ];
    }

    /**
     * Mode 4A: AI Support Ticket Triage + Admin Queue Draft (plus optional staff note / auto-send).
     */
    public static function triageTicket(int $ticketId): void
    {
        $settings = self::getSettings();
        if (($settings['enable_ticket_triage'] ?? '') !== 'on' || !self::tablesExist() || $ticketId <= 0) {
            return;
        }

        try {
            $ticket = Capsule::table('tbltickets')->where('id', $ticketId)->first();
            if (!$ticket) {
                return;
            }

            $latestReply = Capsule::table('tblticketreplies')
                ->where('tid', $ticketId)
                ->orderBy('id', 'desc')
                ->first();

            $bodyText = $latestReply ? (string) $latestReply->message : (string) $ticket->message;
            $clientId = (int) ($ticket->userid ?? 0);
            $clientName = trim((string) ($ticket->name ?? 'Client'));

            if ($clientId > 0) {
                $cRow = Capsule::table('tblclients')->where('id', $clientId)->first(['firstname', 'lastname']);
                if ($cRow) {
                    $clientName = trim($cRow->firstname . ' ' . $cRow->lastname);
                }
            }

            $deflect = self::deflectSupport($ticket->title . ' ' . substr(strip_tags($bodyText), 0, 500), $clientId);
            $kbHints = [];
            foreach ($deflect['articles'] ?? [] as $art) {
                $kbHints[] = "- {$art['title']} ({$art['url']}): {$art['snippet']}";
            }

            $sysPrompt = ($settings['brand_voice'] ?? '') .
                " Task: Analyze this hosting support ticket and respond ONLY with a JSON object having keys: \"priority\" (Low|Medium|High), \"summary\" (1 sentence for staff), and \"draft_reply\" (polite customer-facing draft response).";
            $userPrompt = "Ticket #{$ticket->tid}\nSubject: {$ticket->title}\nUrgency Selected: {$ticket->urgency}\nClient: {$clientName}\nMessage:\n" .
                substr(strip_tags($bodyText), 0, 1500) .
                "\nKB Hints:\n" . (!empty($kbHints) ? implode("\n", $kbHints) : 'None');

            $llm = self::callLlm($sysPrompt, $userPrompt, $settings);
            $priority = (string) ($ticket->urgency ?: 'Medium');
            $aiSummary = "Ticket from {$clientName}: {$ticket->title}.";
            $draftReply = "Hello {$clientName},\n\nThank you for contacting Q4 Support regarding \"{$ticket->title}\". Our engineering team is reviewing your account details now.\n\n" .
                (!empty($kbHints) ? ("Helpful references while we check:\n" . implode("\n", $kbHints) . "\n\n") : '') .
                "Best regards,\nQ4 Support Team";
            $provider = $llm['provider'] ?? 'local';

            if ($llm['ok']) {
                $rawJson = $llm['text'];
                if (preg_match('/\{[\s\S]*\}/', $rawJson, $jm)) {
                    $decoded = json_decode($jm[0], true);
                    if (is_array($decoded)) {
                        if (!empty($decoded['priority']) && in_array($decoded['priority'], ['Low', 'Medium', 'High'], true)) {
                            $priority = $decoded['priority'];
                        }
                        if (!empty($decoded['summary'])) {
                            $aiSummary = trim((string) $decoded['summary']);
                        }
                        if (!empty($decoded['draft_reply'])) {
                            $draftReply = trim((string) $decoded['draft_reply']);
                        }
                    }
                }
            }

            $status = 'pending';
            $actionedAt = null;

            // Only auto-send if explicitly opted in AND an external LLM generated a real reply
            if (($settings['auto_send_ticket_reply'] ?? '') === 'on' && $llm['ok'] && function_exists('localAPI')) {
                $apiRes = localAPI('AddTicketReply', [
                    'ticketid' => $ticketId,
                    'message' => $draftReply,
                    'status' => 'Answered',
                ]);
                if (($apiRes['result'] ?? '') === 'success') {
                    $status = 'sent';
                    $actionedAt = date('Y-m-d H:i:s');
                }
            } elseif (function_exists('localAPI')) {
                // Add an internal staff note so support engineers see AI summary immediately
                @localAPI('AddTicketNote', [
                    'ticketid' => $ticketId,
                    'message' => "[Q4I AI Triage | Suggested Priority: {$priority}]\n{$aiSummary}\n\n(Review or 1-click send the full AI draft in Addons -> Q4I AI Suite or the banner above.)",
                ]);
            }

            Capsule::table(self::TABLE_QUEUE)->insert([
                'type' => 'ticket_reply',
                'status' => $status,
                'target_id' => $ticketId,
                'client_id' => $clientId,
                'client_name' => substr($clientName, 0, 160),
                'subject' => substr((string) $ticket->title, 0, 250),
                'ai_summary' => $aiSummary,
                'draft_body' => $draftReply,
                'recommended_priority' => $priority,
                'provider_used' => $provider,
                'created_at' => date('Y-m-d H:i:s'),
                'actioned_at' => $actionedAt,
            ]);

            self::logEvent('triage', $clientId, "Triaged ticket #{$ticket->tid} ({$status})", $provider, (int) ($llm['latency_ms'] ?? 0), 'ok');
        } catch (\Throwable $e) {
            self::logEvent('triage', 0, 'Ticket triage error: ' . $e->getMessage(), 'local', 0, 'error');
        }
    }

    /**
     * Mode 4B: Scan overdue invoices & create personalized renewal/churn recovery drafts.
     */
    public static function scanOverdueInvoices(int $limit = 15): int
    {
        $settings = self::getSettings();
        if (($settings['enable_churn_recovery'] ?? '') !== 'on' || !self::tablesExist()) {
            return 0;
        }

        $queued = 0;
        try {
            $cutoffOld = date('Y-m-d', strtotime('-21 days'));
            $yesterday = date('Y-m-d', strtotime('-1 day'));

            $invoices = Capsule::table('tblinvoices as i')
                ->join('tblclients as c', 'c.id', '=', 'i.userid')
                ->where('i.status', '=', 'Unpaid')
                ->where('i.duedate', '<=', $yesterday)
                ->where('i.duedate', '>=', $cutoffOld)
                ->where('c.status', '=', 'Active')
                ->select([
                    'i.id as invoiceid',
                    'i.invoicenum',
                    'i.userid',
                    'i.total',
                    'i.duedate',
                    'c.firstname',
                    'c.lastname',
                    'c.currency',
                ])
                ->orderBy('i.duedate', 'desc')
                ->limit($limit)
                ->get();

            foreach ($invoices as $inv) {
                $exists = Capsule::table(self::TABLE_QUEUE)
                    ->where('type', 'billing_recovery')
                    ->where('target_id', (int) $inv->invoiceid)
                    ->exists();
                if ($exists) {
                    continue;
                }

                $currency = self::getCurrencyRecord((int) $inv->currency);
                $amtFormatted = self::formatMoney((float) $inv->total, $currency);
                $clientName = trim($inv->firstname . ' ' . $inv->lastname);
                $invLabel = $inv->invoicenum ?: ('#' . $inv->invoiceid);
                $activeServices = (int) Capsule::table('tblhosting')
                    ->where('userid', (int) $inv->userid)
                    ->where('domainstatus', 'Active')
                    ->count();
                $openTickets = (int) Capsule::table('tbltickets')
                    ->where('userid', (int) $inv->userid)
                    ->whereIn('status', ['Open', 'Customer-Reply'])
                    ->count();

                $sysPrompt = ($settings['brand_voice'] ?? '') .
                    ' Write a warm, brief billing recovery email (max 110 words) reminding the customer about their overdue invoice without sounding robotic. Mention invoice number, total due, due date, and offer help if they need a payment extension or migration checkup.';
                $userPrompt = "Client: {$clientName}\nActive Hosting Services: {$activeServices}\nOpen Support Tickets: {$openTickets}\nInvoice: {$invLabel}\nAmount Due: {$amtFormatted}\nDue Date: {$inv->duedate}";

                $llm = self::callLlm($sysPrompt, $userPrompt, $settings);
                $provider = $llm['provider'] ?? 'local';
                $emailBody = $llm['ok'] ? $llm['text'] : (
                    "Hello {$clientName},\n\n" .
                    "This is a friendly reminder regarding your Q4 Hosting invoice {$invLabel} ({$amtFormatted}), which was due on {$inv->duedate}.\n\n" .
                    "You currently have {$activeServices} active service(s) with us. To prevent any interruption, please settle your invoice via your Client Area billing page (viewinvoice.php?id={$inv->invoiceid}).\n\n" .
                    "If you have any questions about payment methods or need brief assistance, simply reply to this email or open a ticket.\n\nWarm regards,\nQ4 Billing Team"
                );

                $summary = "Overdue {$amtFormatted} (Due {$inv->duedate}) | {$activeServices} active service(s)" . ($openTickets > 0 ? " | {$openTickets} open ticket(s)" : '');
                $emailSubject = "Friendly Reminder: Q4 Hosting Invoice {$invLabel} ({$amtFormatted})";

                $status = 'pending';
                $actionedAt = null;
                if (($settings['auto_send_churn_email'] ?? '') === 'on' && function_exists('localAPI')) {
                    $res = @localAPI('SendEmail', [
                        'id' => (int) $inv->userid,
                        'customtype' => 'general',
                        'customsubject' => $emailSubject,
                        'custommessage' => nl2br(htmlspecialchars($emailBody, ENT_QUOTES, 'UTF-8')),
                    ]);
                    if (($res['result'] ?? '') === 'success') {
                        $status = 'sent';
                        $actionedAt = date('Y-m-d H:i:s');
                    }
                }

                Capsule::table(self::TABLE_QUEUE)->insert([
                    'type' => 'billing_recovery',
                    'status' => $status,
                    'target_id' => (int) $inv->invoiceid,
                    'client_id' => (int) $inv->userid,
                    'client_name' => substr($clientName, 0, 160),
                    'subject' => $emailSubject,
                    'ai_summary' => $summary,
                    'draft_body' => $emailBody,
                    'recommended_priority' => $activeServices > 0 ? 'High' : 'Medium',
                    'provider_used' => $provider,
                    'created_at' => date('Y-m-d H:i:s'),
                    'actioned_at' => $actionedAt,
                ]);
                $queued++;
                self::logEvent('billing', (int) $inv->userid, "Queued recovery for invoice {$invLabel}", $provider, (int) ($llm['latency_ms'] ?? 0), $status);
            }
        } catch (\Throwable $e) {
            self::logEvent('billing', 0, 'Billing scan error: ' . $e->getMessage(), 'local', 0, 'error');
        }

        return $queued;
    }

    /**
     * Retrieve logged-in client domains & active services for 1-click diagnostics dropdown.
     */
    public static function getClientDomains(int $clientId): array
    {
        if ($clientId <= 0) {
            return [];
        }
        $domains = [];
        try {
            $hosting = Capsule::table('tblhosting')
                ->where('userid', $clientId)
                ->whereIn('domainstatus', ['Active', 'Suspended', 'Pending'])
                ->where('domain', '!=', '')
                ->pluck('domain');
            foreach ($hosting as $d) {
                $domains[strtolower(trim((string) $d))] = true;
            }
            $regDomains = Capsule::table('tbldomains')
                ->where('userid', $clientId)
                ->whereIn('status', ['Active', 'Pending', 'Pending Transfer', 'Expired'])
                ->where('domain', '!=', '')
                ->pluck('domain');
            foreach ($regDomains as $d) {
                $domains[strtolower(trim((string) $d))] = true;
            }
        } catch (\Throwable $e) {
        }
        return array_keys($domains);
    }
}
