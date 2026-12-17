<!-- main-area -->
<main class="main-area fix">

    <!-- hosting-top-area -->
    <section class="hosting__top-area hosting__top-bg" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/bg/hosting_top_bg01.jpg">
        <div class="container">
            <div class="row align-items-end justify-content-center">
                <div class="col-lg-6">
                    <div class="hosting__top-content hosting__top-content-four">
                        <h6 class="sub-title">Bare-Metal Compute — Starting From <span>{$q4iPlanSets.dedicated.starting_price|default:'$89.00'}{$q4iPlanSets.dedicated.starting_cycle|default:'/mo'}</span></h6>
                        <h1 class="title">Enterprise <span>Dedicated Servers</span></h1>
                        <p>Single-tenant bare-metal hardware with unshared CPU cores, ECC memory, RAID-10 NVMe arrays, IPMI access, and 24/7 data-center engineering.</p>
                        <div class="d-flex flex-wrap" style="gap: 12px;">
                            <a href="#dedicated-plans" class="tg-btn tg-black-btn-two tg-white-btn-two">See Server Specs</a>
                            <a href="{$WEB_ROOT}/contact.php" class="tg-btn tg-btn-two">Request Custom Build</a>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-9">
                    <div class="hosting__top-images hosting__top-images-five">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top-img03.png" alt="Dedicated Bare-Metal Servers" data-aos="fade-up" data-aos-delay="200">
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- pricing-area -->
    <section id="dedicated-plans" class="pricing__area section-pt-120 section-pb-90">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-40">
                        <h2 class="title">Bare-Metal Server Tiers</h2>
                        <p>Single-tenant performance with dedicated uplinks and hardware SLA guarantees.</p>
                    </div>
                </div>
            </div>
            <div class="pricing__item-wrap">
                {if !empty($q4iPlanSets.dedicated.plans)}
                    {include file="$template/includes/q4i-live-plans.tpl" q4iPlansList=$q4iPlanSets.dedicated.plans q4iCardVariant="two"}
                {else}
                <div class="row justify-content-center gutter-y-30">
                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two">
                            <div class="pricing__plan">
                                <h4 class="title">Metal Entry</h4>
                                <p>Single-tenant compute for growing SaaS &amp; databases</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$89.00 <span>/month</span></h2>
                                <p>Dedicated 1 Gbps Uplink</p>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Order Server <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>8 Cores / 16 Threads</strong> Xeon/EPYC</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>32 GB</strong> DDR4 ECC RAM</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>2 x 960 GB</strong> NVMe RAID-1</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Hardware IPMI + DDoS Protection</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two active">
                            <span class="popular">Enterprise</span>
                            <div class="pricing__plan">
                                <h4 class="title">Metal Pro</h4>
                                <p>High-throughput workloads, virtualization &amp; agencies</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$159.00 <span>/month</span></h2>
                                <p>10 Gbps Burstable Network</p>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Order Server <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>16 Cores / 32 Threads</strong> AMD EPYC</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>64 GB</strong> DDR4 ECC RAM</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>2 x 1.92 TB</strong> Enterprise NVMe</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Private VLAN + Hardware Firewall</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two">
                            <div class="pricing__plan">
                                <h4 class="title">Metal Cluster</h4>
                                <p>Custom multi-node hardware with dedicated support</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$289.00 <span>/month</span></h2>
                                <p>Private Rack / BGP Options</p>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/contact.php" class="tg-btn tg-border-btn">Request Quote <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>32+ Cores</strong> AMD EPYC Compute</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>128 GB+</strong> DDR5 ECC RAM</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Custom RAID-10 NVMe Storage</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>24/7 Hardware Replacement SLA</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                {/if}
            </div>
        </div>
    </section>

</main>
<!-- main-area-end -->
