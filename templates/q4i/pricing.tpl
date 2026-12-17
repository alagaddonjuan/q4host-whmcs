<!-- main-area -->
<main class="main-area fix">

    <!-- breadcrumb-area -->
    <section class="breadcrumb__area breadcrumb__area-three">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="breadcrumb__content">
                        <nav class="breadcrumb">
                            <span property="itemListElement" typeof="ListItem">
                                <a href="{$WEB_ROOT}/index.php">{lang key='globalsystemname'}</a>
                            </span>
                            <span class="breadcrumb-separator">//</span>
                            <span property="itemListElement" typeof="ListItem">Plans &amp; Pricing</span>
                        </nav>
                        <h1 class="title">Transparent Hosting Pricing for Every Workload</h1>
                        <div class="breadcrumb__menu">
                            <ul class="list-wrap">
                                <li><a href="#web">Web Hosting</a></li>
                                <li><a href="#wordpress">WordPress</a></li>
                                <li><a href="#shared">Shared Hosting <span>30% OFF</span></a></li>
                                <li><a href="#cloud">Cloud Servers</a></li>
                                <li><a href="#vps">VPS Hosting</a></li>
                                <li><a href="{$WEB_ROOT}/nvme-hosting.php">NVMe Speed</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="shape">
            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/breadcrumb_shape.png" alt="">
        </div>
    </section>
    <!-- breadcrumb-area-end -->

    <!-- live-whmcs-groups (shown automatically when WHMCS product groups exist) -->
    {if $productGroups}
    <section class="pricing__area section-pt-90">
        <div class="container">
            <div class="section__title text-center mb-40">
                <h2 class="title">Order Direct From Our Service Catalog</h2>
                <p>Select any {$companyname} category below to configure billing cycle, domain, and instant checkout.</p>
                <div class="mt-3">
                    <button type="button" class="tg-btn tg-border-btn-three btn-sm" data-q4i-ai-launch="advisor">
                        <i class="fas fa-sparkles mr-1"></i> Not sure which plan fits? Ask AI Plan Advisor
                    </button>
                </div>
            </div>
            <div class="row gutter-y-24 justify-content-center">
                {foreach $productGroups as $group}
                    <div class="col-lg-4 col-md-6">
                        <div class="q4i-catalog-card h-100">
                            <div class="q4i-catalog-badge">Service Category</div>
                            <h3 class="h5 mb-2" style="color: var(--q4i-secondary); font-weight: 700;">{$group.name}</h3>
                            {if $group.tagline}
                                <p class="text-muted small mb-3">{$group.tagline}</p>
                            {/if}
                            <a href="{$group.routePath}" class="tg-btn tg-btn-two btn-sm">Configure &amp; Order</a>
                        </div>
                    </div>
                {/foreach}
            </div>
        </div>
    </section>
    {/if}

    <!-- web-hosting-pricing -->
    {if !empty($q4iLiveGroups)}
    <section id="web" class="pricing__area section-pt-90 section-pb-90">
        <div class="container">
            <div class="pricing-tab pricing-tab-two pricing-tab-four mb-5">
                <span class="tab-btn monthly_tab_title">Monthly</span>
                <span class="pricing-tab-switcher"></span>
                <span class="tab-btn annual_tab_title">Yearly <strong>(Save on Annual)</strong></span>
            </div>
            {foreach $q4iLiveGroups as $group}
                <div class="q4i-pricing-group-block mb-5 pb-3">
                    <div class="q4i-group-head row align-items-center justify-content-between mb-30">
                        <div class="col-lg-8">
                            <div class="section__title">
                                <h2 class="title mb-1" style="color: var(--q4i-secondary);"><span style="color: var(--q4i-primary);">{$group.name|escape}</span> Plans</h2>
                                <p class="mb-0">{if $group.tagline}{$group.tagline|escape}{elseif $group.headline}{$group.headline|escape}{else}Live order plans starting from {$group.starting_price|escape}{$group.starting_cycle|escape}.{/if}</p>
                            </div>
                        </div>
                        <div class="col-lg-4 text-lg-right mt-3 mt-lg-0">
                            <a href="{$WEB_ROOT}/{$group.url}" class="tg-btn tg-btn-two">Browse {$group.name|escape} <i class="fas fa-arrow-right ml-2"></i></a>
                        </div>
                    </div>
                    <div class="pricing__item-wrap-two">
                        {include file="$template/includes/q4i-live-plans.tpl" q4iPlansList=$group.products q4iCardVariant="four"}
                    </div>
                </div>
            {/foreach}
        </div>
    </section>
    {else}
    <section id="web" class="pricing__area section-pt-120">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title section__title-two text-center mb-40">
                        <h2 class="title"><span>Web &amp; Shared Hosting</span> Plans</h2>
                        <p>Every plan includes pure NVMe storage, automated SSL certificates, daily backups, and complimentary migration.</p>
                    </div>
                </div>
            </div>
            <div class="pricing-tab pricing-tab-two pricing-tab-four">
                <span class="tab-btn monthly_tab_title">12 Months</span>
                <span class="pricing-tab-switcher"></span>
                <span class="tab-btn annual_tab_title">36 Months <strong>(save 30%)</strong></span>
            </div>
            <div class="pricing__item-wrap-two">
                <div class="row gutter-y-30 justify-content-center">
                    <div class="col-xl-3 col-lg-6 col-sm-6">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">Starter <span class="price-off">30% OFF</span></h4>
                                    <p>Single website launch with email &amp; SSL</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$2.99 <span>/mo</span></h2>
                                    <h2 class="price annual_price">$2.09 <span>/mo</span></h2>
                                    <p>Instant account setup</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Get Started <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>1</strong> Website</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>20 GB</strong> NVMe Storage</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Free SSL &amp; Daily Backups</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-lg-6 col-sm-6" id="shared">
                        <div class="pricing__box-four pricing__box-five active">
                            <span class="popular">Popular</span>
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">Business Web <span class="price-off">Best Value</span></h4>
                                    <p>Growing brands, multi-site &amp; online stores</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$6.99 <span>/mo</span></h2>
                                    <h2 class="price annual_price">$4.89 <span>/mo</span></h2>
                                    <p>Free migration included</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Choose Business <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Up to <strong>25</strong> Websites</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>80 GB</strong> Gen4 NVMe Storage</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>LiteSpeed Cache + Unlimited Email</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-lg-6 col-sm-6" id="wordpress">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">Managed WP</h4>
                                    <p>Tuned WordPress &amp; WooCommerce stack</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$10.99 <span>/mo</span></h2>
                                    <h2 class="price annual_price">$7.69 <span>/mo</span></h2>
                                    <p>Staging + Redis object cache</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/wordpress-hosting.php" class="tg-btn">Explore WP <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Up to <strong>15</strong> WP Installs</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>100 GB</strong> NVMe Storage</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Automated Staging &amp; WAF</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-lg-6 col-sm-6" id="cloud">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">Cloud Pro</h4>
                                    <p>Dedicated vCPU &amp; isolated ECC RAM nodes</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$24.00 <span>/mo</span></h2>
                                    <h2 class="price annual_price">$16.80 <span>/mo</span></h2>
                                    <p>Dedicated IPv4 + SLA uptime</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cloud-hosting.php" class="tg-btn">Explore Cloud <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>4 vCPU</strong> Cores / <strong>8 GB</strong> RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>160 GB</strong> NVMe Cluster</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Priority Engineering Support</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- vps-and-dedicated -->
    <section id="vps" class="pricing__area section-pt-90 section-pb-90">
        <div class="container">
            <div class="row align-items-center justify-content-between mb-40">
                <div class="col-lg-8">
                    <div class="section__title">
                        <h2 class="title">Dedicated Compute: VPS &amp; Bare Metal</h2>
                        <p>Full root SSH control for developers, Docker clusters, and high-concurrency enterprise apps.</p>
                    </div>
                </div>
                <div class="col-lg-4 text-lg-end mt-3 mt-lg-0">
                    <a href="{$WEB_ROOT}/vps-hosting.php" class="tg-btn tg-btn-two">All VPS Configs</a>
                </div>
            </div>
            <div class="row gutter-y-24">
                <div class="col-lg-4 col-md-6">
                    <div class="pricing__box pricing__box-two">
                        <div class="pricing__plan">
                            <h4 class="title">VPS-4G NVMe</h4>
                            <p>Balanced KVM compute for SaaS APIs &amp; panels</p>
                        </div>
                        <div class="pricing__price">
                            <h2 class="price monthly_price">$24.00 <span>/month</span></h2>
                        </div>
                        <div class="pricing__btn">
                            <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Order VPS-4G <i class="fas fa-arrow-right ml-2"></i></a>
                        </div>
                        <div class="pricing__list">
                            <ul class="list-wrap">
                                <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>4</strong> vCPU / <strong>4 GB</strong> RAM</span></div></li>
                                <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>100 GB</strong> NVMe Disk &amp; Snapshots</span></div></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="pricing__box pricing__box-two active">
                        <span class="popular">Most Popular</span>
                        <div class="pricing__plan">
                            <h4 class="title">VPS-8G NVMe</h4>
                            <p>Multi-tenant hosting, Magento &amp; data pipelines</p>
                        </div>
                        <div class="pricing__price">
                            <h2 class="price monthly_price">$44.00 <span>/month</span></h2>
                        </div>
                        <div class="pricing__btn">
                            <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Order VPS-8G <i class="fas fa-arrow-right ml-2"></i></a>
                        </div>
                        <div class="pricing__list">
                            <ul class="list-wrap">
                                <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>6</strong> vCPU / <strong>8 GB</strong> RAM</span></div></li>
                                <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>200 GB</strong> NVMe Disk &amp; DDoS Shield</span></div></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="pricing__box pricing__box-two">
                        <div class="pricing__plan">
                            <h4 class="title">Metal Entry Dedicated</h4>
                            <p>Unshared bare-metal Xeon/EPYC physical server</p>
                        </div>
                        <div class="pricing__price">
                            <h2 class="price monthly_price">$89.00 <span>/month</span></h2>
                        </div>
                        <div class="pricing__btn">
                            <a href="{$WEB_ROOT}/dedicated-hosting.php" class="tg-btn tg-border-btn">Explore Bare Metal <i class="fas fa-arrow-right ml-2"></i></a>
                        </div>
                        <div class="pricing__list">
                            <ul class="list-wrap">
                                <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>8 Cores / 32 GB</strong> ECC RAM</span></div></li>
                                <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>2 x 960 GB</strong> Enterprise NVMe</span></div></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    {/if}

    <!-- plan-highlights -->
    {include file="$template/includes/q4i-plan-highlights.tpl"}

    <!-- faq-area -->
    <section class="faq__area-two section-py-120">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-xl-8 col-lg-10">
                    <div class="section__title text-center mb-50">
                        <h2 class="title">Billing &amp; Plan Questions</h2>
                    </div>
                    <div class="faq__wrap faq__wrap-two faq__wrap-three">
                        <div class="accordion" id="pricingFaqAccordion">
                            <div class="accordion-item active">
                                <h2 class="accordion-header">
                                    <button class="accordion-button" type="button" data-toggle="collapse" data-target="#pricingFaqOne" aria-expanded="true" aria-controls="pricingFaqOne">
                                        <span>1.</span> Are SSL certificates and backups charged separately?
                                    </button>
                                </h2>
                                <div id="pricingFaqOne" class="accordion-collapse collapse show" data-parent="#pricingFaqAccordion">
                                    <div class="accordion-body">
                                        <p>No. Automated Let's Encrypt SSL certificates and scheduled snapshots are included on all standard web, WordPress, NVMe, and Cloud hosting tiers.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-toggle="collapse" data-target="#pricingFaqTwo" aria-expanded="false" aria-controls="pricingFaqTwo">
                                        <span>2.</span> Can I switch currencies or upgrade later inside WHMCS?
                                    </button>
                                </h2>
                                <div id="pricingFaqTwo" class="accordion-collapse collapse" data-parent="#pricingFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Yes, use the Region/Currency selector in the footer or manage upgrades anytime inside your Client Area Services tab.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

</main>
<!-- main-area-end -->
