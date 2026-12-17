{include file="orderforms/q4i/common.tpl"}

<div id="order-standard_cart">
    <div class="row">
        <div class="cart-sidebar q4i-cart-sidebar">
            {include file="orderforms/q4i/sidebar-categories.tpl"}
        </div>

        <div class="cart-body q4i-cart-body">
            <div class="header-lined">
                <h1>{$LANG.transferdomain}</h1>
                <p>{lang key='orderForm.transferExtend'}*</p>
            </div>

            {include file="orderforms/q4i/sidebar-categories-collapsed.tpl"}

            <form method="post" action="{$WEB_ROOT}/cart.php" id="frmDomainTransfer">
                <input type="hidden" name="a" value="addDomainTransfer">

                <div class="row justify-content-center">
                    <div class="col-lg-9">
                        <div class="card shadow-sm">
                            <div class="card-header">
                                <h3 class="card-title h5 mb-0">{lang key='orderForm.singleTransfer'}</h3>
                            </div>
                            <div class="card-body p-4">
                                <div class="form-group mb-3">
                                    <label for="inputTransferDomain" class="font-weight-semibold">{lang key='domainname'}</label>
                                    <input type="text" class="form-control" name="domain" id="inputTransferDomain" value="{$lookupTerm}" placeholder="{lang key='yourdomainplaceholder'}.{lang key='yourtldplaceholder'}" data-toggle="tooltip" data-placement="left" data-trigger="manual" title="{lang key='orderForm.enterDomain'}" />
                                </div>
                                <div class="form-group mb-3">
                                    <label for="inputAuthCode" class="font-weight-semibold d-flex justify-content-between align-items-center" style="width:100%;">
                                        <span>{lang key='orderForm.authCode'}</span>
                                        <a data-toggle="tooltip" data-placement="left" title="{lang key='orderForm.authCodeTooltip'}" class="text-primary small"><i class="fas fa-question-circle"></i> {lang key='orderForm.help'}</a>
                                    </label>
                                    <input type="text" class="form-control" name="epp" id="inputAuthCode" placeholder="{lang key='orderForm.authCodePlaceholder'}" data-toggle="tooltip" data-placement="left" data-trigger="manual" title="{lang key='orderForm.required'}" />
                                </div>
                                <div id="transferUnavailable" class="alert alert-warning slim-alert text-center w-hidden"></div>
                                {if $captcha->isEnabled() && !$captcha->recaptcha->isEnabled()}
                                    <div class="captcha-container" id="captchaContainer">
                                        <div class="default-captcha">
                                            <p>{lang key="cartSimpleCaptcha"}</p>
                                            <div>
                                                <img id="inputCaptchaImage" src="{$systemurl}includes/verifyimage.php" />
                                                <input id="inputCaptcha" type="text" name="code" maxlength="6" class="form-control input-sm" data-toggle="tooltip" data-placement="right" data-trigger="manual" title="{lang key='orderForm.required'}" />
                                            </div>
                                        </div>
                                    </div>
                                {elseif $captcha->isEnabled() && $captcha->recaptcha->isEnabled() && !$captcha->recaptcha->isInvisible()}
                                    <div class="text-center">
                                        <div class="form-group recaptcha-container" id="captchaContainer"></div>
                                    </div>
                                {/if}
                            </div>

                            <div class="card-footer d-flex justify-content-between align-items-center">
                                <span class="text-muted small">* {lang key='orderForm.extendExclusions'}</span>
                                <button type="submit" id="btnTransferDomain" class="btn btn-primary btn-transfer{$captcha->getButtonClass($captchaForm)}">
                                    <span class="loader w-hidden" id="addTransferLoader">
                                        <i class="fas fa-fw fa-spinner fa-spin"></i>
                                    </span>
                                    <span id="addToCart">{lang key="orderForm.addToCart"}</span>
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>
