{if in_array('state', $optionalFields)}
    <script>
        var statesTab = 10,
            stateNotRequired = true;
    </script>
{/if}

<script src="{$BASE_PATH_JS}/StatesDropdown.js"></script>
<script src="{$BASE_PATH_JS}/PasswordStrength.js"></script>
<script>
    window.langPasswordStrength = "{lang key='pwstrength'}";
    window.langPasswordWeak = "{lang key='pwstrengthweak'}";
    window.langPasswordModerate = "{lang key='pwstrengthmoderate'}";
    window.langPasswordStrong = "{lang key='pwstrengthstrong'}";
    jQuery(document).ready(function() {
        jQuery("#inputNewPassword1").keyup(registerFormPasswordStrengthFeedback);
        jQuery(".q4i-reg-pw-toggle").on("click", function() {
            var targetId = jQuery(this).data("target");
            var input = jQuery("#" + targetId);
            if (!input.length) return;
            var isPw = input.attr("type") === "password";
            input.attr("type", isPw ? "text" : "password");
            jQuery(this).find("i").toggleClass("fa-eye fa-eye-slash");
        });
    });
</script>

<!-- register-area -->
<section class="login__area q4i-register-area">
    <div class="container-fluid p-0">
        <div class="row gx-0">
            <div class="col-lg-7 col-md-12">
                <div class="login__form-inner q4i-register-inner">
                    <div class="shape">
                        <img src="{$WEB_ROOT}/templates/{$template}/assets/img/images/login.svg" alt="">
                    </div>
                    <div class="login__form-wrap q4i-register-wrap">
                        <div class="d-flex flex-wrap align-items-center justify-content-between mb-4">
                            <a href="{$WEB_ROOT}/index.php" class="q4i-auth-logo mb-0">
                                <img src="{$WEB_ROOT}/templates/{$template}/assets/img/logo/q4i-logo-color.png" alt="{$companyname}">
                            </a>
                            <div class="d-flex align-items-center" style="gap: 12px;">
                                <a href="{$WEB_ROOT}/index.php" class="q4i-auth-back mb-0">
                                    <i class="fas fa-arrow-left"></i> Home
                                </a>
                                <a href="{$WEB_ROOT}/login.php" class="q4i-auth-pill-link">
                                    <i class="fas fa-sign-in-alt"></i> {lang key='loginbutton'}
                                </a>
                            </div>
                        </div>

                        <h2 class="title mb-2">{lang key='clientregistertitle'}</h2>
                        <p class="text-muted mb-4">Create your {$companyname} account to launch hosting, domains, and instant billing.</p>

                        {if $registrationDisabled}
                            {include file="$template/includes/alert.tpl" type="error" msg="{lang key='registerCreateAccount'}"|cat:' <strong><a href="'|cat:"$WEB_ROOT"|cat:'/cart.php" class="alert-link">'|cat:"{lang key='registerCreateAccountOrder'}"|cat:'</a></strong>'}
                        {/if}

                        {if $errormessage}
                            {include file="$template/includes/alert.tpl" type="error" errorshtml=$errormessage}
                        {/if}

                        {if !$registrationDisabled}
                            <div id="registration" class="q4i-reg-form-shell">
                                <form method="post" class="using-password-strength" action="{$smarty.server.PHP_SELF}" role="form" name="orderfrm" id="frmCheckout">
                                    <input type="hidden" name="register" value="true"/>

                                    <div id="containerNewUserSignup">

                                        {if $linkableProviders}
                                            <div class="q4i-reg-social mb-4">
                                                {include file="$template/includes/linkedaccounts.tpl" linkContext="registration"}
                                            </div>
                                        {/if}

                                        <div class="q4i-reg-section" id="personalInformation">
                                            <div class="q4i-reg-section-head">
                                                <span class="q4i-reg-step">1</span>
                                                <h3>{lang key='orderForm.personalInformation'}</h3>
                                            </div>

                                            <div class="row">
                                                <div class="col-sm-6">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputFirstName" class="field-icon">
                                                            <i class="fas fa-user"></i>
                                                        </label>
                                                        <input type="text" name="firstname" id="inputFirstName" class="field form-control" placeholder="{lang key='orderForm.firstName'}" value="{$clientfirstname}" {if !in_array('firstname', $optionalFields)}required{/if} autofocus>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputLastName" class="field-icon">
                                                            <i class="fas fa-user"></i>
                                                        </label>
                                                        <input type="text" name="lastname" id="inputLastName" class="field form-control" placeholder="{lang key='orderForm.lastName'}" value="{$clientlastname}" {if !in_array('lastname', $optionalFields)}required{/if}>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputEmail" class="field-icon">
                                                            <i class="fas fa-envelope"></i>
                                                        </label>
                                                        <input type="email" name="email" id="inputEmail" class="field form-control" placeholder="{lang key='orderForm.emailAddress'}" value="{$clientemail}">
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="form-group q4i-phone-group">
                                                        <input type="tel" name="phonenumber" id="inputPhone" class="field form-control" placeholder="{lang key='orderForm.phoneNumber'}" value="{$clientphonenumber}">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="q4i-reg-section">
                                            <div class="q4i-reg-section-head">
                                                <span class="q4i-reg-step">2</span>
                                                <h3>{lang key='orderForm.billingAddress'}</h3>
                                            </div>

                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputCompanyName" class="field-icon">
                                                            <i class="fas fa-building"></i>
                                                        </label>
                                                        <input type="text" name="companyname" id="inputCompanyName" class="field form-control" placeholder="{lang key='orderForm.companyName'} ({lang key='orderForm.optional'})" value="{$clientcompanyname}">
                                                    </div>
                                                </div>
                                                <div class="col-sm-12">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputAddress1" class="field-icon">
                                                            <i class="far fa-building"></i>
                                                        </label>
                                                        <input type="text" name="address1" id="inputAddress1" class="field form-control" placeholder="{lang key='orderForm.streetAddress'}" value="{$clientaddress1}" {if !in_array('address1', $optionalFields)}required{/if}>
                                                    </div>
                                                </div>
                                                <div class="col-sm-12">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputAddress2" class="field-icon">
                                                            <i class="fas fa-map-marker-alt"></i>
                                                        </label>
                                                        <input type="text" name="address2" id="inputAddress2" class="field form-control" placeholder="{lang key='orderForm.streetAddress2'}" value="{$clientaddress2}">
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputCity" class="field-icon">
                                                            <i class="fas fa-city"></i>
                                                        </label>
                                                        <input type="text" name="city" id="inputCity" class="field form-control" placeholder="{lang key='orderForm.city'}" value="{$clientcity}" {if !in_array('city', $optionalFields)}required{/if}>
                                                    </div>
                                                </div>
                                                <div class="col-sm-5">
                                                    <div class="form-group prepend-icon">
                                                        <label for="state" class="field-icon" id="inputStateIcon">
                                                            <i class="fas fa-map-signs"></i>
                                                        </label>
                                                        <input type="text" name="state" id="state" class="field form-control" placeholder="{lang key='orderForm.state'}" value="{$clientstate}" {if !in_array('state', $optionalFields)}required{/if}>
                                                    </div>
                                                </div>
                                                <div class="col-sm-3">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputPostcode" class="field-icon">
                                                            <i class="fas fa-mail-bulk"></i>
                                                        </label>
                                                        <input type="text" name="postcode" id="inputPostcode" class="field form-control" placeholder="{lang key='orderForm.postcode'}" value="{$clientpostcode}" {if !in_array('postcode', $optionalFields)}required{/if}>
                                                    </div>
                                                </div>
                                                <div class="col-sm-12">
                                                    <div class="form-group prepend-icon">
                                                        <label for="inputCountry" class="field-icon" id="inputCountryIcon">
                                                            <i class="fas fa-globe"></i>
                                                        </label>
                                                        <select name="country" id="inputCountry" class="field form-control">
                                                            {foreach $clientcountries as $countryCode => $countryName}
                                                                <option value="{$countryCode}"{if (!$clientcountry && $countryCode eq $defaultCountry) || ($countryCode eq $clientcountry)} selected="selected"{/if}>
                                                                    {$countryName}
                                                                </option>
                                                            {/foreach}
                                                        </select>
                                                    </div>
                                                </div>
                                                {if $showTaxIdField}
                                                    <div class="col-sm-12">
                                                        <div class="form-group prepend-icon">
                                                            <label for="inputTaxId" class="field-icon">
                                                                <i class="fas fa-receipt"></i>
                                                            </label>
                                                            <input type="text" name="tax_id" id="inputTaxId" class="field form-control" placeholder="{$taxLabel} ({lang key='orderForm.optional'})" value="{$clientTaxId}">
                                                        </div>
                                                    </div>
                                                {/if}
                                            </div>
                                        </div>

                                        {if $customfields || $currencies || (isset($accountDetailsExtraFields) && !empty($accountDetailsExtraFields))}
                                            <div class="q4i-reg-section">
                                                <div class="q4i-reg-section-head">
                                                    <span class="q4i-reg-step">3</span>
                                                    <h3>{lang key='orderadditionalrequiredinfo'}</h3>
                                                </div>

                                                <div class="row">
                                                    {if $customfields}
                                                        {foreach $customfields as $customfield}
                                                            <div class="col-sm-6">
                                                                <div class="form-group">
                                                                    <label class="q4i-field-label" for="customfield{$customfield.id}">{$customfield.name} {$customfield.required}</label>
                                                                    <div class="control">
                                                                        {$customfield.input}
                                                                        {if $customfield.description}
                                                                            <span class="field-help-text text-muted small">{$customfield.description}</span>
                                                                        {/if}
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        {/foreach}
                                                    {/if}
                                                    {if $currencies}
                                                        <div class="col-sm-6">
                                                            <div class="form-group prepend-icon">
                                                                <label for="inputCurrency" class="field-icon">
                                                                    <i class="far fa-money-bill-alt"></i>
                                                                </label>
                                                                <select id="inputCurrency" name="currency" class="field form-control">
                                                                    {foreach $currencies as $curr}
                                                                        <option value="{$curr.id}"{if !$smarty.post.currency && $curr.default || $smarty.post.currency eq $curr.id } selected{/if}>{$curr.code}</option>
                                                                    {/foreach}
                                                                </select>
                                                            </div>
                                                        </div>
                                                    {/if}
                                                    {if isset($accountDetailsExtraFields) && !empty($accountDetailsExtraFields)}
                                                        {foreach $accountDetailsExtraFields as $field}
                                                            <div class="col-sm-6">
                                                                <div class="form-group q4i-extra-field">
                                                                    {$field.input}
                                                                </div>
                                                            </div>
                                                        {/foreach}
                                                    {/if}
                                                </div>
                                            </div>
                                        {/if}
                                    </div>

                                    <div id="containerNewUserSecurity" {if $remote_auth_prelinked && !$securityquestions } class="w-hidden"{/if}>
                                        <div class="q4i-reg-section">
                                            <div class="q4i-reg-section-head">
                                                <span class="q4i-reg-step">{if $customfields || $currencies || (isset($accountDetailsExtraFields) && !empty($accountDetailsExtraFields))}4{else}3{/if}</span>
                                                <h3>{lang key='orderForm.accountSecurity'}</h3>
                                            </div>

                                            <div id="containerPassword" class="row{if $remote_auth_prelinked && $securityquestions} hidden{/if}">
                                                <div id="passwdFeedback" class="alert alert-info text-center col-sm-12 w-hidden"></div>
                                                <div class="col-sm-6">
                                                    <div class="form-group prepend-icon q4i-pw-wrap">
                                                        <label for="inputNewPassword1" class="field-icon">
                                                            <i class="fas fa-lock"></i>
                                                        </label>
                                                        <input type="password" name="password" id="inputNewPassword1" data-error-threshold="{$pwStrengthErrorThreshold}" data-warning-threshold="{$pwStrengthWarningThreshold}" class="field form-control pw-input" placeholder="{lang key='clientareapassword'}" autocomplete="off"{if $remote_auth_prelinked} value="{$password}"{/if}>
                                                        <button class="q4i-reveal-btn q4i-reg-pw-toggle" data-target="inputNewPassword1" type="button" tabindex="-1" aria-label="Toggle password">
                                                            <i class="fas fa-eye"></i>
                                                        </button>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="form-group prepend-icon q4i-pw-wrap">
                                                        <label for="inputNewPassword2" class="field-icon">
                                                            <i class="fas fa-lock"></i>
                                                        </label>
                                                        <input type="password" name="password2" id="inputNewPassword2" class="field form-control pw-input" placeholder="{lang key='clientareaconfirmpassword'}" autocomplete="off"{if $remote_auth_prelinked} value="{$password}"{/if}>
                                                        <button class="q4i-reveal-btn q4i-reg-pw-toggle" data-target="inputNewPassword2" type="button" tabindex="-1" aria-label="Toggle confirm password">
                                                            <i class="fas fa-eye"></i>
                                                        </button>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6 mb-2 mb-sm-0">
                                                    <button type="button" class="btn q4i-btn-generate generate-password" data-targetfields="inputNewPassword1,inputNewPassword2">
                                                        <i class="fas fa-magic mr-1"></i> {lang key='generatePassword.btnLabel'}
                                                    </button>
                                                </div>
                                                <div class="col-sm-6 d-flex flex-column justify-content-center">
                                                    <div class="password-strength-meter">
                                                        <div class="progress">
                                                            <div class="progress-bar bg-success bg-striped" role="progressbar" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100" id="passwordStrengthMeterBar"></div>
                                                        </div>
                                                        <p class="small text-muted mb-0 mt-1" id="passwordStrengthTextLabel">{lang key='pwstrength'}: {lang key='pwstrengthenter'}</p>
                                                    </div>
                                                </div>
                                            </div>

                                            {if $securityquestions}
                                                <div class="row mt-3">
                                                    <div class="form-group col-sm-6">
                                                        <select name="securityqid" id="inputSecurityQId" class="field form-control">
                                                            <option value="">{lang key='clientareasecurityquestion'}</option>
                                                            {foreach $securityquestions as $question}
                                                                <option value="{$question.id}"{if $question.id eq $securityqid} selected{/if}>
                                                                    {$question.question}
                                                                </option>
                                                            {/foreach}
                                                        </select>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <div class="form-group prepend-icon">
                                                            <label for="inputSecurityQAns" class="field-icon">
                                                                <i class="fas fa-shield-alt"></i>
                                                            </label>
                                                            <input type="password" name="securityqans" id="inputSecurityQAns" class="field form-control" placeholder="{lang key='clientareasecurityanswer'}" autocomplete="off">
                                                        </div>
                                                    </div>
                                                </div>
                                            {/if}
                                        </div>
                                    </div>

                                    {if $showMarketingEmailOptIn}
                                        <div class="q4i-reg-marketing mb-3">
                                            <div class="d-flex align-items-center justify-content-between" style="gap: 14px;">
                                                <div>
                                                    <strong class="d-block" style="font-size: 14px; color: var(--q4i-secondary);">{lang key='emailMarketing.joinOurMailingList'}</strong>
                                                    <span class="text-muted small d-block">{$marketingEmailOptInMessage}</span>
                                                </div>
                                                <div class="flex-shrink-0">
                                                    <input type="checkbox" name="marketingoptin" value="1"{if $marketingEmailOptIn} checked{/if} class="no-icheck toggle-switch-success" data-size="small" data-on-text="{lang key='yes'}" data-off-text="{lang key='no'}">
                                                </div>
                                            </div>
                                        </div>
                                    {/if}

                                    <div class="q4i-auth-captcha my-3">
                                        {include file="$template/includes/captcha.tpl" containerClass=" q4i-login-captcha"}
                                    </div>

                                    {if $accepttos}
                                        <div class="text-center mb-3">
                                            <label class="form-check d-inline-flex align-items-center mb-0" style="gap: 8px; cursor: pointer;">
                                                <input type="checkbox" name="accepttos" class="form-check-input accepttos position-static m-0">
                                                <span style="font-size: 13.5px; color: var(--q4i-text);">{lang key='ordertosagreement'} <a href="{$tosurl}" target="_blank" style="color: var(--q4i-primary); font-weight: 600;">{lang key='ordertos'}</a></span>
                                            </label>
                                        </div>
                                    {/if}

                                    <button class="tg-btn tg-btn-two w-100 justify-content-center{$captcha->getButtonClass($captchaForm)}" type="submit">
                                        <i class="fas fa-user-plus mr-2"></i> {lang key='clientregistertitle'}
                                    </button>
                                </form>
                            </div>
                        {/if}

                        <div class="account__switch mt-4">
                            <p>{lang key='alreadyregistered'} <a href="{$WEB_ROOT}/login.php">{lang key='loginbutton'}</a></p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-5 d-none d-lg-block">
                <div class="q4i-register-visual">
                    <div class="login__img" data-background="{$WEB_ROOT}/templates/{$template}/assets/img/images/login_img.jpg" style="background-image: url('{$WEB_ROOT}/templates/{$template}/assets/img/images/login_img.jpg');"></div>
                    <div class="q4i-register-highlight">
                        <span class="q4i-highlight-pill"><i class="fas fa-bolt"></i> {$companyname} Cloud Platform</span>
                        <h3>Launch in under 60 seconds</h3>
                        <ul>
                            <li><i class="fas fa-check-circle"></i> Instant NVMe SSD provisioning &amp; cPanel access</li>
                            <li><i class="fas fa-check-circle"></i> Multi-currency USD &amp; NGN checkout with RexPay</li>
                            <li><i class="fas fa-check-circle"></i> 24/7 engineering support &amp; daily backups</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- register-area-end -->
