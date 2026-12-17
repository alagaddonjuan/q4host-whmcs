<h2 class="title mb-3">{lang key='pwreset'}</h2>
<p class="text-muted mb-4">{lang key='pwresetemailneeded'}</p>

<form method="post" action="{routePath('password-reset-validate-email')}" class="login__form" role="form">
    <input type="hidden" name="action" value="reset" />

    <div class="form__grp">
        <label for="inputEmail">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M3 7C3 6.46957 3.21071 5.96086 3.58579 5.58579C3.96086 5.21071 4.46957 5 5 5H19C19.5304 5 20.0391 5.21071 20.4142 5.58579C20.7893 5.96086 21 6.46957 21 7V17C21 17.5304 20.7893 18.0391 20.4142 18.4142C20.0391 18.7893 19.5304 19 19 19H5C4.46957 19 3.96086 18.7893 3.58579 18.4142C3.21071 18.0391 3 17.5304 3 17V7Z" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                <path d="M3 7L12 13L21 7" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
        </label>
        <input type="email" name="email" id="inputEmail" placeholder="name@example.com" required autofocus>
    </div>

    {if $captcha && $captcha->isEnabled() && $showCaptchaAfterLimit}
        <div class="text-center mb-3">
            {include file="$template/includes/captcha.tpl"}
        </div>
    {/if}

    <button type="submit" id="resetPasswordButton" class="tg-btn tg-btn-two{$captcha->getButtonClass($captchaForm)}">
        {lang key='pwresetsubmit'}
    </button>
</form>

<div class="account__switch">
    <p>Remembered your password? <a href="{$WEB_ROOT}/login.php">{lang key='loginbutton'}</a></p>
</div>
