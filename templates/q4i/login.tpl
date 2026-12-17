{if $loggedin}
    <div class="container py-5">
        <div class="alert alert-info text-center">
            {lang key='alreadylogged'} <a href="{$WEB_ROOT}/clientarea.php" class="alert-link">{lang key='clientareanavhome'}</a>
        </div>
    </div>
{else}
<!-- login-area -->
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
                            <a href="{$WEB_ROOT}/index.php" class="q4i-auth-back mb-0">
                                <i class="fas fa-arrow-left"></i> Home
                            </a>
                        </div>

                        <h2 class="title mb-3">Hello,<br> Welcome Back</h2>
                        <p class="text-muted mb-4">{lang key='userLogin.signInToContinue'}</p>

                        <div class="providerLinkingFeedback"></div>
                        {include file="$template/includes/flashmessage.tpl"}

                        {if $linkableProviders}
                            <div class="mb-3">
                                {include file="$template/includes/linkedaccounts.tpl" linkContext="login" customFeedback=true}
                            </div>
                            <span class="divider">Or sign in with your email</span>
                        {/if}

                        <form method="post" action="{routePath('login-validate')}" class="login__form login-form" role="form">
                            <div class="form__grp">
                                <label for="inputEmail">
                                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M3 7C3 6.46957 3.21071 5.96086 3.58579 5.58579C3.96086 5.21071 4.46957 5 5 5H19C19.5304 5 20.0391 5.21071 20.4142 5.58579C20.7893 5.96086 21 6.46957 21 7V17C21 17.5304 20.7893 18.0391 20.4142 18.4142C20.0391 18.7893 19.5304 19 19 19H5C4.46957 19 3.96086 18.7893 3.58579 18.4142C3.21071 18.0391 3 17.5304 3 17V7Z" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                        <path d="M3 7L12 13L21 7" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                    </svg>
                                </label>
                                <input type="email" name="username" id="inputEmail" placeholder="name@example.com" required autofocus>
                            </div>
                            <div class="form__grp">
                                <label for="inputPassword">
                                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M12.0028 3C14.3386 5.06658 17.3872 6.14257 20.5028 6C20.9564 7.54302 21.0951 9.16147 20.9109 10.7592C20.7266 12.3569 20.2231 13.9013 19.4302 15.3005C18.6373 16.6998 17.5712 17.9254 16.2952 18.9045C15.0193 19.8836 13.5596 20.5962 12.0028 21C10.446 20.5962 8.98624 19.8836 7.71031 18.9045C6.43437 17.9254 5.36827 16.6998 4.57536 15.3005C3.78245 13.9013 3.2789 12.3569 3.09464 10.7592C2.91038 9.16147 3.04917 7.54302 3.50276 6C6.61829 6.14257 9.66693 5.06658 12.0028 3Z" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                        <path d="M11 11C11 11.2652 11.1054 11.5196 11.2929 11.7071C11.4804 11.8946 11.7348 12 12 12C12.2652 12 12.5196 11.8946 12.7071 11.7071C12.8946 11.5196 13 11.2652 13 11C13 10.7348 12.8946 10.4804 12.7071 10.2929C12.5196 10.1054 12.2652 10 12 10C11.7348 10 11.4804 10.1054 11.2929 10.2929C11.1054 10.4804 11 10.7348 11 11Z" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                        <path d="M12 12V14.5" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                                    </svg>
                                </label>
                                <input type="password" class="pw-input" name="password" id="inputPassword" placeholder="{lang key='clientareapassword'}" autocomplete="off" required>
                                <button class="q4i-reveal-btn btn-reveal-pw" type="button" tabindex="-1" aria-label="Toggle password visibility">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>

                            {if $captcha->isEnabled()}
                                <div class="q4i-auth-captcha mb-3">
                                    {include file="$template/includes/captcha.tpl" containerClass=" q4i-login-captcha"}
                                </div>
                            {/if}

                            <div class="q4i-remember-row">
                                <label>
                                    <input type="checkbox" name="rememberme" />
                                    <span>{lang key='loginrememberme'}</span>
                                </label>
                                <div class="forgot-password">
                                    <a href="{routePath('password-reset-begin')}" tabindex="-1">{lang key='forgotpw'}</a>
                                </div>
                            </div>

                            <button id="login" type="submit" class="tg-btn tg-btn-two{$captcha->getButtonClass($captchaForm)}">
                                {lang key='loginbutton'}
                            </button>
                        </form>
                        <div class="account__switch">
                            <p>{lang key='userLogin.notRegistered'} <a href="{$WEB_ROOT}/register.php">{lang key='userLogin.createAccount'}</a></p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="login__img" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/images/login_img.jpg"></div>
            </div>
        </div>
    </div>
</section>
<!-- login-area-end -->
{/if}
