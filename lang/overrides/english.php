<?php
/**
 * WHMCS English Language Override - Q4I Theme Extensions
 */

if (!defined("WHMCS")) {
    die("This file cannot be accessed directly");
}

$q4iThemeLib = dirname(__DIR__, 2) . '/modules/addons/q4i_ai/lib/Q4iThemeLang.php';
if (is_file($q4iThemeLib)) {
    require_once $q4iThemeLib;
    if (class_exists('\Q4I\AiSuite\Q4iThemeLang')) {
        $_LANG['q4iTheme'] = \Q4I\AiSuite\Q4iThemeLang::getDefaults();
    }
}
