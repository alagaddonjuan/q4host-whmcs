<div class="sidebar-collapsed d-lg-none mb-4">
    <div class="row gutter-20">
        {foreach $secondarySidebar as $panel}
            {if $panel->hasChildren()}
                <div class="col-sm-6 mb-2">
                    <div class="card border">
                        <div class="m-0 panel-heading card-header">
                            <h3 class="panel-title">
                                {if $panel->hasIcon()}<i class="{$panel->getIcon()}"></i>&nbsp;{/if}
                                {$panel->getLabel()}
                                {if $panel->hasBadge()}&nbsp;<span class="badge badge-primary">{$panel->getBadge()}</span>{/if}
                            </h3>
                        </div>
                        <div class="panel-body card-body p-2">
                            {if stripos($panel->getName(), 'categor') !== false}
                                <form role="form">
                                    <select class="form-control custom-select" onchange="selectChangeNavigate(this)">
                                        {assign var='hasCurrent' value=false}
                                        {foreach $panel->getChildren() as $child}
                                            <option value="{$child->getUri()}"{if $child->isCurrent()} selected="selected"{/if}>
                                                {$child->getLabel()}{if $child->hasBadge()} ({$child->getBadge()}){/if}
                                            </option>
                                            {if !$hasCurrent and $child->isCurrent()}
                                                {assign var='hasCurrent' value=true}
                                            {/if}
                                        {/foreach}
                                        {if !$hasCurrent}
                                            <option value="" selected="selected">- {lang key="cartchooseanothercategory"} -</option>
                                        {/if}
                                    </select>
                                </form>
                            {else}
                                <div class="d-flex flex-wrap" style="gap: 6px;">
                                    {foreach $panel->getChildren() as $child}
                                        {if $child->getUri()}
                                            <a href="{$child->getUri()}" class="btn btn-sm {if $child->isCurrent()}btn-primary{else}btn-outline-primary{/if}">
                                                {if $child->hasIcon()}<i class="{$child->getIcon()} mr-1"></i>{/if}{$child->getLabel()}
                                            </a>
                                        {/if}
                                    {/foreach}
                                </div>
                            {/if}
                        </div>
                    </div>
                </div>
            {/if}
        {/foreach}

        {if !$loggedin && $currencies}
            <div class="col-12 mt-2">
                <form method="post" action="{$WEB_ROOT}/cart.php{if $action}?a={$action}{if $domain}&domain={$domain}{/if}{elseif $gid}?gid={$gid}{/if}">
                    <select name="currency" onchange="submit()" class="form-control custom-select">
                        <option value="">{$LANG.choosecurrency}</option>
                        {foreach from=$currencies item=listcurr}
                            <option value="{$listcurr.id}"{if $listcurr.id == $activeCurrency.id} selected{/if}>{$listcurr.prefix} {$listcurr.code}</option>
                        {/foreach}
                    </select>
                </form>
            </div>
        {/if}
    </div>
</div>
