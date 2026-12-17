<!-- breadcrumb-area -->
<section class="breadcrumb__area">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="breadcrumb__content">
                    <nav class="breadcrumb">
                        <span property="itemListElement" typeof="ListItem">
                            <a href="{$WEB_ROOT}/index.php">Home</a>
                        </span>
                        <span class="breadcrumb-separator">//</span>
                        <span property="itemListElement" typeof="ListItem">{lang key='contactus'}</span>
                    </nav>
                    <h2 class="title">Have Questions? Our Support Team Is Always Ready</h2>
                </div>
            </div>
        </div>
    </div>
    <div class="shape">
        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/breadcrumb_shape.png" alt="">
    </div>
</section>
<!-- breadcrumb-area-end -->

<!-- contact-area -->
<section class="contact__area section-pb-120">
    <div class="container">
        <div class="row gutter-y-30">
            <div class="col-lg-6">
                <div class="contact__info-box">
                    <h3 class="title">Get In Touch</h3>
                    <p>{$companyname} provides reliable, secure, and high-performance hosting solutions tailored to your business needs, backed by responsive 24/7 engineering support.</p>
                    <ul class="list-wrap">
                        <li>
                            <div class="icon">
                                <i class="fas fa-envelope"></i>
                            </div>
                            <a href="{$WEB_ROOT}/submitticket.php">Open a Support Ticket in Client Portal</a>
                        </li>
                        <li>
                            <div class="icon">
                                <i class="fas fa-book-open"></i>
                            </div>
                            <a href="{routePath('knowledgebase-index')}">Browse Knowledgebase &amp; Documentation</a>
                        </li>
                    </ul>
                    <div class="header-dropdown-social contact__social">
                        <span class="title">Quick Links</span>
                        <ul class="list-wrap">
                            <li><a href="{$WEB_ROOT}/serverstatus.php" title="Server Status"><i class="fas fa-server"></i></a></li>
                            <li><a href="{$WEB_ROOT}/networkissues.php" title="Network Issues"><i class="fas fa-signal"></i></a></li>
                            <li><a href="{routePath('announcement-index')}" title="Announcements"><i class="fas fa-bullhorn"></i></a></li>
                            <li><a href="{$WEB_ROOT}/clientarea.php" title="Client Area"><i class="fas fa-user"></i></a></li>
                        </ul>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="contact__form-box">
                    <h2 class="title">{lang key='contactus'}</h2>
                    <p class="text-muted mb-4">{lang key='readyforquestions'}</p>

                    {if $sent}
                        {include file="$template/includes/alert.tpl" type="success" msg="{lang key='contactsent'}" textcenter=true}
                    {/if}

                    {if $errormessage}
                        {include file="$template/includes/alert.tpl" type="error" errorshtml=$errormessage}
                    {/if}

                    {if !$sent}
                        <form method="post" action="contact.php" class="cantact__form" role="form">
                            <input type="hidden" name="action" value="send" />
                            <div class="form-grp">
                                <input type="text" name="name" id="inputName" value="{$name}" placeholder="{lang key='supportticketsclientname'}" required>
                            </div>
                            <div class="form-grp">
                                <input type="email" name="email" id="inputEmail" value="{$email}" placeholder="{lang key='supportticketsclientemail'}" required>
                            </div>
                            <div class="form-grp">
                                <input type="text" name="subject" id="inputSubject" value="{$subject}" placeholder="{lang key='supportticketsticketsubject'}" required>
                            </div>
                            <div class="form-grp">
                                <textarea name="message" id="inputMessage" rows="6" placeholder="{lang key='contactmessage'}" required>{$message}</textarea>
                            </div>
                            {if $captcha}
                                <div class="text-center mb-3">
                                    {include file="$template/includes/captcha.tpl"}
                                </div>
                            {/if}
                            <button type="submit" class="tg-btn tg-btn-two{$captcha->getButtonClass($captchaForm)}">
                                <i class="fas fa-paper-plane mr-1"></i>
                                {lang key='contactsend'}
                            </button>
                        </form>
                    {/if}
                </div>
            </div>
        </div>

        <div class="contact__item-wrap section-pt-120">
            <div class="section__title text-center mb-60">
                <h2 class="title">Need Assistance? Reach Out Anytime</h2>
                <p>Choose the right channel to get fast answers from our sales, billing, or technical teams.</p>
            </div>
            <div class="row gutter-y-30">
                <div class="col-lg-4 col-md-6">
                    <div class="contact__item">
                        <div class="contact__item-icon"><i class="fas fa-briefcase fa-lg"></i></div>
                        <div class="contact__item-content">
                            <h2 class="title">Sales</h2>
                            <p>Questions about custom hosting tiers, migrations, or volume pricing? Contact our sales desk.</p>
                            <ul class="list-wrap">
                                <li><a href="{$WEB_ROOT}/submitticket.php"><i class="fas fa-ticket-alt mr-1"></i> Sales Ticket</a></li>
                                <li><a href="{$WEB_ROOT}/pricing.php"><i class="fas fa-tags mr-1"></i> View Pricing</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="contact__item">
                        <div class="contact__item-icon"><i class="fas fa-life-ring fa-lg"></i></div>
                        <div class="contact__item-content">
                            <h2 class="title">24/7 Support</h2>
                            <p>Existing customers receive priority engineering support directly via the WHMCS client portal.</p>
                            <ul class="list-wrap">
                                <li><a href="{$WEB_ROOT}/supporttickets.php"><i class="fas fa-comments mr-1"></i> My Tickets</a></li>
                                <li><a href="{$WEB_ROOT}/submitticket.php"><i class="fas fa-plus-circle mr-1"></i> Open Ticket</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="contact__item">
                        <div class="contact__item-icon"><i class="fas fa-server fa-lg"></i></div>
                        <div class="contact__item-content">
                            <h2 class="title">System Status</h2>
                            <p>Check live server health, uptime metrics, and scheduled network maintenance notices.</p>
                            <ul class="list-wrap">
                                <li><a href="{$WEB_ROOT}/serverstatus.php"><i class="fas fa-heartbeat mr-1"></i> Server Status</a></li>
                                <li><a href="{$WEB_ROOT}/networkissues.php"><i class="fas fa-exclamation-triangle mr-1"></i> Network Issues</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- contact-area-end -->
