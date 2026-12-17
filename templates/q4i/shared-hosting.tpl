<!-- main-area -->
<main class="main-area fix">

    <!-- hosting-top-area -->
    <section class="hosting__top-area hosting__top-bg-two" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/bg/hosting_top_bg02.jpg">
        <div class="container">
            <div class="row align-items-end justify-content-center">
                <div class="col-lg-6">
                    <div class="hosting__top-content hosting__top-content-five">
                        <h6 class="sub-title">Shared Web Hosting — From <span>{$q4iPlanSets.shared.starting_price|default:'$2.99'}{$q4iPlanSets.shared.starting_cycle|default:'/mo'}</span></h6>
                        <h1 class="title">Affordable, Fast <span>Shared Hosting</span> <br> for Growing Sites</h1>
                        <p>Start strong with effortless control panel tools, one-click WordPress &amp; PHP app installs, enterprise NVMe drives, and automated SSL security.</p>
                        <a href="#shared-plans" class="tg-btn tg-black-btn-two">View Shared Plans</a>
                    </div>
                </div>
                <div class="col-lg-6 col-md-9">
                    <div class="hosting__top-images hosting__top-images-five">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/hosting_top-img04.png" alt="Shared Hosting" data-aos="fade-up" data-aos-delay="200">
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- hosting-top-area-end -->

    <!-- pricing-area -->
    <section id="shared-plans" class="pricing__area section-pt-120 section-pb-90">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section__title text-center mb-40">
                        <h2 class="title">Shared Hosting Plans That Fit Your Budget</h2>
                        <p>Everything included: email accounts, SSL, backups, and 24/7 ticket assistance.</p>
                    </div>
                </div>
            </div>
            <div class="pricing-tab pricing-tab-two pricing-tab-four">
                <span class="tab-btn monthly_tab_title">12 Months</span>
                <span class="pricing-tab-switcher"></span>
                <span class="tab-btn annual_tab_title">36 Months <strong>(save 30%)</strong></span>
            </div>
            <div class="pricing__item-wrap-three">
                {if !empty($q4iPlanSets.shared.plans)}
                    {include file="$template/includes/q4i-live-plans.tpl" q4iPlansList=$q4iPlanSets.shared.plans q4iCardVariant="two"}
                {else}
                <div class="row gx-0 justify-content-center">
                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two pricing__box-six">
                            <div class="pricing__plan">
                                <h4 class="title">Starter Plan</h4>
                                <p>Single-site hosting with full email &amp; SSL included</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$2.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$2.09 <span>/month</span></h2>
                                <p>Free automated Let's Encrypt SSL</p>
                                <span class="price-off">30% OFF</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Get Started <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>1</strong> Website Hosted</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>20 GB</strong> NVMe Storage</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>10</strong> Professional Email Boxes</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Unmetered Traffic &amp; cPanel</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two pricing__box-six active">
                            <span class="popular">Best Value</span>
                            <div class="pricing__plan">
                                <h4 class="title">Standard Plus</h4>
                                <p>Host multiple business sites with extra CPU power</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$5.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$4.19 <span>/month</span></h2>
                                <p>Free site migration included</p>
                                <span class="price-off">Popular</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Choose Standard <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Up to <strong>15</strong> Websites</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>60 GB</strong> Gen4 NVMe Storage</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>Unlimited</strong> Email Accounts</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Daily Automated Snapshots</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="pricing__box pricing__box-two pricing__box-six">
                            <div class="pricing__plan">
                                <h4 class="title">Turbo Shared</h4>
                                <p>Unlimited domains backed by boosted server workers</p>
                            </div>
                            <div class="pricing__price">
                                <h2 class="price monthly_price">$9.99 <span>/month</span></h2>
                                <h2 class="price annual_price">$6.99 <span>/month</span></h2>
                                <p>2x LiteSpeed &amp; malware defense</p>
                                <span class="price-off">Boosted</span>
                            </div>
                            <div class="pricing__btn">
                                <a href="{$WEB_ROOT}/cart.php" class="tg-btn tg-border-btn">Go Turbo <i class="fas fa-arrow-right ml-2"></i></a>
                            </div>
                            <div class="pricing__list">
                                <ul class="list-wrap">
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>Unlimited</strong> Websites &amp; Domains</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span><strong>120 GB</strong> Gen4 NVMe Storage</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Boosted CPU/RAM Allocations</span></div></li>
                                    <li><div class="icon"><i class="fas fa-check"></i></div><div class="content"><span>Priority Engineering Support</span></div></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                {/if}
            </div>
        </div>
    </section>

    <!-- onboarding-steps -->
    <section class="features__area-five section-pt-90 section-pb-90">
        <div class="container">
            <div class="features__inner-wrap">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="section__title text-center mb-60">
                            <h2 class="title">Up &amp; Running in Minutes</h2>
                            <p>Simple onboarding even if it is your very first website.</p>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-4 col-sm-6">
                        <div class="features__item-four features__item-eleven">
                            <div class="features__icon features__icon-two">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/h2_features_icon01.svg" alt="Step 1">
                            </div>
                            <div class="features__content-four features__content-seven">
                                <h2 class="title">1. Pick Your Plan</h2>
                                <p>Choose Starter, Standard Plus, or Turbo with automatic currency and billing checkout.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4 col-sm-6">
                        <div class="features__item-four features__item-eleven">
                            <div class="features__icon features__icon-two">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/h2_features_icon02.svg" alt="Step 2">
                            </div>
                            <div class="features__content-four features__content-seven">
                                <h2 class="title">2. Connect Domain</h2>
                                <p>Register a new domain in seconds or point an existing one cleanly inside your portal.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4 col-sm-6">
                        <div class="features__item-four features__item-eleven">
                            <div class="features__icon features__icon-two">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/icon/h2_features_icon03.svg" alt="Step 3">
                            </div>
                            <div class="features__content-four features__content-seven">
                                <h2 class="title">3. Launch or Migrate</h2>
                                <p>Install WordPress in one click or ask our team to transfer your existing website for free.</p>
                            </div>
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
                        <h2 class="title">Shared Hosting FAQs</h2>
                    </div>
                    <div class="faq__wrap faq__wrap-two faq__wrap-three">
                        <div class="accordion" id="sharedFaqAccordion">
                            <div class="accordion-item active">
                                <h2 class="accordion-header">
                                    <button class="accordion-button" type="button" data-toggle="collapse" data-target="#sharedFaqOne" aria-expanded="true" aria-controls="sharedFaqOne">
                                        <span>1.</span> Does Shared Hosting include professional email addresses?
                                    </button>
                                </h2>
                                <div id="sharedFaqOne" class="accordion-collapse collapse show" data-parent="#sharedFaqAccordion">
                                    <div class="accordion-body">
                                        <p>Yes. Every {$companyname} shared plan supports branded `@yourdomain.com` webmail, IMAP/SMTP configuration, and spam filtering.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-toggle="collapse" data-target="#sharedFaqTwo" aria-expanded="false" aria-controls="sharedFaqTwo">
                                        <span>2.</span> What happens if my site outgrows Shared Hosting?
                                    </button>
                                </h2>
                                <div id="sharedFaqTwo" class="accordion-collapse collapse" data-parent="#sharedFaqAccordion">
                                    <div class="accordion-body">
                                        <p>You can seamlessly move up to Cloud or Managed VPS Hosting anytime with zero downtime and assistance from our support desk.</p>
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
