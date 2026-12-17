{if !$loggedin && ($templatefile == 'login' || $templatefile == 'clientregister' || $templatefile == 'password-reset-container' || $filename == 'login' || $filename == 'register' || $filename == 'pwreset')}
    {assign var="q4iAuthLayout" value=true}
{/if}
{if !$q4iAuthLayout}
    {if $q4iFullWidthPage}
        </main>
        <!-- main-area-end -->
    {else}
                    </div><!-- /.primary-content -->
                    {if !$inShoppingCart && $secondarySidebar->hasChildren()}
                        <div class="col-12 d-lg-none sidebar sidebar-secondary mt-4">
                            {include file="$template/includes/sidebar.tpl" sidebar=$secondarySidebar}
                        </div>
                    {/if}
                </div><!-- /.row -->
            </div><!-- /.container -->
        </section><!-- /#main-body -->
    {/if}

    <!-- footer-area -->
    <footer class="footer__area-three">
        <div class="shape">
            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/footer_shape.png" alt="shape">
        </div>
        <div class="container">
            <div class="footer__hosting-wrap">
                <div class="icon">
                    <svg width="48" height="48" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M32 4C32.366 4 32.71 4.1 33.004 4.27L33.07 4.31C33.63 4.664 34 5.29 34 6V8H36C37.5304 7.99991 39.003 8.58465 40.1165 9.63457C41.23 10.6845 41.9002 12.1202 41.99 13.648L42 14V38C42.0001 39.5304 41.4153 41.003 40.3654 42.1165C39.3155 43.23 37.8798 43.9002 36.352 43.99L36 44H12C10.4696 44.0001 8.99697 43.4153 7.88348 42.3654C6.76999 41.3155 6.09978 39.8798 6.01 38.352L6 38V14C5.99991 12.4696 6.58465 10.997 7.63457 9.88348C8.68448 8.76999 10.1202 8.09978 11.648 8.01L12 8H14V6C14 5.64345 14.0953 5.29339 14.276 4.98605C14.4568 4.67871 14.7164 4.42528 15.028 4.252L15.214 4.16L15.346 4.11L15.546 4.052L15.76 4.014L16 4C16.1107 4 16.218 4.00867 16.322 4.026L16.566 4.084L16.646 4.108L16.766 4.154C17.422 4.424 17.902 5.034 17.986 5.766L18 6V8H30V6C30 5.46957 30.2107 4.96086 30.5858 4.58579C30.9609 4.21071 31.4696 4 32 4ZM38 18H10V37.25C10 38.66 10.772 39.822 11.766 39.982L12 40H36C37.026 40 37.872 38.94 37.986 37.57L38 37.25V18Z" fill="currentColor" />
                        <path d="M18.0299 25.9998C18.0299 26.5303 17.8192 27.039 17.4441 27.414C17.0691 27.7891 16.5604 27.9998 16.0299 27.9998C15.7598 28.0126 15.4899 27.9704 15.2365 27.876C14.9831 27.7816 14.7514 27.6368 14.5555 27.4504C14.3596 27.2639 14.2035 27.0398 14.0966 26.7914C13.9897 26.543 13.9343 26.2755 13.9336 26.0051C13.9329 25.7346 13.987 25.4669 14.0927 25.2179C14.1983 24.969 14.3533 24.744 14.5483 24.5566C14.7433 24.3693 14.9742 24.2233 15.2271 24.1276C15.48 24.0319 15.7497 23.9884 16.0199 23.9998C17.1339 23.9998 18.0299 24.8958 18.0299 25.9998Z" fill="currentColor" />
                        <path d="M26.0299 25.9998C26.0299 26.5303 25.8192 27.039 25.4441 27.414C25.0691 27.7891 24.5604 27.9998 24.0299 27.9998C23.7598 28.0126 23.4899 27.9704 23.2365 27.876C22.9831 27.7816 22.7514 27.6368 22.5555 27.4504C22.3596 27.2639 22.2035 27.0398 22.0966 26.7914C21.9897 26.543 21.9343 26.2755 21.9336 26.0051C21.9329 25.7346 21.987 25.4669 22.0927 25.2179C22.1983 24.969 22.3533 24.744 22.5483 24.5566C22.7433 24.3693 22.9742 24.2233 23.2271 24.1276C23.48 24.0319 23.7497 23.9884 24.0199 23.9998C25.1339 23.9998 26.0299 24.8958 26.0299 25.9998Z" fill="currentColor" />
                        <path d="M34.0416 25.9998C34.0416 26.5303 33.8309 27.039 33.4558 27.414C33.0808 27.7891 32.5721 27.9998 32.0416 27.9998C31.7715 28.0126 31.5016 27.9704 31.2482 27.876C30.9948 27.7816 30.7632 27.6368 30.5672 27.4504C30.3713 27.2639 30.2152 27.0398 30.1083 26.7914C30.0015 26.543 29.946 26.2755 29.9453 26.0051C29.9446 25.7346 29.9988 25.4669 30.1044 25.2179C30.2101 24.969 30.365 24.744 30.56 24.5566C30.755 24.3693 30.9859 24.2233 31.2388 24.1276C31.4918 24.0319 31.7614 23.9884 32.0316 23.9998C33.1456 23.9998 34.0416 24.8958 34.0416 25.9998Z" fill="currentColor" />
                        <path d="M24.0416 29.9998C24.5721 29.9998 25.0808 30.2105 25.4559 30.5856C25.8309 30.9607 26.0416 31.4694 26.0416 31.9998C26.0416 32.5303 25.8309 33.039 25.4559 33.414C25.0808 33.7891 24.5721 33.9998 24.0416 33.9998C23.7715 34.0126 23.5016 33.9704 23.2482 33.876C22.9948 33.7816 22.7632 33.6368 22.5672 33.4504C22.3713 33.2639 22.2152 33.0398 22.1083 32.7914C22.0015 32.543 21.946 32.2755 21.9453 32.0051C21.9446 31.7346 21.9988 31.4669 22.1044 31.2179C22.2101 30.969 22.365 30.744 22.56 30.5566C22.755 30.3693 22.9859 30.2233 23.2388 30.1276C23.4918 30.0319 23.7615 29.9884 24.0316 29.9998H24.0416Z" fill="currentColor" />
                        <path d="M18.0299 31.9998C18.0299 32.5303 17.8192 33.039 17.4441 33.414C17.0691 33.7891 16.5604 33.9998 16.0299 33.9998C15.7598 34.0126 15.4899 33.9704 15.2365 33.876C14.9831 33.7816 14.7514 33.6368 14.5555 33.4504C14.3596 33.2639 14.2035 33.0398 14.0966 32.7914C13.9897 32.543 13.9343 32.2755 13.9336 32.0051C13.9329 31.7346 13.987 31.4669 14.0927 31.2179C14.1983 30.969 14.3533 30.744 14.5483 30.5566C14.7433 30.3693 14.9742 30.2233 15.2271 30.1276C15.48 30.0319 15.7497 29.9884 16.0199 29.9998C17.1339 29.9998 18.0299 30.8958 18.0299 31.9998Z" fill="currentColor" />
                    </svg>
                </div>
                <div class="content">
                    <h2 class="title">{$q4iL.footer_cta_title|default:'Need a Hosting Plan for Your Business?'}</h2>
                    <p>{$q4iL.footer_cta_desc_1|default:'Switch to'} {$companyname} {$q4iL.footer_cta_desc_2|default:'today! Migrate your website effortlessly with our 24/7 engineering support.'}</p>
                    <a href="{$WEB_ROOT}/pricing.php" class="tg-btn tg-btn-five">{$q4iL.footer_explore_plans|default:'Explore Plans'}
                        <svg width="21" height="20" viewBox="0 0 21 20" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M4.66797 10H16.3346" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                            <path d="M13 13.3333L16.3333 10" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                            <path d="M13 6.66699L16.3333 10.0003" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                        </svg>
                    </a>
                </div>
            </div>

            <div class="footer__top footer__top-three">
                <div class="footer__top-inner-three">
                    <div class="row">
                        <div class="col-lg-4 col-md-6">
                            <div class="footer__widget">
                                <div class="footer__logo mb-15">
                                    <a href="{$WEB_ROOT}/index.php">
                                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/logo/q4i-logo-white.png" alt="{$companyname}" style="max-height: 44px; width: auto;">
                                    </a>
                                </div>
                                <div class="footer__content footer__content-three">
                                    <p>{$q4iL.footer_tagline|default:'We provide reliable, secure, and high-performance hosting solutions tailored to your needs, ensuring fast, scalable, and dependable online operations.'}</p>
                                </div>
                                <div class="footer__social footer__social-three">
                                    <span class="title">{$q4iL.footer_quick_access|default:'Quick Access'}</span>
                                    <ul class="list-wrap">
                                        {include file="$template/includes/social-accounts.tpl"}
                                        <li><a href="{$WEB_ROOT}/clientarea.php" title="{$q4iL.nav_client_area|default:'Client Area'}"><i class="fas fa-user-shield"></i></a></li>
                                        <li><a href="{$WEB_ROOT}/submitticket.php" title="{lang key='navsupport'}"><i class="fas fa-headset"></i></a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <div class="footer__widget footer__widget-three">
                                <h4 class="footer__widget-title">{$q4iL.nav_hosting|default:'Hosting'}</h4>
                                <div class="footer__link">
                                    <ul class="list-wrap">
                                        <li><a href="{$WEB_ROOT}/web-hosting.php">{$q4iL.svc_web_hosting|default:'Web Hosting'}</a></li>
                                        <li><a href="{$WEB_ROOT}/wordpress-hosting.php">{$q4iL.svc_wp_hosting|default:'WordPress Hosting'}</a></li>
                                        <li><a href="{$WEB_ROOT}/cloud-hosting.php">{$q4iL.svc_cloud_hosting|default:'Cloud Hosting'}</a></li>
                                        <li><a href="{$WEB_ROOT}/shared-hosting.php">{$q4iL.svc_shared_hosting|default:'Shared Hosting'}</a></li>
                                        <li><a href="{$WEB_ROOT}/vps-hosting.php">{$q4iL.svc_vps_hosting|default:'VPS Hosting'}</a></li>
                                        <li><a href="{$WEB_ROOT}/nvme-hosting.php">{$q4iL.svc_nvme_hosting|default:'NVMe Hosting'}</a></li>
                                        <li><a href="{$WEB_ROOT}/pricing.php">{$q4iL.footer_all_pricing|default:'All Pricing'}</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <div class="footer__widget footer__widget-three">
                                <h4 class="footer__widget-title">{$q4iL.footer_domains_client|default:'Domains &amp; Client Area'}</h4>
                                <div class="footer__link">
                                    <ul class="list-wrap">
                                        <li><a href="{$WEB_ROOT}/domains.php">{$q4iL.footer_search_domain|default:'Search Domain'}</a></li>
                                        <li><a href="{$WEB_ROOT}/domain-transfer.php">{$q4iL.dom_transfer_title|default:'Domain Transfer'}</a></li>
                                        <li><a href="{$WEB_ROOT}/website-migration.php">{$q4iL.footer_website_migration|default:'Website Migration'}</a></li>
                                        <li><a href="{routePath('domain-pricing')}">{$q4iL.footer_domain_pricing|default:'Domain Pricing'}</a></li>
                                        <li><a href="{$WEB_ROOT}/clientarea.php">{$q4iL.nav_client_area|default:'Client Area'}</a></li>
                                        <li><a href="{$WEB_ROOT}/cart.php">{$q4iL.footer_order_services|default:'Order Services'}</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-2 col-md-6">
                            <div class="footer__widget footer__widget-three">
                                <h4 class="footer__widget-title">{$q4iL.footer_company_pages|default:'Company &amp; Pages'}</h4>
                                <div class="footer__link">
                                    <ul class="list-wrap">
                                        <li><a href="{$WEB_ROOT}/about.php">{$q4iL.page_about|default:'About Us'}</a></li>
                                        <li><a href="{$WEB_ROOT}/reviews.php">{$q4iL.page_reviews|default:'Client Reviews'}</a></li>
                                        <li><a href="{$WEB_ROOT}/blog.php">{$q4iL.page_blog|default:'Hosting Blog'}</a></li>
                                        <li><a href="{routePath('announcement-index')}">{lang key='announcementstitle'}</a></li>
                                        <li><a href="{routePath('knowledgebase-index')}">{lang key='knowledgebasetitle'}</a></li>
                                        <li><a href="{$WEB_ROOT}/serverstatus.php">{lang key='networkstatustitle'}</a></li>
                                        <li><a href="{$WEB_ROOT}/contact.php">{lang key='contactus'}</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="footer__cart-wrap footer__cart-wrap-three">
                    <div class="row align-items-center gutter-y-20">
                        <div class="col-lg-7">
                            <div class="footer__cart-content">
                                <span class="title">{$q4iL.footer_we_accept|default:'We Accept'}</span>
                                <div class="q4i-payment-badges">
                                    <span class="q4i-pay-pill" title="Visa">
                                        <svg width="40" height="16" viewBox="0 0 60 20" xmlns="http://www.w3.org/2000/svg"><text x="30" y="15" text-anchor="middle" font-family="Inter,Arial,sans-serif" font-weight="800" font-size="14" font-style="italic" fill="#1A1F71">VISA</text></svg>
                                    </span>
                                    <span class="q4i-pay-pill" title="Mastercard">
                                        <svg width="42" height="20" viewBox="0 0 42 20" xmlns="http://www.w3.org/2000/svg"><circle cx="15" cy="10" r="7" fill="#EB001B"/><circle cx="27" cy="10" r="7" fill="#F79E1B" fill-opacity="0.9"/></svg>
                                    </span>
                                    <span class="q4i-pay-pill" title="Verve">
                                        <svg width="48" height="16" viewBox="0 0 56 18" xmlns="http://www.w3.org/2000/svg"><text x="28" y="13" text-anchor="middle" font-family="Inter,Arial,sans-serif" font-weight="800" font-size="11" fill="#00425F">Verve</text></svg>
                                    </span>
                                    <span class="q4i-pay-pill" title="American Express">
                                        <svg width="46" height="16" viewBox="0 0 54 18" xmlns="http://www.w3.org/2000/svg"><text x="27" y="13" text-anchor="middle" font-family="Inter,Arial,sans-serif" font-weight="800" font-size="11" fill="#006FCF">AMEX</text></svg>
                                    </span>
                                    <span class="q4i-pay-pill" title="Stripe (Global Card Payments)">
                                        <svg width="46" height="18" viewBox="0 0 60 22" xmlns="http://www.w3.org/2000/svg"><text x="30" y="16" text-anchor="middle" font-family="Inter,Arial,sans-serif" font-weight="800" font-size="14" letter-spacing="-0.5" fill="#635BFF">stripe</text></svg>
                                    </span>
                                    <span class="q4i-pay-pill" title="RexPay (Cards, Bank Transfer, USSD)">
                                        <img src="{$WEB_ROOT}/templates/{$template}/img/rexpay.png" alt="RexPay" style="height:20px;width:auto;display:block;object-fit:contain;">
                                    </span>
                                    <span class="q4i-pay-pill q4i-pay-pill-dark" title="Bank Transfer & Online Pay">
                                        <i class="fas fa-university"></i> {$q4iL.footer_bank_transfer|default:'Bank / Transfer'}
                                    </span>
                                    <span class="q4i-pay-pill q4i-pay-pill-ssl" title="256-bit SSL Encrypted Checkout">
                                        <i class="fas fa-lock"></i> {$q4iL.footer_ssl_secured|default:'SSL Secured'}
                                    </span>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-5">
                            <div class="footer__cart-content-right">
                                <a href="{$WEB_ROOT}/submitticket.php">
                                    <i class="fas fa-comments mr-1"></i>
                                    {$q4iL.footer_open_ticket|default:'Open Support Ticket'}
                                </a>
                                {assign var="q4iCurrFooterList" value=$q4iCurrencies|default:$currencies}
                                {assign var="q4iCurrFooterNow" value=$q4iActiveCurrency|default:$activeCurrency}
                                {if ($languagechangeenabled && count($locales) > 1) || $q4iCurrFooterList}
                                    <button type="button" class="btn btn-sm btn-outline-light" data-toggle="modal" data-target="#modalChooseLanguage" title="{lang key='chooselanguage'}">
                                        <span class="iti-flag {if $activeLocale.countryCode === '001'}us{else}{$activeLocale.countryCode|lower}{/if}"></span>
                                        {$activeLocale.localisedName}
                                        {if $q4iCurrFooterNow} / {$q4iCurrFooterNow.prefix}{$q4iCurrFooterNow.code}{/if}
                                        <i class="fas fa-chevron-down ml-1 small"></i>
                                    </button>
                                {/if}
                                <button type="button" id="q4iSeasonToggle" class="btn btn-sm q4i-season-pill" title="Weather effects"
                                    data-label-harmattan="{$q4iL.weather_harmattan|default:'Harmattan Breeze'|escape}"
                                    data-label-dry_sunny="{$q4iL.weather_dry_sunny|default:'Sunny Dry Glow'|escape}"
                                    data-label-rainy="{$q4iL.weather_rainy|default:'Rainy Season'|escape}"
                                    data-label-transition="{$q4iL.weather_transition|default:'Clear Breeze'|escape}"
                                    data-on="{$q4iL.weather_on|default:'On'|escape}"
                                    data-off="{$q4iL.weather_off|default:'Off'|escape}">
                                    <i class="fas fa-cloud-sun"></i> <span>{$q4iL.footer_weather|default:'Weather'}</span>
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="footer__bottom footer__bottom-three">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-lg-6 order-0 order-lg-2">
                        <div class="footer__bottom-menu">
                            <ul class="list-wrap">
                                <li><a href="{$WEB_ROOT}/terms-conditions.php">{$q4iL.page_terms|default:'Terms &amp; Conditions'}</a></li>
                                <li><a href="{$WEB_ROOT}/privacy-policy.php">{$q4iL.page_privacy|default:'Privacy Policy'}</a></li>
                                <li><a href="{$WEB_ROOT}/serverstatus.php">{lang key='networkstatustitle'}</a></li>
                                <li><a href="{$WEB_ROOT}/contact.php">{lang key='contactus'}</a></li>
                            </ul>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="copy-right-text">
                            <p>{lang key="copyrightFooterNotice" year=$date_year company=$companyname}</p>
                            {if $captcha && $captcha->recaptcha->isEnabled()}
                                <p class="q4i-recaptcha-notice">
                                    {$q4iL.footer_recaptcha_pre|default:'Protected by reCAPTCHA &middot; Google'} <a href="https://policies.google.com/privacy" target="_blank" rel="noopener noreferrer">{$q4iL.page_privacy|default:'Privacy Policy'}</a> {$q4iL.footer_recaptcha_and|default:'&amp;'} <a href="https://policies.google.com/terms" target="_blank" rel="noopener noreferrer">{$q4iL.footer_recaptcha_terms|default:'Terms'}</a> {$q4iL.footer_recaptcha_post|default:'apply.'}
                                </p>
                            {/if}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </footer>
    <!-- footer-area-end -->
{else}
    </main>
    <!-- Standalone Auth Main End -->
{/if}

    <!-- WHMCS Required System Overlays & Modals -->
    <div id="fullpage-overlay" class="w-hidden">
        <div class="outer-wrapper">
            <div class="inner-wrapper">
                <div class="q4i-favicon-loader q4i-favicon-loader-sm mx-auto" aria-label="Loading">
                    <span class="q4i-favicon-ring"></span>
                    <img src="{$WEB_ROOT}/templates/{$template}/assets/img/favicon.png" alt="{$companyname}" width="30" height="30">
                </div>
                <br>
                <span class="msg"></span>
            </div>
        </div>
    </div>

    <div class="modal system-modal fade" id="modalAjax" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"></h5>
                    <button type="button" class="close" data-dismiss="modal">
                        <span aria-hidden="true">&times;</span>
                        <span class="sr-only">{lang key='close'}</span>
                    </button>
                </div>
                <div class="modal-body">
                    {lang key='loading'}
                </div>
                <div class="modal-footer">
                    <div class="float-left loader">
                        <i class="fas fa-circle-notch fa-spin"></i>
                        {lang key='loading'}
                    </div>
                    <button type="button" class="btn btn-default" data-dismiss="modal">
                        {lang key='close'}
                    </button>
                    <button type="button" class="btn btn-primary modal-submit">
                        {lang key='submit'}
                    </button>
                </div>
            </div>
        </div>
    </div>

    <form method="get" action="{$currentpagelinkback}">
        <div class="modal modal-localisation" id="modalChooseLanguage" tabindex="-1" role="dialog">
            <div class="modal-dialog modal-lg" role="document">
                <div class="modal-content">
                    <div class="modal-body">
                        <button type="button" class="close text-light" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>

                        {if $languagechangeenabled && count($locales) > 1}
                            <h5 class="h5 pt-5 pb-3">{lang key='chooselanguage'}</h5>
                            <div class="row item-selector">
                                <input type="hidden" name="language" data-current="{$language}" value="{$language}" />
                                {foreach $locales as $locale}
                                    <div class="col-4">
                                        <a href="#" class="item{if $language == $locale.language} active{/if}" data-value="{$locale.language}">
                                            {$locale.localisedName}
                                        </a>
                                    </div>
                                {/foreach}
                            </div>
                        {/if}
                        {assign var="q4iModalCurrList" value=$q4iCurrencies|default:$currencies}
                        {assign var="q4iModalCurrNow" value=$q4iActiveCurrency|default:$activeCurrency}
                        {if $q4iModalCurrList}
                            <p class="h5 pt-4 pb-3">{lang key='choosecurrency'}</p>
                            <div class="row item-selector">
                                <input type="hidden" name="currency" data-current="{$q4iModalCurrNow.id}" value="">
                                {foreach $q4iModalCurrList as $selectCurrency}
                                    <div class="col-4">
                                        <a href="#" class="item{if $q4iModalCurrNow.id == $selectCurrency.id} active{/if}" data-value="{$selectCurrency.id}">
                                            {$selectCurrency.prefix} {$selectCurrency.code}
                                        </a>
                                    </div>
                                {/foreach}
                            </div>
                            {if $loggedin && $activeCurrency}
                                <p class="q4i-curr-locked-note">
                                    {$q4iL.modal_currency_note_1|default:'Switching updates storefront &amp; plan pricing across the site. Your signed-in billing account settles invoices in'} <strong>{$activeCurrency.prefix}{$activeCurrency.code}</strong> {$q4iL.modal_currency_note_2|default:'(RexPay automatically converts USD invoices to NGN at checkout).'}
                                </p>
                            {/if}
                        {/if}
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-primary">{lang key='apply'}</button>
                    </div>
                </div>
            </div>
        </div>
    </form>

    {if !$loggedin && $adminLoggedIn}
        <a href="{$WEB_ROOT}/logout.php?returntoadmin=1" class="btn btn-return-to-admin" data-toggle="tooltip" data-placement="bottom" title="{if $adminMasqueradingAsClient}{lang key='adminmasqueradingasclient'} {lang key='logoutandreturntoadminarea'}{else}{lang key='adminloggedin'} {lang key='returntoadminarea'}{/if}">
            <i class="fas fa-redo-alt"></i>
            <span class="d-none d-md-inline-block">{lang key="admin.returnToAdmin"}</span>
        </a>
    {/if}

    {include file="$template/includes/generate-password.tpl"}

    <!-- Q4I Theme JS Plugins (uses WHMCS jQuery & BS4 from scripts.min.js) -->
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/imagesloaded.pkgd.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/jquery.magnific-popup.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/jquery.odometer.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/jquery.appear.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/swiper-bundle.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/slick.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/nice-select.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/jquery.counterup.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/jquery.parallaxScroll.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/jarallax.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/jquery.marquee.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/wow.min.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/aos.js"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/main.js?v={$versionHash}&q=7"></script>
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/q4i-seasons.js?v=q4i7"></script>
{if !$q4iAuthLayout}
    {include file="$template/includes/q4i-ai-hub.tpl"}
    <script src="{$WEB_ROOT}/templates/{$template}/assets/js/q4i-ai.js?v=q4i8"></script>
{/if}
    <script>
        {literal}
        (function() {
            document.addEventListener('click', function(e) {
                var link = e.target.closest('.q4i-switch-currency');
                if (!link) return;
                var cid = link.getAttribute('data-currency-id');
                if (!cid) return;
                e.preventDefault();
                try {
                    var u = new URL(window.location.href);
                    u.searchParams.set('currency', cid);
                    window.location.href = u.toString();
                } catch (err) {
                    window.location.href = link.getAttribute('href');
                }
            });
            var modal = document.getElementById('modalChooseLanguage');
            if (modal) {
                modal.addEventListener('click', function(e) {
                    var item = e.target.closest('.item-selector .item');
                    if (!item) return;
                    var box = item.closest('.item-selector');
                    var input = box ? box.querySelector('input[name="currency"], input[name="language"]') : null;
                    if (input && item.getAttribute('data-value')) {
                        box.querySelectorAll('.item').forEach(function(el) { el.classList.remove('active'); });
                        item.classList.add('active');
                        input.value = item.getAttribute('data-value');
                    }
                });
                var form = modal.closest('form');
                if (form) {
                    form.addEventListener('submit', function(e) {
                        var currInput = form.querySelector('input[name="currency"]');
                        if (currInput && currInput.value) {
                            try {
                                e.preventDefault();
                                var u = new URL(window.location.href);
                                u.searchParams.set('currency', currInput.value);
                                var langInput = form.querySelector('input[name="language"]');
                                if (langInput && langInput.value) {
                                    u.searchParams.set('language', langInput.value);
                                }
                                window.location.href = u.toString();
                            } catch (err) {}
                        }
                    });
                }
            }
        })();
        {/literal}
    </script>

    {$footeroutput}
</body>
</html>
