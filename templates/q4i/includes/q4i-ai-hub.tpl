{if !isset($q4iAiConfig) || $q4iAiConfig.hubEnabled}
<div id="q4iAiRoot" class="q4i-ai-root">
    <!-- Floating Glass Launcher Pill -->
    <button type="button" id="q4iAiLauncher" class="q4i-ai-launcher" aria-expanded="false" aria-controls="q4iAiPanel">
        <span class="q4i-ai-launcher-orb"><i class="fas fa-sparkles"></i></span>
        <span class="q4i-ai-launcher-text">
            <strong>Q4I AI Assistant</strong>
            <small id="q4iAiContextHint">
                {if isset($q4iAiConfig.defaultMode) && $q4iAiConfig.defaultMode eq 'diagnose'}Site Health &bull; Plan Finder
                {elseif isset($q4iAiConfig.defaultMode) && $q4iAiConfig.defaultMode eq 'support'}Instant Fix &bull; KB Help
                {else}Plan Finder &bull; DNS Check{/if}
            </small>
        </span>
    </button>

    <!-- Frosted Glass Drawer -->
    <section id="q4iAiPanel" class="q4i-ai-panel" aria-label="Q4I Unified AI Assistant" hidden>
        <div class="q4i-ai-header">
            <div class="q4i-ai-brand">
                <span class="q4i-ai-orb"><i class="fas fa-sparkles"></i></span>
                <div>
                    <h4>Q4I AI Suite</h4>
                    <p>Choose an action mode below for exact live results</p>
                </div>
            </div>
            <button type="button" id="q4iAiClose" class="q4i-ai-close" aria-label="Close AI Hub">&times;</button>
        </div>

        <!-- Explicit Unambiguous Mode Tabs -->
        <div class="q4i-ai-tabs" role="tablist">
            <button type="button" class="q4i-ai-tab active" data-q4i-tab="advisor" role="tab">
                <i class="fas fa-server"></i> Plan Advisor
            </button>
            <button type="button" class="q4i-ai-tab" data-q4i-tab="diagnose" role="tab">
                <i class="fas fa-heartbeat"></i> Site Health
            </button>
            <button type="button" class="q4i-ai-tab" data-q4i-tab="support" role="tab">
                <i class="fas fa-life-ring"></i> Instant Help
            </button>
        </div>

        <div class="q4i-ai-body">
            <!-- Mode 1: Hosting Plan Advisor -->
            <div class="q4i-ai-pane active" data-q4i-pane="advisor">
                <p class="q4i-ai-mode-note">Matches live Q4 hosting plans &amp; pricing to your workload.</p>
                <form id="q4iAiAdvisorForm" class="q4i-ai-form">
                    <div class="q4i-ai-row">
                        <div class="q4i-ai-field">
                            <label for="q4iWorkload">Workload</label>
                            <select id="q4iWorkload" name="workload">
                                <option value="website">Business Website</option>
                                <option value="wordpress">WordPress / Blog</option>
                                <option value="ecommerce">Online Store / WooCommerce</option>
                                <option value="vps">Cloud / VPS Server</option>
                                <option value="starter">Starter / Personal Site</option>
                            </select>
                        </div>
                        <div class="q4i-ai-field">
                            <label for="q4iBudget">Budget</label>
                            <select id="q4iBudget" name="budget">
                                <option value="any">Any Price Tier</option>
                                <option value="starter">Starter Tier</option>
                                <option value="growth">Business Growth</option>
                                <option value="scale">Enterprise / Scale</option>
                            </select>
                        </div>
                    </div>
                    <div class="q4i-ai-field">
                        <label for="q4iAdvisorQuery">Project details or domain (optional)</label>
                        <input type="text" id="q4iAdvisorQuery" placeholder="e.g. Fast WooCommerce store for myshop.com...">
                    </div>
                    <button type="submit" class="q4i-ai-submit">
                        <i class="fas fa-magic"></i> Recommend Live Plans
                    </button>
                </form>
                <div id="q4iAdvisorResults" class="q4i-ai-results"></div>
            </div>

            <!-- Mode 2: Real-Time Site Health & DNS/SSL Diagnostics -->
            <div class="q4i-ai-pane" data-q4i-pane="diagnose">
                <p class="q4i-ai-mode-note">Runs live DNS, MX/SPF, HTTPS latency &amp; SSL expiry checks.</p>
                {if !empty($q4iAiConfig.clientDomains)}
                    <div class="q4i-ai-domain-chips">
                        <span>Your Domains:</span>
                        {foreach $q4iAiConfig.clientDomains as $cDom}
                            <button type="button" class="q4i-ai-chip" data-q4i-fill-domain="{$cDom|escape}">{$cDom|escape}</button>
                        {/foreach}
                    </div>
                {/if}
                <form id="q4iAiDiagnoseForm" class="q4i-ai-form">
                    <div class="q4i-ai-field">
                        <label for="q4iDiagDomain">Domain Name to Check</label>
                        <input type="text" id="q4iDiagDomain" placeholder="example.com" required>
                    </div>
                    <button type="submit" class="q4i-ai-submit">
                        <i class="fas fa-stethoscope"></i> Run Live Health Check
                    </button>
                </form>
                <div id="q4iDiagResults" class="q4i-ai-results"></div>
            </div>

            <!-- Mode 3: Instant Ticket Deflection & KB Help -->
            <div class="q4i-ai-pane" data-q4i-pane="support">
                <p class="q4i-ai-mode-note">Checks Q4 Knowledgebase &amp; server notices before waiting on a ticket.</p>
                <form id="q4iAiSupportForm" class="q4i-ai-form">
                    <div class="q4i-ai-field">
                        <label for="q4iSupportQuestion">What do you need help with?</label>
                        <textarea id="q4iSupportQuestion" rows="2" placeholder="e.g. Nameserver setup, AutoSSL renewal, email DNS, or billing question..." required></textarea>
                    </div>
                    <button type="submit" class="q4i-ai-submit">
                        <i class="fas fa-search"></i> Find Instant Solution
                    </button>
                </form>
                <div id="q4iSupportResults" class="q4i-ai-results"></div>
            </div>
        </div>
    </section>
</div>

<script>
    window.Q4I_AI_CONFIG = {
        webRoot: '{$WEB_ROOT|escape:'javascript'}',
        faviconUrl: '{$WEB_ROOT}/templates/{$template}/assets/img/favicon.png',
        endpoint: '{$WEB_ROOT}/q4i-ai-api.php',
        token: '{$token|escape:'javascript'}',
        defaultMode: '{if !empty($q4iAiConfig.defaultMode)}{$q4iAiConfig.defaultMode|escape:'javascript'}{else}advisor{/if}',
        currencyId: {if !empty($q4iAiConfig.currencyId)}{$q4iAiConfig.currencyId|intval}{else}0{/if},
        loggedIn: {if $loggedin}true{else}false{/if},
        clientDomains: [{if !empty($q4iAiConfig.clientDomains)}{foreach $q4iAiConfig.clientDomains as $cd}{if !$cd@first},{/if}'{$cd|escape:'javascript'}'{/foreach}{/if}]
    };
</script>
{/if}
