{include file="$template/includes/flashmessage.tpl"}

<!-- Q4I Dashboard Quick Stats -->
<div class="q4i-dash-metrics">
    <div class="row gutter-y-24">
        <div class="col-6 col-xl-3">
            <a href="clientarea.php?action=services" class="q4i-metric-card">
                <div class="q4i-metric-top">
                    <span class="q4i-metric-icon blue"><i class="fas fa-server"></i></span>
                    <i class="fas fa-arrow-right q4i-metric-arrow"></i>
                </div>
                <div>
                    <div class="q4i-metric-stat">{$clientsstats.productsnumactive}</div>
                    <div class="q4i-metric-label">{lang key='navservices'}</div>
                </div>
            </a>
        </div>

        {if $clientsstats.numdomains || $registerdomainenabled || $transferdomainenabled}
            <div class="col-6 col-xl-3">
                <a href="clientarea.php?action=domains" class="q4i-metric-card">
                    <div class="q4i-metric-top">
                        <span class="q4i-metric-icon green"><i class="fas fa-globe"></i></span>
                        <i class="fas fa-arrow-right q4i-metric-arrow"></i>
                    </div>
                    <div>
                        <div class="q4i-metric-stat">{$clientsstats.numactivedomains}</div>
                        <div class="q4i-metric-label">{lang key='navdomains'}</div>
                    </div>
                </a>
            </div>
        {elseif $condlinks.affiliates && $clientsstats.isAffiliate}
            <div class="col-6 col-xl-3">
                <a href="affiliates.php" class="q4i-metric-card">
                    <div class="q4i-metric-top">
                        <span class="q4i-metric-icon green"><i class="fas fa-handshake"></i></span>
                        <i class="fas fa-arrow-right q4i-metric-arrow"></i>
                    </div>
                    <div>
                        <div class="q4i-metric-stat">{$clientsstats.numaffiliatesignups}</div>
                        <div class="q4i-metric-label">{lang key='affiliatessignups'}</div>
                    </div>
                </a>
            </div>
        {else}
            <div class="col-6 col-xl-3">
                <a href="clientarea.php?action=quotes" class="q4i-metric-card">
                    <div class="q4i-metric-top">
                        <span class="q4i-metric-icon green"><i class="far fa-file-alt"></i></span>
                        <i class="fas fa-arrow-right q4i-metric-arrow"></i>
                    </div>
                    <div>
                        <div class="q4i-metric-stat">{$clientsstats.numquotes}</div>
                        <div class="q4i-metric-label">{lang key='quotes'}</div>
                    </div>
                </a>
            </div>
        {/if}

        <div class="col-6 col-xl-3">
            <a href="supporttickets.php" class="q4i-metric-card">
                <div class="q4i-metric-top">
                    <span class="q4i-metric-icon red"><i class="fas fa-comments"></i></span>
                    <i class="fas fa-arrow-right q4i-metric-arrow"></i>
                </div>
                <div>
                    <div class="q4i-metric-stat">{$clientsstats.numactivetickets}</div>
                    <div class="q4i-metric-label">{lang key='navtickets'}</div>
                </div>
            </a>
        </div>

        <div class="col-6 col-xl-3">
            <a href="clientarea.php?action=invoices" class="q4i-metric-card">
                <div class="q4i-metric-top">
                    <span class="q4i-metric-icon amber"><i class="fas fa-file-invoice-dollar"></i></span>
                    <i class="fas fa-arrow-right q4i-metric-arrow"></i>
                </div>
                <div>
                    <div class="q4i-metric-stat">{$clientsstats.numunpaidinvoices}</div>
                    <div class="q4i-metric-label">{lang key='navinvoices'}</div>
                </div>
            </a>
        </div>
    </div>
</div>

<!-- Q4I Quick Launch Bar -->
<div class="q4i-quickstart-banner">
    <div>
        <h4>{$q4iL.ca_banner_title|default:'Need Another Hosting Node or Domain Name?'}</h4>
        <p>{$q4iL.ca_banner_desc|default:'Deploy NVMe hosting instantly, register new TLDs, or open a migration ticket with our team.'}</p>
    </div>
    <div class="d-flex flex-wrap" style="gap: 10px;">
        <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-black-btn-two btn-sm">
            <i class="fas fa-rocket mr-1"></i> {$q4iL.ca_order_hosting|default:'Order Hosting'}
        </a>
        {if $registerdomainenabled}
            <a href="{$WEB_ROOT}/cart.php?a=add&domain=register" class="tg-btn q4i-hero-ghost btn-sm">
                <i class="fas fa-search mr-1"></i> {$q4iL.ca_register_domain|default:'Register Domain'}
            </a>
        {/if}
        <button type="button" class="tg-btn q4i-hero-ghost btn-sm" data-q4i-ai-launch="diagnose">
            <i class="fas fa-heartbeat mr-1"></i> {$q4iL.ca_ai_health|default:'AI Site Health'}
        </button>
    </div>
