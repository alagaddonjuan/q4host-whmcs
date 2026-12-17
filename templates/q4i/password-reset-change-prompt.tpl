<h2 class="title mb-3">{lang key='pwreset'}</h2>
<p class="text-muted mb-4">{lang key='pwresetenternewpw'}</p>

<form class="using-password-strength login__form" method="POST" action="{routePath('password-reset-change-perform')}">
    <input type="hidden" name="answer" id="answer" value="{$securityAnswer}" />

    <div id="newPassword1" class="form-group has-feedback mb-3">
        <label class="control-label font-weight-semibold" for="inputNewPassword1">{lang key='newpassword'}</label>
        <input type="password" name="newpw" id="inputNewPassword1" class="form-control" autocomplete="off" />
    </div>

    <div id="newPassword2" class="form-group has-feedback mb-3">
        <label class="control-label font-weight-semibold" for="inputNewPassword2">{lang key='confirmnewpassword'}</label>
        <input type="password" name="confirmpw" id="inputNewPassword2" class="form-control" autocomplete="off" />
        <div id="inputNewPassword2Msg"></div>
    </div>

    <div class="form-group mb-4">
        <label class="control-label font-weight-semibold">{lang key='pwstrength'}</label>
        {include file="$template/includes/pwstrength.tpl" maximumPasswordLength=$maximumPasswordLength}
    </div>

    <div class="d-flex flex-wrap align-items-center" style="gap: 12px;">
        <button class="tg-btn tg-btn-two flex-grow-1" type="submit" name="submit">{lang key='clientareasavechanges'}</button>
        <a href="{$WEB_ROOT}/login.php" class="btn btn-outline-secondary">{lang key='cancel'}</a>
    </div>

</form>
