{if !empty($q4iPlansList)}
    {assign var="q4iPlanCount" value=$q4iPlansList|count}
    {if $q4iCardVariant|default:'four' eq 'two'}
        {assign var="q4iColClass" value="col-lg-4 col-md-6"}
        {if $q4iPlanCount == 4 || $q4iPlanCount == 8}
            {assign var="q4iColClass" value="col-xl-3 col-lg-6 col-md-6"}
        {elseif $q4iPlanCount == 2}
            {assign var="q4iColClass" value="col-lg-5 col-md-6"}
        {elseif $q4iPlanCount == 1}
            {assign var="q4iColClass" value="col-lg-6 col-md-8"}
        {/if}
        <div class="row justify-content-center gutter-y-30">
            {foreach $q4iPlansList as $plan}
                <div class="{$q4iColClass}">
                    <div class="pricing__box pricing__box-two{if $plan.is_popular} active{/if}{if $plan.features|count > 5} q4i-has-more{/if}">
                        {if $plan.is_popular}
                            <span class="popular">{$q4iL.plan_most_popular|default:'Most Popular'}</span>
                        {/if}
                        <div class="pricing__plan">
                            <h4 class="title">{$plan.name|escape}</h4>
                            <p>{$plan.tagline|escape|truncate:95}</p>
                        </div>
                        <div class="pricing__price">
                            <h2 class="price monthly_price"><span class="q4i-amt">{$plan.monthly_price_short|default:$plan.monthly_price|escape}</span><span class="q4i-cycle">{$plan.monthly_cycle|replace:'/month':'/mo'|replace:'/year':'/yr'|escape}</span></h2>
                            <h2 class="price annual_price"><span class="q4i-amt">{$plan.annual_price_short|default:$plan.annual_price|escape}</span><span class="q4i-cycle">{$plan.annual_cycle|replace:'/month':'/mo'|replace:'/year':'/yr'|escape}</span></h2>
                            {if $plan.setup_fee}
                                <p>{$plan.setup_fee|escape} {$q4iL.plan_setup_fee|default:'setup fee'}</p>
                            {else}
                                <p>{$plan.group_name|escape} &bull; {$plan.currency_code|default:'USD'|escape} &bull; {$q4iL.plan_instant_setup|default:'Instant setup'}</p>
                            {/if}
                            {if $plan.save_badge}
                                <span class="price-off">{$plan.save_badge|escape}</span>
                            {elseif $plan.is_popular}
                                <span class="price-off">{$q4iL.plan_best_value|default:'Best Value'}</span>
                            {/if}
                        </div>
                        <div class="pricing__btn">
                            <a href="{$WEB_ROOT}/{$plan.order_url}" class="tg-btn tg-border-btn">
                                {$q4iL.plan_order|default:'Order'} {$plan.name|escape} <i class="fas fa-arrow-right ml-2"></i>
                            </a>
                        </div>
                        <div class="pricing__list">
                            <ul class="list-wrap">
                                {foreach $plan.features as $feat}
                                    <li>
                                        <div class="icon"><i class="fas fa-check"></i></div>
                                        <div class="content"><span>{$feat|escape}</span></div>
                                    </li>
                                {/foreach}
                            </ul>
                        </div>
                        {if $plan.features|count > 5}
                            <div class="pricing__select">
                                <span class="more-item">{$q4iL.plan_more_features|default:'More Features'}</span>
                                <span class="less-item">{$q4iL.plan_less_features|default:'Less Features'}</span>
                            </div>
                        {/if}
                    </div>
                </div>
            {/foreach}
        </div>
    {else}
        {assign var="q4iColClass" value="col-lg-4 col-md-6"}
        {if $q4iPlanCount == 4 || $q4iPlanCount == 8}
            {assign var="q4iColClass" value="col-xl-3 col-lg-6 col-md-6"}
        {elseif $q4iPlanCount == 2}
            {assign var="q4iColClass" value="col-lg-5 col-md-6"}
        {elseif $q4iPlanCount == 1}
            {assign var="q4iColClass" value="col-lg-6 col-md-8"}
        {/if}
        <div class="row gutter-y-30 justify-content-center">
            {foreach $q4iPlansList as $plan}
                <div class="{$q4iColClass}">
                    <div class="pricing__box-four{if $plan.is_popular} active{/if}{if $plan.features|count > 5} q4i-has-more{/if}">
                        <div class="pricing__box-top">
                            <div class="pricing__plan">
                                <h4 class="title">
                                    <span>{$plan.name|escape}</span>
                                    {if $plan.is_popular}
                                        <span class="price-off active">{$q4iL.plan_popular|default:'Popular'}</span>
                                    {elseif $plan.save_badge}
                                        <span class="price-off">{$plan.save_badge|escape}</span>
                                    {/if}
                                </h4>
                                <p>{$plan.tagline|escape|truncate:95}</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price"><span class="q4i-amt">{$plan.monthly_price_short|default:$plan.monthly_price|escape}</span><span class="q4i-cycle">{$plan.monthly_cycle|replace:'/month':'/mo'|replace:'/year':'/yr'|escape}</span></h2>
                                <h2 class="price annual_price"><span class="q4i-amt">{$plan.annual_price_short|default:$plan.annual_price|escape}</span><span class="q4i-cycle">{$plan.annual_cycle|replace:'/month':'/mo'|replace:'/year':'/yr'|escape}</span></h2>
                                <p>{if $plan.setup_fee}{$plan.setup_fee|escape} {$q4iL.plan_setup_fee|default:'setup fee'}{else}{$plan.group_name|escape} &bull; {$plan.currency_code|default:'USD'|escape} &bull; {$q4iL.plan_free_ssl|default:'Free SSL'}{/if}</p>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/{$plan.order_url}" class="tg-btn">
                                    {$q4iL.plan_get_started|default:'Get Started'}
                                    <svg width="20" height="20" viewBox="0 0 21 20" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M4.66797 10H16.3346" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                        <path d="M13 13.3333L16.3333 10" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                        <path d="M13 6.66663L16.3333 9.99996" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                    </svg>
                                </a>
                            </div>
                        </div>
                        <div class="pricing__box-bottom">
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    {foreach $plan.features as $feat}
                                        <li>
                                            <div class="icon"><i class="fas fa-check"></i></div>
                                            <div class="content"><span>{$feat|escape}</span></div>
                                        </li>
                                    {/foreach}
                                </ul>
                            </div>
                            {if $plan.features|count > 5}
                                <div class="pricing__select">
                                    <span class="more-item">More Features</span>
                                    <span class="less-item">Less Features</span>
                                </div>
                            {/if}
                        </div>
                    </div>
                </div>
            {/foreach}
        </div>
    {/if}
{/if}
