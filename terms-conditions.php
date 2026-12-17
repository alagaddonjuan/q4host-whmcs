<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Terms and Conditions');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('terms-conditions.php', 'Terms and Conditions');
$ca->initPage();
$ca->setTemplate('terms-conditions');
$ca->output();
