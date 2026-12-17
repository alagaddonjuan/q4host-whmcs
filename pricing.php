<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Plans & Pricing');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('pricing.php', 'Plans & Pricing');
$ca->initPage();
$ca->setTemplate('pricing');
$ca->output();
