{assign var="q4iAuthLayout" value=false scope="global"}
{if !$loggedin && ($templatefile == 'login' || $templatefile == 'clientregister' || $templatefile == 'password-reset-container' || $filename == 'login' || $filename == 'register' || $filename == 'pwreset')}
    {assign var="q4iAuthLayout" value=true scope="global"}
{/if}

{assign var="q4iFullWidthPage" value=false scope="global"}
{if $templatefile == 'homepage' || $templatefile == 'about' || $templatefile == 'pricing' || $templatefile == 'web-hosting' || $templatefile == 'wordpress-hosting' || $templatefile == 'cloud-hosting' || $templatefile == 'vps-hosting' || $templatefile == 'shared-hosting' || $templatefile == 'nvme-hosting' || $templatefile == 'dedicated-hosting' || $templatefile == 'domains' || $templatefile == 'domain-transfer' || $templatefile == 'website-migration' || $templatefile == 'reviews' || $templatefile == 'terms-conditions' || $templatefile == 'privacy-policy' || $templatefile == 'blog' || $templatefile == 'blog-details' || $templatefile == 'contact' || $templatefile == 'clientregister' || $templatefile == 'error/page-not-found' || $templatefile == 'error/unknown-routepath'}
    {assign var="q4iFullWidthPage" value=true scope="global"}
{/if}

<!doctype html>
<html class="no-js" lang="en">
<head>
    <meta charset="{$charset}" />
    <meta http-equiv="x-ua-compatible" content="ie=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>{if $kbarticle.title}{$kbarticle.title} - {/if}{$pagetitle} - {$companyname}</title>
    {include file="$template/includes/head.tpl"}
    {$headoutput}
</head>
<body class="{if $q4iAuthLayout}q4i-auth-page{elseif !$q4iFullWidthPage}q4i-whmcs-layout{/if}{if $loggedin || $adminMasqueradingAsClient || $adminLoggedIn} q4i-has-topbar{/if}" data-phone-cc-input="{$phoneNumberInputStyle}">
    {if $captcha}{$captcha->getMarkup()}{/if}
    {$headeroutput}

    <!-- Preloader -->
    <div id="preloader" class="q4i-preloader">
        <div class="q4i-favicon-loader" aria-label="Loading">
            <span class="q4i-favicon-ring"></span>
            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/favicon.png" alt="{$companyname}" width="40" height="40">
        </div>
    </div>

    <!-- Scroll-top -->
    <button class="scroll__top scroll-to-target" data-target="html" type="button" aria-label="Scroll to top">
        <i class="fas fa-chevron-up"></i>
    </button>

