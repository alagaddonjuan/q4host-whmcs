<!-- main-area -->
<main class="main-area fix">

    <!-- hosting-top-area -->
    <section class="hosting__top-area">
        <div class="container">
            <div class="row align-items-end justify-content-center">
                <div class="col-lg-6">
                    <div class="hosting__top-content">
                        <h6 class="sub-title">NVMe Web Hosting — Starting From <span>{$q4iPlanSets.web.starting_price|default:'$4.50'}{$q4iPlanSets.web.starting_cycle|default:'/mo'}</span></h6>
                        <h1 class="title">Reliable <span>Web Hosting</span> for Every Project</h1>
                        <p>Launch faster with enterprise Gen4 NVMe storage, automated SSL security, isolated resources, and 24/7 systems engineering support inside {$companyname}.</p>
                        <ul class="list-wrap">
                            <li>
                                <i class="fas fa-check-circle text-primary mr-2"></i>
                                Free Website Migration &amp; Automated SSL Certificates
                            </li>
                            <li>
                                <i class="fas fa-check-circle text-primary mr-2"></i>
                                30-Day Money-Back Guarantee &amp; 99.99% Uptime SLA
                            </li>
                        </ul>
                        <div class="d-flex flex-wrap" style="gap: 12px;">
                            <a href="#plans" class="tg-btn tg-black-btn-two">View Hosting Plans</a>
                            <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn-three">Order Now</a>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-9">
                    <div class="hosting__top-images">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top-img01.png" alt="Q4I Web Hosting" data-aos="fade-up" data-aos-delay="200">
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
    <section id="plans" class="pricing__area section-pt-120 section-pb-90">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-40">
                        <h2 class="title">Web Hosting Plans Built to Scale</h2>
                        <p>Predictable pricing with zero hidden setup fees. Choose monthly flexibility or save 30% on annual terms.</p>
                    </div>
                </div>
            </div>
            <div class="pricing-tab pricing-tab-two">
                <span class="tab-btn monthly_tab_title">Monthly</span>
                <span class="pricing-tab-switcher"></span>
                <span class="tab-btn annual_tab_title">Yearly <strong>(save 30%)</strong></span>
            </div>
            <div class="pricing__item-wrap">
                {if !empty($q4iPlanSets.web.plans)}
                    {include file="$template/includes/q4i-live-plans.tpl" q4iPlansList=$q4iPlanSets.web.plans q4iCardVariant="two"}
                {else}
                <div class="row justify-content-center gutter-y-30">
                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two">
                            <div class="pricing__plan">
                                <h4 class="title">Starter Web</h4>
                                <p>Ideal for personal brands, portfolios &amp; landing pages</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$4.50 <span>/month</span></h2>
                                <h2 class="price annual_price">$37.80 <span>/year</span></h2>
                                <p>Instant provisioning &amp; free SSL</p>
                                <span class="price-off">Save 30%</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">
                                    Get Started <i class="fas fa-arrow-right ml-2"></i>
                                </a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Up to <strong>10</strong> Websites</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>30 GB</strong> Gen4 NVMe SSD</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>Unmetered</strong> Bandwidth</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Unlimited Automated SSL</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Daily Off-Site Backups</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>1-Click App Installer &amp; Email</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two active">
                            <span class="popular">Most Popular</span>
                            <div class="pricing__plan">
                                <h4 class="title">Business Growth</h4>
                                <p>Designed for growing companies, stores &amp; dynamic apps</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$7.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$67.00 <span>/year</span></h2>
                                <p>Includes free domain registration</p>
                                <span class="price-off">Best Value</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">
                                    Choose Business <i class="fas fa-arrow-right ml-2"></i>
                                </a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>Unlimited</strong> Websites</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>80 GB</strong> Gen4 NVMe SSD</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>2x</strong> PHP Worker Throughput</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>LiteSpeed Cache + Redis Ready</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Free Zero-Downtime Migration</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Priority 24/7 Engineer Support</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two">
                            <div class="pricing__plan">
                                <h4 class="title">Pro Scale</h4>
                                <p>Isolated performance for agencies &amp; high-traffic stores</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$13.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$117.50 <span>/year</span></h2>
                                <p>Dedicated resource burst capacity</p>
                                <span class="price-off">Enterprise</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">
                                    Deploy Pro <i class="fas fa-arrow-right ml-2"></i>
                                </a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>Unlimited</strong> Websites &amp; Email</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>160 GB</strong> Gen4 NVMe RAID</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Staging &amp; SSH/WP-CLI Access</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Real-Time Malware WAF Shield</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Daily + On-Demand Snapshots</span></div></li>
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
    <!-- pricing-area-end -->

    <!-- plan-highlights -->
    {include file="$template/includes/q4i-plan-highlights.tpl"}

    <!-- features-area -->
    <section class="features__area-six section-pb-90">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-60">
                        <h2 class="title">Every Plan Includes Production Essentials</h2>
                        <p>Everything needed to launch, accelerate, and safeguard websites out of the box.</p>
                    </div>
                </div>
            </div>
            <div class="row gutter-y-24 justify-content-center">
                <div class="col-lg-4 col-md-6">
                    <div class="features__item-twelve">
                        <div class="features__icon-four">
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/features_icon01.svg" alt="NVMe Storage">
                        </div>
                        <div class="features__content-eight">
                            <h3 class="title">Pure NVMe Storage</h3>
                            <p>High-IOPS enterprise NVMe RAID arrays eliminate database and page-load latency.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="features__item-twelve">
                        <div class="features__icon-four">
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/features_icon02.svg" alt="Security Shield">
                        </div>
                        <div class="features__content-eight">
                            <h3 class="title">Multi-Layer WAF &amp; SSL</h3>
                            <p>Automated TLS 1.3 certificates, DDoS mitigation, and continuous malware scanning.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="features__item-twelve">
                        <div class="features__icon-four">
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/features_icon03.svg" alt="Support">
                        </div>
                        <div class="features__content-eight">
                            <h3 class="title">24/7 Engineer Support</h3>
                            <p>Always-on ticket and portal support directly integrated into your {$companyname} account.</p>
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
                        <h2 class="title">Web Hosting Frequently Asked Questions</h2>
                    </div>
                    <div class="faq__wrap faq__wrap-two faq__wrap-three">
                        <div class="accordion" id="webFaqAccordion">
                            <div class="accordion-item active">
                                <h2 class="accordion-header">
                                    <button class="accordion-button" type="button" data-toggle="collapse" data-target="#webFaqOne" aria-expanded="true" aria-controls="webFaqOne">
                                        <span>1.</span> How fast is my hosting account activated after checkout?
                                    </button>
                                </h2>
                                <div id="webFaqOne" class="accordion-collapse collapse show" data-parent="#webFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Provisioning is fully automated inside {$companyname}. Your hosting credentials and control panel access are ready immediately upon invoice payment.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-toggle="collapse" data-target="#webFaqTwo" aria-expanded="false" aria-controls="webFaqTwo">
                                        <span>2.</span> Can you migrate my existing websites for free?
                                    </button>
                                </h2>
                                <div id="webFaqTwo" class="accordion-collapse collapse" data-parent="#webFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Yes. Open a migration ticket after ordering and our engineers transfer your site files, databases, and email accounts with zero downtime.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-toggle="collapse" data-target="#webFaqThree" aria-expanded="false" aria-controls="webFaqThree">
                                        <span>3.</span> Can I upgrade my plan later as traffic grows?
                                    </button>
                                </h2>
                                <div id="webFaqThree" class="accordion-collapse collapse" data-parent="#webFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Yes, upgrades happen inside your Client Area with instant resource expansion and prorated billing.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- cta-area -->
    <section class="features__area-three section-pb-120">
        <div class="container">
            <div class="features__inner-wrap-two" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/bg/features_bg.jpg">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="section__title text-center mb-50">
                            <h2 class="title">The Right Hosting Plan for Every Need</h2>
                            <p>Not sure whether Managed WordPress or Cloud Infrastructure fits best? Compare options below.</p>
                        </div>
                    </div>
                </div>
                <div class="row gutter-y-24">
                    <div class="col-md-6">
                        <div class="features__item-five">
                            <div class="features__content-five">
                                <h3 class="title">Managed WordPress Hosting</h3>
                                <p>Automated core updates, LiteSpeed server caching, staging clones, and hardened WP security.</p>
                                <a href="{$WEB_ROOT}/wordpress-hosting.php" class="tg-btn tg-border-btn-three">Explore WordPress <i class="fas fa-arrow-right ml-1"></i></a>
                            </div>
                            <div class="features__shape-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/features_shape_icon01.svg" alt="WordPress">
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="features__item-five features__item-six">
                            <div class="features__content-five">
                                <h3 class="title">Scalable Cloud Hosting</h3>
                                <p>Dedicated compute resources, container isolation, and enterprise NVMe storage built to burst.</p>
                                <a href="{$WEB_ROOT}/cloud-hosting.php" class="tg-btn tg-border-btn-three">Explore Cloud <i class="fas fa-arrow-right ml-1"></i></a>
                            </div>
                            <div class="features__shape-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/features_shape_icon02.svg" alt="Cloud">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

</main>
<!-- main-area-end -->
