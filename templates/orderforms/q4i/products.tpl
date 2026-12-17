{include file="orderforms/q4i/common.tpl"}

<div id="order-standard_cart">
    <div class="row">
        <div class="cart-sidebar q4i-cart-sidebar">
            {include file="orderforms/q4i/sidebar-categories.tpl"}
        </div>

        <div class="cart-body q4i-cart-body">
            <div class="header-lined">
                <div class="d-flex flex-wrap align-items-center justify-content-between" style="gap: 12px;">
                    <div>
                        <h1>
                            {if $productGroup.headline}
                                {$productGroup.headline}
                            {else}
                                {$productGroup.name}
                            {/if}
                        </h1>
                        {if $productGroup.tagline}
                            <p>{$productGroup.tagline}</p>
                        {/if}
                    </div>
                    {if !$loggedin && $currencies}
                        <form method="post" action="{$WEB_ROOT}/cart.php{if $gid}?gid={$gid}{/if}" class="d-none d-lg-block">
                            <select name="currency" onchange="submit()" class="form-control form-control-sm custom-select">
                                {foreach from=$currencies item=listcurr}
                                    <option value="{$listcurr.id}"{if $listcurr.id == $activeCurrency.id} selected{/if}>{$listcurr.prefix} {$listcurr.code}</option>
                                {/foreach}
                            </select>
                        </form>
                    {/if}
                </div>
            </div>

            {if $errormessage}
                <div class="alert alert-danger">
                    {$errormessage}
                </div>
            {elseif !$productGroup}
                <div class="alert alert-info">
                    {lang key='orderForm.selectCategory'}
                </div>
            {/if}

            {include file="orderforms/q4i/sidebar-categories-collapsed.tpl"}

            <div class="q4i-products-grid" id="products">
                <div class="row gutter-y-30 justify-content-center">
                    {foreach $products as $key => $product}
                        {$idPrefix = ($product.bid) ? ("bundle"|cat:$product.bid) : ("product"|cat:$product.pid)}
                        <div class="col-xl-4 col-md-6">
                            <div class="pricing__box-four q4i-order-card{if $product.isFeatured} active{/if}" id="{$idPrefix}">
                                <div class="pricing__box-top">
                                    <div class="pricing__plan">
                                        <h4 class="title" id="{$idPrefix}-name">
                                            {$product.name}
                                            {if $product.isFeatured}
                                                <span class="price-off active">Popular</span>
                                            {elseif $product.stockControlEnabled}
                                                <span class="price-off">{$product.qty} {$LANG.orderavailable}</span>
                                            {/if}
                                        </h4>
                                        {if $product.featuresdesc}
                                            <p id="{$idPrefix}-description">{$product.featuresdesc|strip_tags|truncate:120}</p>
                                        {elseif !$product.features && $product.description}
                                            <p>{$product.description|strip_tags|truncate:120}</p>
                                        {/if}
                                    </div>

                                    <div class="pricing__price" id="{$idPrefix}-price">
                                        {if $product.bid}
                                            <h2 class="price">{if $product.displayprice}{$product.displayprice}{else}{$LANG.bundledeal}{/if} <span>/{$LANG.orderpaymenttermonetime}</span></h2>
                                            <p>{$LANG.bundledeal}</p>
                                        {elseif $product.paytype eq "free"}
                                            <h2 class="price">{$LANG.orderfree} <span>/{$LANG.orderpaymenttermfreeaccount}</span></h2>
                                            <p>{$LANG.orderpaymenttermfreeaccount}</p>
                                        {elseif $product.paytype eq "onetime"}
                                            <h2 class="price">{$product.pricing.onetime} <span>/{$LANG.orderpaymenttermonetime}</span></h2>
                                            <p>{$LANG.orderpaymenttermonetime}</p>
                                        {else}
                                            <h2 class="price">
                                                {$product.pricing.minprice.price}
                                                <span>
                                                    /{if $product.pricing.minprice.cycle eq "monthly"}{$LANG.orderpaymenttermmonthly}
                                                    {elseif $product.pricing.minprice.cycle eq "quarterly"}{$LANG.orderpaymenttermquarterly}
                                                    {elseif $product.pricing.minprice.cycle eq "semiannually"}{$LANG.orderpaymenttermsemiannually}
                                                    {elseif $product.pricing.minprice.cycle eq "annually"}{$LANG.orderpaymenttermannually}
                                                    {elseif $product.pricing.minprice.cycle eq "biennially"}{$LANG.orderpaymenttermbiennially}
                                                    {elseif $product.pricing.minprice.cycle eq "triennially"}{$LANG.orderpaymenttermtriennially}
                                                    {else}{$product.pricing.minprice.cycleText}{/if}
                                                </span>
                                            </h2>
                                            {if $product.pricing.hasconfigoptions || $product.pricing.minprice.setupFee}
                                                <p>
                                                    {if $product.pricing.hasconfigoptions}{$LANG.startingfrom}{/if}
                                                    {if $product.pricing.hasconfigoptions && $product.pricing.minprice.setupFee} &bull; {/if}
                                                    {if $product.pricing.minprice.setupFee}{$product.pricing.minprice.setupFee->toPrefixed()} {$LANG.ordersetupfee}{/if}
                                                </p>
                                            {/if}
                                        {/if}
                                    </div>

                                    <div class="pricing__btn">
                                        <a href="{$product.productUrl}" class="tg-btn" id="{$idPrefix}-order-button"{if $product.hasRecommendations} data-has-recommendations="1"{/if}>
                                            {$LANG.ordernowbutton}
                                            <svg width="21" height="20" viewBox="0 0 21 20" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                <path d="M4.66797 10H16.3346" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                                <path d="M13 13.3333L16.3333 10" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                                <path d="M13 6.66663L16.3333 9.99996" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                            </svg>
                                        </a>
                                    </div>
                                </div>

                                <div class="pricing__box-bottom">
                                    <div class="pricing__list">
                                        {if $product.features}
                                            {assign var="seenFeatures" value=[]}
                                            <ul class="list-wrap">
                                                {foreach $product.features as $feature => $value}
                                                    {assign var="featNormalized" value="`$value` `$feature`"|lower|trim}
                                                    {if !in_array($featNormalized, $seenFeatures)}
                                                        {append var="seenFeatures" value=$featNormalized}
                                                        <li id="{$idPrefix}-feature{$value@iteration}">
                                                            <div class="icon"><i class="fas fa-check"></i></div>
                                                            <div class="content"><span><strong>{$value|trim}</strong> {$feature|trim}</span></div>
                                                        </li>
                                                    {/if}
                                                {/foreach}
                                            </ul>
                                        {elseif $product.description}
                                            <div class="small text-muted">
                                                {$product.description}
                                            </div>
                                        {/if}
                                    </div>
                                </div>
                            </div>
                        </div>
                    {/foreach}
                </div>
            </div>

            {if count($productGroup.features) > 0}
                <div class="q4i-included-box">
                    <h4><i class="fas fa-shield-alt text-primary mr-2"></i>{$LANG.orderForm.includedWithPlans}</h4>
                    <ul class="q4i-included-pills">
                        {foreach $productGroup.features as $features}
                            <li><i class="fas fa-check"></i>{$features.feature}</li>
                        {/foreach}
                    </ul>
                </div>
            {/if}
        </div>
    </div>
</div>

{include file="orderforms/standard_cart/recommendations-modal.tpl"}

<script src="{$BASE_PATH_JS}/whmcs/recommendations.min.js"></script>
