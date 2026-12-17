<!-- main-area -->
<main class="main-area fix">

    <!-- hosting-top-area -->
    <section class="hosting__top-area">
        <div class="container">
            <div class="row align-items-end justify-content-center">
                <div class="col-lg-6">
                    <div class="hosting__top-content">
                        <h6 class="sub-title">Pure Gen4 NVMe — Up to <span>6x Faster Disk I/O</span></h6>
                        <h1 class="title">High-Speed <span>NVMe Hosting</span> Engineered for Speed</h1>
                        <p>Eliminate slow SQL queries and sluggish checkout loads. Every {$companyname} NVMe tier stores files and databases strictly on enterprise PCIe Gen4 NVMe RAID arrays.</p>
                        <ul class="list-wrap">
                            <li>
                                <i class="fas fa-check-circle text-primary mr-2"></i>
                                LiteSpeed + LSCache &amp; HTTP/3 Edge Protocol
                            </li>
                            <li>
                                <i class="fas fa-check-circle text-primary mr-2"></i>
                                Isolated CageFS Security &amp; Daily Off-Server Snapshots
                            </li>
                        </ul>
                        <div class="d-flex flex-wrap" style="gap: 12px;">
                            <a href="#nvme-plans" class="tg-btn tg-black-btn-two">See NVMe Plans</a>
                            <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn-three">Order NVMe Now</a>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-9">
                    <div class="hosting__top-images">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top-img01.png" alt="Q4I NVMe Hosting" data-aos="fade-up" data-aos-delay="200">
                        <div class="shape">
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top_shape01.svg" alt="shape" data-aos="fade-right" data-aos-delay="200">
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top_shape02.svg" alt="shape" data-parallax='{ldelim}"x" : 50{rdelim}'>
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top_shape03.svg" alt="shape" data-aos="fade-left" data-aos-delay="200">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- pricing-area -->
    <section id="nvme-plans" class="pricing__area section-pt-120 section-pb-90">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-40">
                        <h2 class="title">Ultra-Fast NVMe Hosting Tiers</h2>
                        <p>Pure PCIe NVMe performance for high-converting stores, LMS portals, and agency client apps.</p>
                    </div>
                </div>
            </div>
            <div class="pricing-tab pricing-tab-two">
                <span class="tab-btn monthly_tab_title">Monthly</span>
                <span class="pricing-tab-switcher"></span>
                <span class="tab-btn annual_tab_title">Yearly <strong>(save 30%)</strong></span>
            </div>
            <div class="pricing__item-wrap">
                {if !empty($q4iPlanSets.nvme.plans)}
                    {include file="$template/includes/q4i-live-plans.tpl" q4iPlansList=$q4iPlanSets.nvme.plans q4iCardVariant="two"}
                {else}
                <div class="row justify-content-center gutter-y-30">
                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two">
                            <div class="pricing__plan">
                                <h4 class="title">NVMe Core</h4>
                                <p>Blazing load speeds for business &amp; portfolio sites</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$6.50 <span>/month</span></h2>
                                <h2 class="price annual_price">$54.60 <span>/year</span></h2>
                                <p>PCIe Gen4 NVMe RAID storage</p>
                                <span class="price-off">High Speed</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Deploy NVMe Core <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Up to <strong>10</strong> Websites</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>50 GB</strong> Pure NVMe Storage</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Free Automated SSL &amp; Daily Backups</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>LiteSpeed + PHP 8.x Selector</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two active">
                            <span class="popular">Fastest Choice</span>
                            <div class="pricing__plan">
                                <h4 class="title">NVMe Velocity</h4>
                                <p>Built for WooCommerce stores &amp; agency portfolios</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$11.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$100.70 <span>/year</span></h2>
                                <p>Redis cache + priority I/O lane</p>
                                <span class="price-off">Save 30%</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Deploy Velocity <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>Unlimited</strong> Websites</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>120 GB</strong> Pure NVMe Storage</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Dedicated Redis Object Cache</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Free Concierge Migration</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two">
                            <div class="pricing__plan">
                                <h4 class="title">NVMe Turbo</h4>
                                <p>Heavy-concurrency SaaS &amp; multi-store commerce</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$19.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$167.90 <span>/year</span></h2>
                                <p>Dedicated CPU burst + staging</p>
                                <span class="price-off">Max IOPS</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Deploy Turbo <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>Unlimited</strong> Websites &amp; Email</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>250 GB</strong> Pure NVMe RAID</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>High-Memory PHP Worker Pool</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>99.99% Uptime SLA Guarantee</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                {/if}
            </div>
        </div>
    </section>

    <!-- nvme-advantages -->
    <section class="hosting__area-three section-pb-120">
        <div class="container">
            <div class="hosting__inner-wrap">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="section__title text-center mb-60">
                            <h2 class="title">Why NVMe Makes Every Page Snappier</h2>
                            <p>Database reads, WordPress admin queries, and checkout requests complete before traditional SATA queues begin.</p>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-xl-4 col-md-6">
                        <div class="hosting__item-three">
                            <div class="hosting__icon-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/inner_hosting_icon01.svg" alt="IOPS">
                            </div>
                            <div class="hosting__content-three">
                                <h4 class="title">Sub-Millisecond Database I/O</h4>
                                <p>Ideal for busy WooCommerce carts, membership portals, and CMS backends with frequent writes.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-md-6">
                        <div class="hosting__item-three">
                            <div class="hosting__icon-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/inner_hosting_icon03.svg" alt="LiteSpeed">
                            </div>
                            <div class="hosting__content-three">
                                <h4 class="title">LiteSpeed + HTTP/3 Acceleration</h4>
                                <p>Hardware speed meets modern QUIC multiplexing for lower Core Web Vitals LCP scores.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-md-6">
                        <div class="hosting__item-three">
                            <div class="hosting__icon-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/inner_hosting_icon06.svg" alt="Uptime">
                            </div>
                            <div class="hosting__content-three">
                                <h4 class="title">Redundant RAID Mirroring</h4>
                                <p>Mirrored NVMe namespaces plus daily off-node snapshots ensure speed never compromises resilience.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

</main>
<!-- main-area-end -->
