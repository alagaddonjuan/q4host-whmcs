<!-- Q4I Theme Head Assets -->
<link rel="icon" type="image/png" sizes="64x64" href="{$WEB_ROOT}/templates/{$template}/assets/img/favicon.png?v=q4i2">
<link rel="icon" type="image/png" sizes="32x32" href="{$WEB_ROOT}/templates/{$template}/assets/img/favicon-32x32.png?v=q4i2">
<link rel="shortcut icon" type="image/png" href="{$WEB_ROOT}/templates/{$template}/assets/img/favicon.png?v=q4i2">
<link rel="apple-touch-icon" href="{$WEB_ROOT}/templates/{$template}/assets/img/apple-touch-icon.png?v=q4i2">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<!-- WHMCS Core CSS (Bootstrap 4.5.3 + Nexus + FontAwesome 6 Pro) -->
<link href="{assetPath file='all.min.css'}?v={$versionHash}" rel="stylesheet">
<link href="{assetPath file='theme.min.css'}?v={$versionHash}" rel="stylesheet">
<link href="{$WEB_ROOT}/assets/fonts/css/fontawesome.min.css" rel="stylesheet">
<link href="{$WEB_ROOT}/assets/fonts/css/fontawesome-solid.min.css" rel="stylesheet">
<link href="{$WEB_ROOT}/assets/fonts/css/fontawesome-regular.min.css" rel="stylesheet">
<link href="{$WEB_ROOT}/assets/fonts/css/fontawesome-light.min.css" rel="stylesheet">
<link href="{$WEB_ROOT}/assets/fonts/css/fontawesome-brands.min.css" rel="stylesheet">
<link href="{$WEB_ROOT}/assets/fonts/css/fontawesome-duotone.min.css" rel="stylesheet">

<!-- Q4I Theme Vendor & Base CSS -->
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/animate.min.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/magnific-popup.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/swiper-bundle.min.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/slick.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/default-icons.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/default.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/nice-select.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/odometer.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/aos.css">
<link rel="stylesheet" href="{$WEB_ROOT}/templates/{$template}/assets/css/main.css?v={$versionHash}&q=6">

<!-- Q4I Palette & WHMCS Overrides -->
{assetExists file="custom.css"}
<link href="{$__assetPath__}?v={$versionHash}&q=15" rel="stylesheet">
{/assetExists}

<script>
    var csrfToken = '{$token}',
        markdownGuide = '{lang|addslashes key="markdown.title"}',
        locale = '{if !empty($mdeLocale)}{$mdeLocale}{else}en{/if}',
        saved = '{lang|addslashes key="markdown.saved"}',
        saving = '{lang|addslashes key="markdown.saving"}',
        whmcsBaseUrl = "{\WHMCS\Utility\Environment\WebHelper::getBaseUrl()}";
    {if $captcha}{$captcha->getPageJs()}{/if}
</script>
<script src="{assetPath file='scripts.min.js'}?v={$versionHash}"></script>

{if $templatefile == "viewticket" && !$loggedin}
  <meta name="robots" content="noindex" />
{/if}