</div>

{foreach $addons_html as $addon_html}
    <div class="mb-3">
        {$addon_html}
    </div>
{/foreach}

{if $captchaError}
    <div class="alert alert-danger">
        {$captchaError}
    </div>
{/if}

<div class="client-home-cards">
    <div class="row">
        <div class="col-12">
            {function name=outputHomePanels}
                <div menuItemName="{$item->getName()}" class="card card-accent-{$item->getExtra('color')}{if $item->getClass()} {$item->getClass()}{/if}"{if $item->getAttribute('id')} id="{$item->getAttribute('id')}"{/if}>
                    <div class="card-header d-flex align-items-center justify-content-between">
                        <h3 class="card-title m-0">
                            {if $item->hasIcon()}<i class="{$item->getIcon()} text-primary mr-1"></i>{/if}
                            {$item->getLabel()}
                            {if $item->hasBadge()}&nbsp;<span class="badge badge-primary">{$item->getBadge()}</span>{/if}
                        </h3>
                        {if $item->getExtra('btn-link') && $item->getExtra('btn-text')}
                            <div>
                                <a href="{$item->getExtra('btn-link')}" class="btn btn-default bg-color-{$item->getExtra('color')} btn-xs">
                                    {if $item->getExtra('btn-icon')}<i class="{$item->getExtra('btn-icon')}"></i>{/if}
                                    {$item->getExtra('btn-text')}
                                </a>
                            </div>
                        {/if}
                    </div>
                    {if $item->hasBodyHtml()}
                        <div class="card-body">
                            {$item->getBodyHtml()}
                        </div>
                    {/if}
                    {if $item->hasChildren()}
                        <div class="list-group list-group-flush{if $item->getChildrenAttribute('class')} {$item->getChildrenAttribute('class')}{/if}">
                            {foreach $item->getChildren() as $childItem}
                                {if $childItem->getUri()}
                                    <a menuItemName="{$childItem->getName()}" href="{$childItem->getUri()}" class="list-group-item list-group-item-action{if $childItem->getClass()} {$childItem->getClass()}{/if}{if $childItem->isCurrent()} active{/if}"{if $childItem->getAttribute('dataToggleTab')} data-toggle="tab"{/if}{if $childItem->getAttribute('target')} target="{$childItem->getAttribute('target')}"{/if} id="{$childItem->getId()}">
                                        {if $childItem->hasIcon()}<i class="{$childItem->getIcon()} mr-1"></i>{/if}
                                        {$childItem->getLabel()}
                                        {if $childItem->hasBadge()}&nbsp;<span class="badge badge-secondary float-right">{$childItem->getBadge()}</span>{/if}
                                    </a>
                                {else}
                                    <div menuItemName="{$childItem->getName()}" class="list-group-item list-group-item-action{if $childItem->getClass()} {$childItem->getClass()}{/if}" id="{$childItem->getId()}">
                                        {if $childItem->hasIcon()}<i class="{$childItem->getIcon()} mr-1"></i>{/if}
                                        {$childItem->getLabel()}
                                        {if $childItem->hasBadge()}&nbsp;<span class="badge badge-secondary float-right">{$childItem->getBadge()}</span>{/if}
                                    </div>
                                {/if}
                            {/foreach}
                        </div>
                    {/if}
                    {if $item->hasFooterHtml()}
                        <div class="card-footer">
                            {$item->getFooterHtml()}
                        </div>
                    {/if}
                </div>
            {/function}

            {foreach $panels as $item}
                {if $item->getExtra('colspan')}
                    {outputHomePanels}
                    {assign "panels" $panels->removeChild($item->getName())}
                {/if}
            {/foreach}

        </div>
        <div class="col-md-6 col-lg-12 col-xl-6">

            {foreach $panels as $item}
                {if $item@iteration is odd}
                    {outputHomePanels}
                {/if}
            {/foreach}

        </div>
        <div class="col-md-6 col-lg-12 col-xl-6">

            {foreach $panels as $item}
                {if $item@iteration is even}
                    {outputHomePanels}
                {/if}
            {/foreach}

        </div>
    </div>
</div>
