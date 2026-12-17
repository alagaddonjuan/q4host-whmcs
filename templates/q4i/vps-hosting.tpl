<!-- main-area -->
<main class="main-area fix">

    <!-- hosting-top-area -->
    <section class="hosting__top-area hosting__top-bg-three" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/bg/hosting_top_bg03.jpg">
        <div class="container">
            <div class="row">
                <div class="col-lg-7">
                    <div class="hosting__top-content hosting__top-content-five">
                        <h6 class="sub-title">KVM NVMe VPS — Starting From <span>{$q4iPlanSets.vps.starting_price|default:'$14.00'}{$q4iPlanSets.vps.starting_cycle|default:'/mo'}</span></h6>
                        <h1 class="title">Full Root Access <span>Managed VPS</span> Hosting</h1>
                        <p>Predictable KVM virtualization backed by dedicated vCPU cores, Gen4 NVMe storage, IPv4 &amp; IPv6 networking, and instant OS snapshots.</p>
                        <div class="d-flex flex-wrap" style="gap: 12px;">
                            <a href="#vps-plans" class="tg-btn tg-black-btn-two">Configure VPS Plans</a>
                            <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn-three">Order Instance</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- hosting-top-area-end -->

    <!-- pricing-area -->
    <section id="vps-plans" class="pricing__area section-pt-120 section-pb-90">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-40">
                        <h2 class="title">Dedicated Resource VPS Configurations</h2>
                        <p>Scale compute cleanly for APIs, SaaS apps, Docker workloads, or multi-client agency panels.</p>
                    </div>
                </div>
            </div>
            <div class="pricing-tab pricing-tab-two pricing-tab-four">
                <span class="tab-btn monthly_tab_title">12 Months</span>
                <span class="pricing-tab-switcher"></span>
                <span class="tab-btn annual_tab_title">36 Months <strong>(save 30%)</strong></span>
            </div>
            <div class="pricing__item-wrap-two">
                {if !empty($q4iPlanSets.vps.plans)}
                    {include file="$template/includes/q4i-live-plans.tpl" q4iPlansList=$q4iPlanSets.vps.plans q4iCardVariant="four"}
                {else}
                <div class="row gutter-y-30 justify-content-center">
                    <div class="col-xl-3 col-lg-4 col-sm-6">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">VPS-2G <span class="price-off">Starter</span></h4>
                                    <p>Microservices, staging boxes &amp; light APIs</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$14.00 <span>/month</span></h2>
                                    <h2 class="price annual_price">$9.80 <span>/month</span></h2>
                                    <p>Full root SSH + 1 IPv4 included</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Deploy VPS <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>2</strong> vCPU Cores</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>2 GB</strong> DDR4 RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>50 GB</strong> NVMe Disk</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>2 TB</strong> Bandwidth</span></div></li>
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
                                    <h4 class="title">VPS-4G <span class="price-off">Save 30%</span></h4>
                                    <p>Production web apps, Docker &amp; cPanel nodes</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$24.00 <span>/month</span></h2>
                                    <h2 class="price annual_price">$16.80 <span>/month</span></h2>
                                    <p>Automated weekly snapshots</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Deploy VPS <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>4</strong> vCPU Cores</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>4 GB</strong> DDR4 RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>100 GB</strong> NVMe Disk</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>4 TB</strong> Bandwidth</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-lg-4 col-sm-6">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">VPS-8G</h4>
                                    <p>High-traffic WooCommerce &amp; multi-tenant hubs</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$44.00 <span>/month</span></h2>
                                    <h2 class="price annual_price">$30.80 <span>/month</span></h2>
                                    <p>DDoS filtering + console VNC</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Deploy VPS <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>6</strong> vCPU Cores</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>8 GB</strong> DDR4 RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>200 GB</strong> NVMe Disk</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>8 TB</strong> Bandwidth</span></div></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-lg-4 col-sm-6">
                        <div class="pricing__box-four pricing__box-five">
                            <div class="pricing__box-top">
                                <div class="pricing__plan">
                                    <h4 class="title">VPS-16G</h4>
                                    <p>Database clusters &amp; agency compute nodes</p>
                                </div>
                                <div class="pricing__price">
                                    <h2 class="price monthly_price">$79.00 <span>/month</span></h2>
                                    <h2 class="price annual_price">$55.30 <span>/month</span></h2>
                                    <p>24/7 priority OS &amp; network SLA</p>
                                </div>
                                <div class="pricing__btn">
                                    <a href="{$WEB_ROOT}/cart.php" class="tg-btn">Deploy VPS <i class="fas fa-arrow-right ml-1"></i></a>
                                </div>
                            </div>
                            <div class="pricing__box-bottom">
                                <div class="pricing__list">
                                    <ul class="list-wrap">
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>8</strong> vCPU Cores</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>16 GB</strong> DDR4 RAM</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>320 GB</strong> NVMe Disk</span></div></li>
                                        <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>Unmetered</strong> Fair-Use Port</span></div></li>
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

    <!-- vps-benefits -->
    <section class="hosting__area-three section-pb-120">
        <div class="container">
            <div class="hosting__inner-wrap">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="section__title text-center mb-60">
                            <h2 class="title">Enterprise KVM Architecture</h2>
                            <p>Every virtual server runs on isolated compute nodes with predictable IOPS and OS flexibility.</p>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-xl-3 col-lg-6 col-sm-6">
                        <div class="hosting__item-three">
                            <div class="hosting__icon-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/inner_hosting_icon01.svg" alt="KVM Isolation">
                            </div>
                            <div class="hosting__content-three">
                                <h4 class="title">Full Root &amp; OS Choice</h4>
                                <p>Deploy Ubuntu, AlmaLinux, Debian, or Rocky Linux with complete root control.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-lg-6 col-sm-6">
                        <div class="hosting__item-three">
                            <div class="hosting__icon-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/inner_hosting_icon02.svg" alt="DDoS">
                            </div>
                            <div class="hosting__content-three">
                                <h4 class="title">Inline DDoS Shield</h4>
                                <p>Always-on L3/L4 traffic scrubbing keeps your APIs and game/web endpoints responsive.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-lg-6 col-sm-6">
                        <div class="hosting__item-three">
                            <div class="hosting__icon-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/inner_hosting_icon04.svg" alt="Snapshots">
                            </div>
                            <div class="hosting__content-three">
                                <h4 class="title">Snapshot Recovery</h4>
                                <p>Create restore points ahead of kernel upgrades, deployments, or database migrations.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-lg-6 col-sm-6">
                        <div class="hosting__item-three">
                            <div class="hosting__icon-three">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/inner_hosting_icon05.svg" alt="Portal Control">
                            </div>
                            <div class="hosting__content-three">
                                <h4 class="title">Unified WHMCS Console</h4>
                                <p>Reboot, rebuild OS, monitor bandwidth graphs, and manage billing from one account.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

</main>
<!-- main-area-end -->
