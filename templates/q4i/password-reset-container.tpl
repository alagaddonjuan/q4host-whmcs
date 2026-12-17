{if $loggedin}
    <div class="container py-5">
        <div class="card mw-540 mx-auto">
            <div class="card-body p-4 text-center">
                {include file="$template/includes/alert.tpl" type="error" msg="{lang key='noPasswordResetWhenLoggedIn'}" textcenter=true}
            </div>
        </div>
    </div>
{else}
<!-- password-reset-area -->
<section class="login__area">
    <div class="container-fluid p-0">
        <div class="row gx-0">
            <div class="col-md-6">
                <div class="login__form-inner">
                    <div class="shape">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/login.svg" alt="">
                    </div>
                    <div class="login__form-wrap">
                        <div class="d-flex align-items-center justify-content-between mb-4">
                            <a href="{$WEB_ROOT}/index.php" class="q4i-auth-logo mb-0">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/logo/q4i-logo-color.png" alt="{$companyname}">
                            </a>
                            <a href="{$WEB_ROOT}/login.php" class="q4i-auth-back mb-0">
                                <i class="fas fa-arrow-left"></i> {lang key='loginbutton'}
                            </a>
                        </div>

                        {if $successMessage}
                            <h2 class="title mb-3">{lang key='pwreset'}</h2>
                            {include file="$template/includes/alert.tpl" type="success" msg=$successTitle textcenter=true}
                            <p class="mt-3">{$successMessage}</p>
                            <a href="{$WEB_ROOT}/login.php" class="tg-btn tg-btn-two w-100 justify-content-center mt-3">{lang key='loginbutton'}</a>
                        {else}
                            {if $errorMessage}
                                {include file="$template/includes/alert.tpl" type="error" msg=$errorMessage textcenter=true}
                            {/if}
                            {if $innerTemplate}
                                {include file="$template/password-reset-$innerTemplate.tpl"}
                            {/if}
                        {/if}
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="login__img" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/images/login_img.jpg"></div>
            </div>
        </div>
    </div>
</section>
<!-- password-reset-area-end -->
{/if}