{if !$q4iAuthLayout}
    <!-- header-area -->
    <header class="{if $templatefile == 'homepage'}transparent-header{/if}">
        {if $loggedin || $adminMasqueradingAsClient || $adminLoggedIn}
            <div class="q4i-client-topbar">
                <div class="container">
                    <div class="d-flex flex-wrap align-items-center justify-content-between">
                        <div class="d-flex align-items-center">
                            <button type="button" class="btn-topbar" data-toggle="popover" id="accountNotifications" data-placement="bottom">
                                <i class="far fa-bell"></i>
                                {if count($clientAlerts) > 0}
                                    <span class="q4i-alert-pill">{count($clientAlerts)} {lang key='notifications'}</span>
                                {else}
                                    <span class="d-none d-sm-inline">{lang key='nonotifications'}</span>
                                {/if}
                            </button>
                            <div id="accountNotificationsContent" class="w-hidden">
                                <ul class="client-alerts">
                                {foreach $clientAlerts as $alert}
                                    <li>
                                        <a href="{$alert->getLink()}">
                                            <i class="fas fa-fw fa-{if $alert->getSeverity() == 'danger'}exclamation-circle{elseif $alert->getSeverity() == 'warning'}exclamation-triangle{elseif $alert->getSeverity() == 'info'}info-circle{else}check-circle{/if}"></i>
                                            <div class="message">{$alert->getMessage()}</div>
                                        </a>
                                    </li>
                                {foreachelse}
                                    <li class="none">{lang key='notificationsnone'}</li>
                                {/foreach}
                                </ul>
                            </div>
                        </div>
                        <div class="d-flex flex-wrap align-items-center">
                            {if $loggedin}
                                <a href="{$WEB_ROOT}/clientarea.php?action=details">
                                    <i class="fas fa-user-circle"></i>
                                    <span>{if $client.companyname}{$client.companyname}{else}{$client.fullName}{/if}</span>
                                </a>
                                <a href="{routePath('user-accounts')}" title="{lang key='navSwitchAccount'}">
                                    <i class="fas fa-random"></i>
                                    <span class="d-none d-md-inline">{lang key='navSwitchAccount'}</span>
                                </a>
                                <a href="{$WEB_ROOT}/logout.php">
                                    <i class="fas fa-sign-out-alt"></i>
                                    <span class="d-none d-md-inline">{lang key='logouttitle'}</span>
                                </a>
                            {/if}
                            {if $adminMasqueradingAsClient || $adminLoggedIn}
                                <a href="{$WEB_ROOT}/logout.php?returntoadmin=1" class="q4i-admin-return">
                                    <i class="fas fa-redo-alt"></i>
                                    <span>{lang key="admin.returnToAdmin"}</span>
                                </a>
                            {/if}
                        </div>
                    </div>
                </div>
            </div>
        {/if}
        <div id="header-fixed-height"></div>
        <div id="sticky-header" class="tg-header__area {if $templatefile == 'homepage'}tg-header__area-four{else}tg-header__area-three{/if}">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <div class="tgmenu__wrap">
                            <nav class="tgmenu__nav">
                                <div class="logo">
                                    <a href="{$WEB_ROOT}/index.php">
                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/logo/q4i-logo-color.png" alt="{$companyname}" style="max-height: 44px; width: auto;">
                                    </a>
                                </div>
                                <div class="tgmenu__navbar-wrap tgmenu__main-menu d-none d-lg-flex">
                                    <ul class="navigation">
                                        <li class="{if $templatefile == 'homepage'}active{/if}">
                                            <a href="{$WEB_ROOT}/index.php">{$q4iL.nav_home|default:'Home'}</a>
                                        </li>
                                        <li class="menu-item-has-children tg-mega-menu-has-children {if $templatefile == 'web-hosting' || $templatefile == 'wordpress-hosting' || $templatefile == 'cloud-hosting' || $templatefile == 'shared-hosting' || $templatefile == 'vps-hosting' || $templatefile == 'nvme-hosting' || $templatefile == 'dedicated-hosting'}active{/if}">
                                            <a href="{$WEB_ROOT}/pricing.php">{$q4iL.nav_hosting|default:'Hosting'}</a>
                                            <div class="tg-mega-menu-wrap tg-mega-menu-wrap-two">
                                                <div class="tg-mega-menu-left-side">
                                                    <h5 class="mega-menu-title mega-menu-title-two">{$q4iL.mega_hosting_title|default:'RELIABLE HOSTING PLANS'}</h5>
                                                    <div class="row gutter-y-24">
                                                        <div class="col-lg-6">
                                                            <div class="mega-menu-item-two">
                                                                <a href="{$WEB_ROOT}/web-hosting.php">
                                                                    <div class="icon">
                                                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/hosting_icon01.svg" alt="Web Hosting">
                                                                    </div>
                                                                    <div class="content">
                                                                        <strong class="title">{$q4iL.svc_web_hosting|default:'Web Hosting'}</strong>
                                                                        <span>{$q4iL.svc_web_short|default:'Fast, secure, and reliable hosting solutions for growing sites'}</span>
                                                                    </div>
                                                                </a>
                                                            </div>
                                                        </div>
                                                        <div class="col-lg-6">
                                                            <div class="mega-menu-item-two">
                                                                <a href="{$WEB_ROOT}/wordpress-hosting.php">
                                                                    <div class="icon">
                                                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/hosting_icon02.svg" alt="WordPress Hosting">
                                                                    </div>
                                                                    <div class="content">
                                                                        <strong class="title">{$q4iL.svc_wp_hosting|default:'WordPress Hosting'}</strong>
                                                                        <span>{$q4iL.svc_wp_short|default:'Optimized, managed, and high-performance WordPress hosting'}</span>
                                                                    </div>
                                                                </a>
                                                            </div>
                                                        </div>
                                                        <div class="col-lg-6">
                                                            <div class="mega-menu-item-two">
                                                                <a href="{$WEB_ROOT}/cloud-hosting.php">
                                                                    <div class="icon">
                                                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/hosting_icon03.svg" alt="Cloud Hosting">
                                                                    </div>
                                                                    <div class="content">
                                                                        <strong class="title">{$q4iL.svc_cloud_hosting|default:'Cloud Hosting'}</strong>
                                                                        <span>{$q4iL.svc_cloud_short|default:'Scalable cloud infrastructure engineered for uptime'}</span>
                                                                    </div>
                                                                </a>
                                                            </div>
                                                        </div>
                                                        <div class="col-lg-6">
                                                            <div class="mega-menu-item-two">
                                                                <a href="{$WEB_ROOT}/shared-hosting.php">
                                                                    <div class="icon">
                                                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/hosting_icon04.svg" alt="Shared Hosting">
                                                                    </div>
                                                                    <div class="content">
                                                                        <strong class="title">{$q4iL.svc_shared_hosting|default:'Shared Hosting'}</strong>
                                                                        <span>{$q4iL.svc_shared_short|default:'Affordable SSD hosting packed with free SSL & daily backups'}</span>
                                                                    </div>
                                                                </a>
                                                            </div>
                                                        </div>
                                                        <div class="col-lg-6">
                                                            <div class="mega-menu-item-two">
                                                                <a href="{$WEB_ROOT}/vps-hosting.php">
                                                                    <div class="icon">
                                                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/hosting_icon05.svg" alt="VPS Hosting">
                                                                    </div>
                                                                    <div class="content">
                                                                        <strong class="title">{$q4iL.svc_vps_hosting|default:'VPS Hosting'}</strong>
                                                                        <span>{$q4iL.svc_vps_short|default:'Dedicated virtual resources with full root control'}</span>
                                                                    </div>
                                                                </a>
                                                            </div>
                                                        </div>
                                                        <div class="col-lg-6">
                                                            <div class="mega-menu-item-two">
                                                                <a href="{$WEB_ROOT}/nvme-hosting.php">
                                                                    <div class="icon">
                                                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/hosting_icon06.svg" alt="NVMe Hosting">
                                                                    </div>
                                                                    <div class="content">
                                                                        <strong class="title">{$q4iL.svc_nvme_hosting|default:'NVMe Hosting'}</strong>
                                                                        <span>{$q4iL.svc_nvme_short|default:'Ultra-low latency NVMe storage for mission-critical apps'}</span>
                                                                    </div>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="tg-mega-menu-right-side">
                                                    <a href="{$WEB_ROOT}/cart.php">
                                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/menu-images/mega_menu-img.jpg" alt="Q4I Hosting Offer">
                                                        <h2 class="title"><span>{$q4iL.mega_save_annual|default:'Save More'}</span> {$q4iL.mega_with_annual|default:'with Annual Hosting'}</h2>
                                                    </a>
                                                </div>
                                            </div>
                                        </li>
                                        <li class="menu-item-has-children tg-mega-menu-has-children {if $templatefile == 'domains' || $templatefile == 'domain-transfer' || $templatefile == 'website-migration' || $templatefile == 'domain-pricing'}active{/if}">
                                            <a href="{$WEB_ROOT}/domains.php">{$q4iL.nav_domain|default:'Domain'}</a>
                                            <div class="tg-mega-menu-wrap tg-mega-menu-wrap-three">
                                                <div class="tg-mega-menu-left-side-two">
                                                    <h5 class="mega-menu-title mega-menu-title-two">{$q4iL.mega_domain_title|default:'DOMAIN & MIGRATION'}</h5>
                                                    <div class="mega-menu-item-wrap">
                                                        <div class="mega-menu-item-two mega-menu-item-three">
                                                            <a href="{$WEB_ROOT}/domains.php">
                                                                <div class="icon">
                                                                    <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/domain_icon01.svg" alt="Domain Search">
                                                                </div>
                                                                <div class="content">
                                                                    <strong class="title">{$q4iL.dom_search_title|default:'Domain Name Search'}</strong>
                                                                    <span>{$q4iL.dom_search_short|default:'Find and register your ideal domain name instantly'}</span>
                                                                </div>
                                                            </a>
                                                        </div>
                                                        <div class="mega-menu-item-two mega-menu-item-three">
                                                            <a href="{$WEB_ROOT}/domain-transfer.php">
                                                                <div class="icon">
                                                                    <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/domain_icon02.svg" alt="Domain Transfer">
                                                                </div>
                                                                <div class="content">
                                                                    <strong class="title">{$q4iL.dom_transfer_title|default:'Domain Transfer'}</strong>
                                                                    <span>{$q4iL.dom_transfer_short_pre|default:'Transfer your domain seamlessly to'} {$companyname}</span>
                                                                </div>
                                                            </a>
                                                        </div>
                                                        <div class="mega-menu-item-two mega-menu-item-three">
                                                            <a href="{$WEB_ROOT}/website-migration.php">
                                                                <div class="icon">
                                                                    <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/domain_icon03.svg" alt="Migrate Website">
                                                                </div>
                                                                <div class="content">
                                                                    <strong class="title">{$q4iL.dom_migrate_title|default:'Migrate Your Website'}</strong>
                                                                    <span>{$q4iL.dom_migrate_short|default:'Zero-downtime migration handled by our engineering team'}</span>
                                                                </div>
                                                            </a>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="tg-mega-menu-right-side-two">
                                                    <h5 class="mega-menu-title mega-menu-title-two">{$q4iL.mega_domain_tools|default:'DOMAIN PRICING & TOOLS'}</h5>
                                                    <div class="reliable__box">
                                                        <h2 class="title">{$q4iL.mega_domain_lookup_title|default:'All TLD Pricing & Instant Lookup'}</h2>
                                                        <p>{$q4iL.mega_domain_lookup_desc|default:'Check availability across global TLDs, transfer existing domains, and manage DNS effortlessly.'}</p>
                                                        <a href="{routePath('domain-pricing')}" class="tg-btn tg-border-btn-four">{$q4iL.mega_view_domain_pricing|default:'View Domain Pricing'}
                                                            <svg width="20" height="20" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                                <path d="M9.16797 7.5L11.668 10L9.16797 12.5" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                                                <path d="M2.5 10C2.5 10.9849 2.69399 11.9602 3.0709 12.8701C3.44781 13.7801 4.00026 14.6069 4.6967 15.3033C5.39314 15.9997 6.21993 16.5522 7.12987 16.9291C8.03982 17.306 9.01509 17.5 10 17.5C10.9849 17.5 11.9602 17.306 12.8701 16.9291C13.7801 16.5522 14.6069 15.9997 15.3033 15.3033C15.9997 14.6069 16.5522 13.7801 16.9291 12.8701C17.306 11.9602 17.5 10.9849 17.5 10C17.5 8.01088 16.7098 6.10322 15.3033 4.6967C13.8968 3.29018 11.9891 2.5 10 2.5C8.01088 2.5 6.10322 3.29018 4.6967 4.6967C3.29018 6.10322 2.5 8.01088 2.5 10Z" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                                            </svg>
                                                        </a>
                                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/reliable_shape.svg" alt="shape" class="shape">
                                                    </div>
                                                </div>
                                            </div>
                                        </li>
                                        <li class="{if $templatefile == 'pricing'}active{/if}">
                                            <a href="{$WEB_ROOT}/pricing.php">{$q4iL.nav_pricing|default:'Pricing'}</a>
                                        </li>
                                        {if $loggedin}
                                            <li class="menu-item-has-children">
                                                <a href="{$WEB_ROOT}/clientarea.php">{$q4iL.nav_portal|default:'Portal'}</a>
                                                <ul class="sub-menu">
                                                    <li><a href="{$WEB_ROOT}/clientarea.php">{$q4iL.nav_dashboard|default:'Dashboard'}</a></li>
                                                    <li><a href="{$WEB_ROOT}/clientarea.php?action=services">{lang key='clientareanavservices'}</a></li>
                                                    <li><a href="{$WEB_ROOT}/clientarea.php?action=domains">{lang key='clientareanavdomains'}</a></li>
                                                    <li><a href="{$WEB_ROOT}/clientarea.php?action=invoices">{lang key='navinvoices'}</a></li>
                                                    <li><a href="{$WEB_ROOT}/supporttickets.php">{lang key='navtickets'}</a></li>
                                                    <li><a href="{$WEB_ROOT}/submitticket.php">{$q4iL.nav_open_ticket|default:'Open Ticket'}</a></li>
                                                    {if $condlinks.affiliates}
                                                        <li><a href="{$WEB_ROOT}/affiliates.php">{lang key='affiliatestitle'}</a></li>
                                                    {/if}
                                                    <li><a href="{$WEB_ROOT}/clientarea.php?action=details">{lang key='clientareanavdetails'}</a></li>
                                                </ul>
                                            </li>
                                        {/if}
                                        <li class="{if $templatefile == 'contact'}active{/if}">
                                            <a href="{$WEB_ROOT}/contact.php">{$q4iL.nav_contact|default:'Contact'}</a>
                                        </li>
                                        <li class="menu-item-has-children d-lg-none">
                                            <a href="#">{$q4iL.nav_company_resources|default:'Company &amp; Resources'}</a>
                                            <ul class="sub-menu">
                                                <li><a href="{$WEB_ROOT}/about.php">{$q4iL.page_about|default:'About Us'}</a></li>
                                                <li><a href="{$WEB_ROOT}/reviews.php">{$q4iL.page_reviews|default:'Client Reviews'}</a></li>
                                                <li><a href="{$WEB_ROOT}/blog.php">{$q4iL.page_blog|default:'Hosting Blog'}</a></li>
                                                <li><a href="{routePath('announcement-index')}">{lang key='announcementstitle'}</a></li>
                                                <li><a href="{routePath('knowledgebase-index')}">{lang key='knowledgebasetitle'}</a></li>
                                                <li><a href="{$WEB_ROOT}/serverstatus.php">{lang key='networkstatustitle'}</a></li>
                                                <li><a href="{$WEB_ROOT}/terms-conditions.php">{$q4iL.page_terms|default:'Terms &amp; Conditions'}</a></li>
                                                <li><a href="{$WEB_ROOT}/privacy-policy.php">{$q4iL.page_privacy|default:'Privacy Policy'}</a></li>
                                            </ul>
                                        </li>
                                    </ul>
                                </div>
                                <div class="tgmenu__action tgmenu__action-three">
                                    <ul class="list-wrap">
                                        {assign var="q4iCurrList" value=$q4iCurrencies|default:$currencies}
                                        {assign var="q4iCurrNow" value=$q4iActiveCurrency|default:$activeCurrency}
                                        {if $q4iCurrList && count($q4iCurrList) > 1}
                                            <li class="header-dropdown-wrap dropdown d-inline-block q4i-curr-dropdown">
                                                <button class="dropdown-toggle q4i-curr-btn" type="button" data-toggle="dropdown" data-display="static" aria-haspopup="true" aria-expanded="false" title="Switch Display Currency">
                                                    <span>{if $q4iCurrNow}{$q4iCurrNow.prefix}{$q4iCurrNow.code}{else}Currency{/if}</span>
                                                    <svg width="14" height="14" viewBox="0 0 16 16" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                        <path d="M4 7L8 11L12 7" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" />
                                                    </svg>
                                                </button>
                                                <div class="dropdown-menu dropdown-menu-right q4i-curr-menu">
                                                    {foreach $q4iCurrList as $currItem}
                                                        <a href="?currency={$currItem.id}" class="dropdown-item q4i-switch-currency{if $q4iCurrNow && $q4iCurrNow.id == $currItem.id} active{/if}" data-currency-id="{$currItem.id}">
                                                            <span>{$currItem.prefix} {$currItem.code}</span>
                                                            {if $q4iCurrNow && $q4iCurrNow.id == $currItem.id}<i class="fas fa-check text-primary small"></i>{/if}
                                                        </a>
                                                    {/foreach}
                                                </div>
                                            </li>
                                        {elseif $q4iCurrNow}
                                            <li class="d-inline-block">
                                                <button type="button" class="q4i-curr-badge" data-toggle="modal" data-target="#modalChooseLanguage" title="Language &amp; Currency Settings">
                                                    <span>{$q4iCurrNow.prefix}{$q4iCurrNow.code}</span>
                                                    <i class="fas fa-globe small"></i>
                                                </button>
                                            </li>
                                        {/if}
                                        <li class="header-dropdown-wrap dropdown d-none d-sm-inline-block q4i-help-dropdown">
                                            <button class="dropdown-toggle" type="button" data-toggle="dropdown" data-display="static" aria-haspopup="true" aria-expanded="false">{$q4iL.nav_help|default:'Help'}
                                                <svg width="16" height="16" viewBox="0 0 16 16" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                    <path d="M4 7L8 11L12 7" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" />
                                                </svg>
                                            </button>
                                            <div class="dropdown-menu dropdown-menu-right">
                                                <h3 class="title">{$q4iL.help_title|default:'Need Assistance?'}</h3>
                                                <p>{$q4iL.help_desc|default:'Our hosting engineers and billing team are available 24/7 to help.'}</p>
                                                <div class="header-dropdown-questions">
                                                    <span>{$q4iL.help_channels|default:'Support & Sales Channels'}</span>
                                                    <div class="header-dropdown-questions-inner">
                                                        <a href="{$WEB_ROOT}/submitticket.php" class="phone">{$q4iL.help_open_ticket|default:'Open a Support Ticket'}</a>
                                                        <a href="{routePath('knowledgebase-index')}" class="mail">{$q4iL.help_browse_kb|default:'Browse Knowledgebase'}</a>
                                                    </div>
                                                </div>
                                                <a href="{$WEB_ROOT}/submitticket.php" class="tg-btn tg-btn-two">
                                                    <i class="fas fa-life-ring"></i>
                                                    {$q4iL.help_submit_ticket|default:'Submit Ticket'}
                                                </a>
                                                <div class="header-dropdown-contact">
                                                    <span class="title">{$q4iL.help_presales|default:'Have a pre-sales question?'}</span>
                                                    <a href="{$WEB_ROOT}/contact.php">{lang key='contactus'}
                                                        <svg width="18" height="19" viewBox="0 0 18 19" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                            <path d="M12.75 5.75L5.25 13.25" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" />
                                                            <path d="M6 5.75H12.75V12.5" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" />
                                                        </svg>
                                                    </a>
                                                </div>
                                                <div class="header-dropdown-social">
                                                    <span class="title">{$q4iL.help_quick_links|default:'Quick Links'}</span>
                                                    <ul class="list-wrap">
                                                        <li><a href="{$WEB_ROOT}/serverstatus.php" title="{lang key='networkstatustitle'}"><i class="fas fa-server"></i></a></li>
                                                        <li><a href="{$WEB_ROOT}/networkissues.php" title="{lang key='networkstatustitle'}"><i class="fas fa-signal"></i></a></li>
                                                        <li><a href="{routePath('announcement-index')}" title="{lang key='announcementstitle'}"><i class="fas fa-bullhorn"></i></a></li>
                                                        <li><a href="{routePath('download-index')}" title="{lang key='invoicesdownload'}"><i class="fas fa-download"></i></a></li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </li>
                                        <li>
                                            <a href="{$WEB_ROOT}/cart.php?a=view" class="q4i-cart-btn" title="{lang key='carttitle'}">
                                                <i class="fas fa-shopping-cart"></i>
                                                <span id="cartItemCount" class="badge">{$cartitemcount}</span>
                                                <span class="sr-only">{lang key="carttitle"}</span>
                                            </a>
                                        </li>
                                        <li class="header-btn">
                                            <a href="{$WEB_ROOT}/clientarea.php" class="tg-btn tg-btn-five">
                                                <svg width="16" height="16" viewBox="0 0 16 16" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                    <path d="M6 5.33333V4C6 3.64638 6.14048 3.30724 6.39052 3.05719C6.64057 2.80714 6.97971 2.66667 7.33333 2.66667H12C12.3536 2.66667 12.6928 2.80714 12.9428 3.05719C13.1929 3.30724 13.3333 3.64638 13.3333 4V12C13.3333 12.3536 13.1929 12.6928 12.9428 12.9428C12.6928 13.1929 12.3536 13.3333 12 13.3333H7.33333C6.97971 13.3333 6.64057 13.1929 6.39052 12.9428C6.14048 12.6928 6 12.3536 6 12V10.6667" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" />
                                                    <path d="M2 8H10.6667L8.66667 6" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" />
                                                    <path d="M8.66797 10L10.668 8" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" />
                                                </svg>
                                                {if $loggedin}{$q4iL.nav_my_account|default:'My Account'}{else}{$q4iL.nav_client_area|default:'Client Area'}{/if}
                                            </a>
                                        </li>
                                    </ul>
                                </div>
                                <div class="mobile-nav-toggler"><i class="tg-flaticon-menu-1"></i></div>
                            </nav>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Mobile Menu -->
        <div class="tgmobile__menu">
            <nav class="tgmobile__menu-box">
                <div class="close-btn"><i class="tg-flaticon-close-1"></i></div>
                <div class="nav-logo">
                    <a href="{$WEB_ROOT}/index.php">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/logo/q4i-logo-color.png" alt="{$companyname}" style="max-height: 40px; width: auto;">
                    </a>
                </div>
                <div class="tgmobile__search">
                    <form method="post" action="{routePath('knowledgebase-search')}">
                        <input type="text" name="search" placeholder="{lang key='searchOurKnowledgebase'}...">
                        <button type="submit"><i class="fas fa-search"></i></button>
                    </form>
                </div>
                <div class="tgmobile__menu-outer"></div>
                {if $q4iCurrList && count($q4iCurrList) > 1}
                    <div class="px-4 pt-2 pb-1">
                        <div class="d-flex flex-wrap align-items-center" style="gap: 6px;">
                            <span class="small text-muted mr-1">{$q4iL.nav_currency|default:'Currency:'}</span>
                            {foreach $q4iCurrList as $currItem}
                                <a href="?currency={$currItem.id}" class="btn btn-xs q4i-switch-currency {if $q4iCurrNow && $q4iCurrNow.id == $currItem.id}btn-primary{else}btn-outline-secondary{/if}" data-currency-id="{$currItem.id}">
                                    {$currItem.prefix}{$currItem.code}
                                </a>
                            {/foreach}
                        </div>
                    </div>
                {/if}
                <div class="px-4 py-3">
                    <a href="{$WEB_ROOT}/clientarea.php" class="tg-btn tg-btn-two w-100 justify-content-center mb-2">
                        {if $loggedin}{$q4iL.nav_my_account|default:'My Account'}{else}{$q4iL.nav_client_area|default:'Client Area'}{/if}
                    </a>
                </div>
                <div class="social-links">
                    <ul class="list-wrap">
                        <li><a href="{$WEB_ROOT}/contact.php" title="{$q4iL.nav_contact|default:'Contact'}"><i class="fas fa-envelope"></i></a></li>
                        <li><a href="{$WEB_ROOT}/submitticket.php" title="{lang key='navsupport'}"><i class="fas fa-life-ring"></i></a></li>
                        <li><a href="{$WEB_ROOT}/serverstatus.php" title="{lang key='networkstatustitle'}"><i class="fas fa-server"></i></a></li>
                        <li><a href="{routePath('knowledgebase-index')}" title="{lang key='knowledgebasetitle'}"><i class="fas fa-book"></i></a></li>
                    </ul>
                </div>
            </nav>
        </div>
        <div class="tgmobile__menu-backdrop"></div>
        <!-- End Mobile Menu -->
    </header>
    <!-- header-area-end -->

    {if $q4iFullWidthPage}
        {include file="$template/includes/network-issues-notifications.tpl"}
        {include file="$template/includes/validateuser.tpl"}
        {include file="$template/includes/verifyemail.tpl"}
        <main class="main-area fix">
    {else}
        {include file="$template/includes/network-issues-notifications.tpl"}

        <section class="q4i-portal-hero" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/bg/hosting_top_bg03.jpg">
            <div class="container">
                <div class="d-flex flex-wrap align-items-center justify-content-between" style="gap: 16px;">
                    <div>
                        <div class="q4i-portal-breadcrumb">
                            {include file="$template/includes/breadcrumb.tpl"}
                        </div>
                        <h1 class="q4i-portal-title">{if $kbarticle.title}{$kbarticle.title}{else}{$pagetitle}{/if}</h1>
                        {if $tagline}<p class="q4i-portal-subtitle">{$tagline}</p>{/if}
                    </div>
                    <div class="d-flex flex-wrap align-items-center" style="gap: 10px;">
                        {if $loggedin}
                            <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-btn-two btn-sm">
                                <i class="fas fa-plus mr-1"></i> {$q4iL.nav_order_service|default:'Order Service'}
                            </a>
                            <a href="{$WEB_ROOT}/submitticket.php" class="tg-btn tg-border-btn-four q4i-hero-ghost btn-sm">
                                <i class="fas fa-headset mr-1"></i> {$q4iL.nav_open_ticket|default:'Open Ticket'}
                            </a>
                        {elseif $inShoppingCart}
                            <a href="{$WEB_ROOT}/cart.php?a=view" class="tg-btn tg-btn-two btn-sm">
                                <i class="fas fa-shopping-cart mr-1"></i> {lang key='viewcart'} ({$cartitemcount})
                            </a>
                        {/if}
                    </div>
                </div>
            </div>
        </section>

        {if $primaryNavbar}
            <nav class="q4i-portal-subnav-bar" aria-label="Portal Navigation">
                <div class="container">
                    <ul class="nav q4i-whmcs-subnav align-items-center">
                        {include file="$template/includes/navbar.tpl" navbar=$primaryNavbar}
                    </ul>
                </div>
            </nav>
        {/if}

        {include file="$template/includes/validateuser.tpl"}
        {include file="$template/includes/verifyemail.tpl"}

        <section id="main-body" class="q4i-whmcs-body">
            <div class="{if !$skipMainBodyContainer}container{/if}">
                <div class="{if !$skipMainBodyContainer}row{/if}">
                    {if !$inShoppingCart && ($primarySidebar->hasChildren() || $secondarySidebar->hasChildren())}
                        <div class="col-lg-4 col-xl-3">
                            <div class="sidebar">
                                {include file="$template/includes/sidebar.tpl" sidebar=$primarySidebar}
                            </div>
                            {if $secondarySidebar->hasChildren()}
                                <div class="d-none d-lg-block sidebar">
                                    {include file="$template/includes/sidebar.tpl" sidebar=$secondarySidebar}
                                </div>
                            {/if}
                        </div>
                    {/if}
                    <div class="{if !$inShoppingCart && ($primarySidebar->hasChildren() || $secondarySidebar->hasChildren())}col-lg-8 col-xl-9{elseif !$skipMainBodyContainer}col-12{/if} primary-content">
    {/if}
{else}
    <!-- Standalone Auth Mode -->
    <main class="main-area fix">
{/if}
