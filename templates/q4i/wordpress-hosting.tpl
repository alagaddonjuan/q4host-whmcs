<!-- main-area -->
<main class="main-area fix">

    <!-- hosting-top-area -->
    <section class="hosting__top-area">
        <div class="container">
            <div class="row align-items-end justify-content-center">
                <div class="col-lg-6">
                    <div class="hosting__top-content">
                        <h6 class="sub-title">Managed WordPress — Starting From <span>{$q4iPlanSets.wordpress.starting_price|default:'$5.50'}{$q4iPlanSets.wordpress.starting_cycle|default:'/mo'}</span></h6>
                        <h1 class="title">Optimized <span>WordPress Hosting</span> for Speed</h1>
                        <p>Purpose-built on LiteSpeed Enterprise, Redis object caching, and NVMe storage so WordPress &amp; WooCommerce sites stay fast under load.</p>
                        <ul class="list-wrap">
                            <li>
                                <i class="fas fa-check-circle text-primary mr-2"></i>
                                1-Click Staging Environments &amp; Automated Backups
                            </li>
                            <li>
                                <i class="fas fa-check-circle text-primary mr-2"></i>
                                Managed Core Updates &amp; Proactive Vulnerability Patching
                            </li>
                        </ul>
                        <div class="d-flex flex-wrap" style="gap: 12px;">
                            <a href="#wp-plans" class="tg-btn tg-black-btn-two">See WordPress Plans</a>
                            <a href="{$WEB_ROOT}/website-migration.php" class="tg-btn tg-border-btn-three">Free WP Migration</a>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-9">
                    <div class="hosting__top-images">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top-img02.png" alt="Managed WordPress Hosting" data-aos="fade-up" data-aos-delay="200">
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
    <!-- hosting-top-area-end -->

    <!-- pricing-area -->
    <section id="wp-plans" class="pricing__area section-pt-120 section-pb-90">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-40">
                        <h2 class="title">Managed WordPress Hosting Plans</h2>
                        <p>Tuned specifically for Elementor, WooCommerce, and high-traffic editorial sites.</p>
                    </div>
                </div>
            </div>
            <div class="pricing-tab pricing-tab-two">
                <span class="tab-btn monthly_tab_title">Monthly</span>
                <span class="pricing-tab-switcher"></span>
                <span class="tab-btn annual_tab_title">Yearly <strong>(save 30%)</strong></span>
            </div>
            <div class="pricing__item-wrap">
                {if !empty($q4iPlanSets.wordpress.plans)}
                    {include file="$template/includes/q4i-live-plans.tpl" q4iPlansList=$q4iPlanSets.wordpress.plans q4iCardVariant="two"}
                {else}
                <div class="row justify-content-center gutter-y-30">
                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two">
                            <div class="pricing__plan">
                                <h4 class="title">WP Launch</h4>
                                <p>Single flagship WordPress site with managed cache</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$5.50 <span>/month</span></h2>
                                <h2 class="price annual_price">$46.20 <span>/year</span></h2>
                                <p>Automated SSL &amp; LiteSpeed cache</p>
                                <span class="price-off">Starter</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Order WP Launch <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>1</strong> Managed WordPress Site</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>40 GB</strong> Gen4 NVMe Storage</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>LSCache + Image Optimization</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Automated Daily Snapshots</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>WP-CLI &amp; SFTP Access</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two active">
                            <span class="popular">Most Popular</span>
                            <div class="pricing__plan">
                                <h4 class="title">WP Growth</h4>
                                <p>Multi-site business &amp; WooCommerce acceleration</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$10.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$92.00 <span>/year</span></h2>
                                <p>Free staging &amp; Redis object cache</p>
                                <span class="price-off">Save 30%</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Order WP Growth <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Up to <strong>15</strong> WordPress Sites</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>100 GB</strong> NVMe Storage</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Dedicated <strong>Redis</strong> Object Cache</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>1-Click Cloning &amp; Staging</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Free Managed Site Migrations</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two">
                            <div class="pricing__plan">
                                <h4 class="title">WP Agency</h4>
                                <p>High-concurrency stores &amp; client portfolio hosting</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$21.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$184.00 <span>/year</span></h2>
                                <p>Dedicated PHP worker pool</p>
                                <span class="price-off">Agency</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Order WP Agency <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Up to <strong>50</strong> WordPress Sites</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>200 GB</strong> Gen4 NVMe RAID</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>High-Concurrency PHP Workers</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Real-Time Malware Removal</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Priority WordPress Engineers</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                {/if}
            </div>
        </div>
    </section>
    <!-- pricing-area-end -->

    <!-- hosting-features -->
    <section class="success__area section-py-120">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-60">
                        <h2 class="title">Built for Faster Core Web Vitals</h2>
                        <p>Turn sluggish dashboards and slow product pages into sub-second experiences.</p>
                    </div>
                </div>
            </div>
            <div class="row gutter-y-24 justify-content-center">
                <div class="col-lg-4 col-md-6">
                    <div class="success__item">
                        <div class="success__thumb">
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/success_img01.jpg" alt="LiteSpeed Cache">
                        </div>
                        <div class="success__content">
                            <h3 class="title">Server-Level Caching</h3>
                            <p>Pre-configured page caching and QUIC/HTTP3 cut TTFB dramatically for global shoppers.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="success__item">
                        <div class="success__thumb">
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/success_img02.jpg" alt="Safe Staging">
                        </div>
                        <div class="success__content">
                            <h3 class="title">Risk-Free Staging</h3>
                            <p>Test new themes, WooCommerce updates, and plugins in an isolated sandbox before pushing live.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="success__item">
                        <div class="success__thumb">
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/success_img03.jpg" alt="Hardened WP">
                        </div>
                        <div class="success__content">
                            <h3 class="title">Automatic Patch Shield</h3>
                            <p>Edge WAF rules block brute-force logins, XML-RPC floods, and common plugin exploits automatically.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- faq-area -->
    <section class="faq__area-two section-py-120">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-xl-8 col-lg-10">
                    <div class="section__title text-center mb-50">
                        <h2 class="title">WordPress Hosting FAQs</h2>
                    </div>
                    <div class="faq__wrap faq__wrap-two faq__wrap-three">
                        <div class="accordion" id="wpFaqAccordion">
                            <div class="accordion-item active">
                                <h2 class="accordion-header">
                                    <button class="accordion-button" type="button" data-toggle="collapse" data-target="#wpFaqOne" aria-expanded="true" aria-controls="wpFaqOne">
                                        <span>1.</span> Does WordPress come pre-installed?
                                    </button>
                                </h2>
                                <div id="wpFaqOne" class="accordion-collapse collapse show" data-parent="#wpFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Yes, select WordPress during provisioning or install in one click inside your control panel with automatic SSL ready immediately.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-toggle="collapse" data-target="#wpFaqTwo" aria-expanded="false" aria-controls="wpFaqTwo">
                                        <span>2.</span> Is WooCommerce supported on all WordPress tiers?
                                    </button>
                                </h2>
                                <div id="wpFaqTwo" class="accordion-collapse collapse" data-parent="#wpFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Yes. WP Growth and WP Agency are specially recommended for WooCommerce checkouts thanks to dedicated Redis object caching and elevated PHP workers.</p>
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
