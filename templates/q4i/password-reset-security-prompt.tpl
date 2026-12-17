<h2 class="title mb-3">{lang key='pwreset'}</h2>

{if $errorMessage}
    <div class="alert alert-danger text-center mb-3">
        {$errorMessage}
    </div>
{/if}

<p class="text-muted mb-4">{lang key='pwresetsecurityquestionrequired'}</p>

<form method="post" action="{routePath('password-reset-security-verify')}" class="login__form">
    <div class="form-group mb-4">
        <label for="inputAnswer" class="font-weight-semibold">{$securityQuestion}</label>
        <input type="text" name="answer" class="form-control" id="inputAnswer" autofocus>
    </div>

    <button type="submit" class="tg-btn tg-btn-two">{lang key='pwresetsubmit'}</button>
</form>

<div class="account__switch">
    <p><a href="{$WEB_ROOT}/login.php">{lang key='loginbutton'}</a></p>
</div>
