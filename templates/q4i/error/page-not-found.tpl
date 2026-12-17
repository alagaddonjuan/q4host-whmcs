<!-- error-area -->
<section class="error__area">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-6">
                <div class="error__content">
                    <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/404.svg" alt="404 Not Found">
                    <h2 class="title">{lang key="errorPage.404.subtitle"}</h2>
                    <p>{lang key="errorPage.404.description"}</p>
                    <div class="d-flex flex-wrap justify-content-center" style="gap: 12px;">
                        <a href="{$systemurl}" class="tg-btn tg-btn-two">
                            <i class="fas fa-home mr-1"></i>
                            {lang key="errorPage.404.home"}
                        </a>
                        <a href="{$systemurl}contact.php" class="tg-btn tg-border-btn-three">
                            <i class="fas fa-headset mr-1"></i>
                            {lang key="errorPage.404.submitTicket"}
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="shape">
        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/breadcrumb_shape.png" alt="">
    </div>
</section>
<!-- error-area-end -->
