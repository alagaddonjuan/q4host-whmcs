<!-- main-area -->
<main class="main-area fix">

    <!-- hosting-top-area -->
    <section class="hosting__top-area hosting__top-bg" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/bg/hosting_top_bg01.jpg">
        <div class="container">
            <div class="row align-items-end justify-content-center">
                <div class="col-lg-6">
                    <div class="hosting__top-content hosting__top-content-four">
                        <h6 class="sub-title">Cloud Infrastructure — Starting From <span>{$q4iPlanSets.cloud.starting_price|default:'$12.00'}{$q4iPlanSets.cloud.starting_cycle|default:'/mo'}</span></h6>
                        <h1 class="title">Scalable &amp; Isolated <br> <span>Cloud Hosting</span></h1>
                        <p>Dedicated vCPU cores, guaranteed ECC memory, and replicated NVMe volumes built for production apps, SaaS workloads, and busy online stores.</p>
                        <ul class="list-wrap">
                            <li>
                                <i class="fas fa-check-circle text-info mr-2"></i>
                                Isolated Container Resources &amp; Dedicated IP Options
                            </li>
                            <li>
                                <i class="fas fa-check-circle text-info mr-2"></i>
                                Automated Daily Backups &amp; Instant Scale-Up
                            </li>
                        </ul>
                        <div class="d-flex flex-wrap" style="gap: 12px;">
                            <a href="#cloud-plans" class="tg-btn tg-black-btn-two tg-white-btn-two">View Cloud Plans</a>
                            <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-btn-two">Deploy Cloud Node</a>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-9">
                    <div class="hosting__top-images hosting__top-images-five">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top-img03.png" alt="Q4I Cloud Hosting" data-aos="fade-up" data-aos-delay="200">
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- hosting-top-area-end -->

    <!-- pricing-area -->
    <section id="cloud-plans" class="pricing__area section-pt-120 section-pb-90">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-40">
                        <h2 class="title">Managed Cloud Plans Built for Uptime</h2>
                        <p>Hardware-isolated compute power paired with managed control panel ease.</p>
                    </div>
                </div>
            </div>
            <div class="pricing-tab pricing-tab-two pricing-tab-four">
                <span class="tab-btn monthly_tab_title">12 Months</span>
                <span class="pricing-tab-switcher"></span>
                <span class="tab-btn annual_tab_title">36 Months <strong>(save 30%)</strong></span>
            </div>
            <div class="pricing__item-wrap-two">
                {if !empty($q4iPlanSets.cloud.plans)}
                    {include file="$template/includes/q4i-live-plans.tpl" q4iPlansList=$q4iPlanSets.cloud.plans q4iCardVariant="four"}
                {else}
                <div class="row gutter-y-30 justify-content-center">
                    <div class="col-xl-3 col-lg-4 col-sm-6">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">Cloud Core 1 <span class="price-off">Save 25%</span></h4>
                                    <p>Dedicated baseline power for growing web projects</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$12.00 <span>/month</span></h2>
                                    <h2 class="price annual_price">$9.00 <span>/month</span></h2>
                                    <p>Billed annually inside Client Area</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Deploy Now <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>2</strong> Dedicated vCPU Cores</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>4 GB</strong> ECC RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>80 GB</strong> NVMe Cluster Storage</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Free Dedicated IP &amp; SSL</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-lg-4 col-sm-6">
                        <div class="pricing__box-four pricing__box-five active">
                            <span class="popular">Popular</span>
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">Cloud Pro 2 <span class="price-off">Best Value</span></h4>
                                    <p>High-throughput stack for stores &amp; SaaS portals</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$24.00 <span>/month</span></h2>
                                    <h2 class="price annual_price">$18.00 <span>/month</span></h2>
                                    <p>Zero-downtime live upgrades</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Deploy Now <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>4</strong> Dedicated vCPU Cores</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>8 GB</strong> ECC RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>160 GB</strong> NVMe Cluster Storage</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Daily Snapshots &amp; WAF Shield</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-lg-4 col-sm-6">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">Cloud Scale 4</h4>
                                    <p>Multi-app compute clusters for busy digital teams</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$44.00 <span>/month</span></h2>
                                    <h2 class="price annual_price">$33.00 <span>/month</span></h2>
                                    <p>24/7 Priority SLA engineering</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Deploy Now <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>6</strong> Dedicated vCPU Cores</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>16 GB</strong> ECC RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>250 GB</strong> NVMe Cluster Storage</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Isolated PHP + Redis Instances</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-lg-4 col-sm-6">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">Cloud Enterprise</h4>
                                    <p>Maximum concurrency for mission-critical apps</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$79.00 <span>/month</span></h2>
                                    <h2 class="price annual_price">$59.00 <span>/month</span></h2>
                                    <p>Custom firewall &amp; proactive monitoring</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Deploy Now <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>12</strong> Dedicated vCPU Cores</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>32 GB</strong> ECC RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>400 GB</strong> NVMe Cluster Storage</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Dedicated Account Engineering</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                {/if}
            </div>
        </div>
    </section>

    <!-- datacenter-map -->
    <section class="data__center-area-two section-pt-90 section-pb-90">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="section__title text-center mb-50">
                        <h2 class="title">Globally Connected Cloud Regions</h2>
                        <p>Low-latency Tier-1 fiber peering keeps your websites and APIs fast for every visitor worldwide.</p>
                    </div>
                </div>
            </div>
            <div class="text-center">
                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/map02.svg" alt="Q4I Cloud Network Map" class="img-fluid">
            </div>
        </div>
    </section>

    <!-- faq-area -->
    <section class="faq__area-two section-py-120">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-xl-8 col-lg-10">
                    <div class="section__title text-center mb-50">
                        <h2 class="title">Cloud Hosting Questions</h2>
                    </div>
                    <div class="faq__wrap faq__wrap-two faq__wrap-three">
                        <div class="accordion" id="cloudFaqAccordion">
                            <div class="accordion-item active">
                                <h2 class="accordion-header">
                                    <button class="accordion-button" type="button" data-toggle="collapse" data-target="#cloudFaqOne" aria-expanded="true" aria-controls="cloudFaqOne">
                                        <span>1.</span> How does Cloud Hosting differ from Shared Hosting?
                                    </button>
                                </h2>
                                <div id="cloudFaqOne" class="accordion-collapse collapse show" data-parent="#cloudFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Cloud Hosting allocates dedicated CPU cores and memory per tenant, isolating your applications from traffic spikes elsewhere while keeping managed control panel ease.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-toggle="collapse" data-target="#cloudFaqTwo" aria-expanded="false" aria-controls="cloudFaqTwo">
                                        <span>2.</span> Can I scale vCPU and RAM without redeploying?
                                    </button>
                                </h2>
                                <div id="cloudFaqTwo" class="accordion-collapse collapse" data-parent="#cloudFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Yes—resource upgrades happen seamlessly inside your WHMCS Client Area without migrating files or IP addresses.</p>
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
