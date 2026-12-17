<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Managed WordPress Hosting');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('wordpress-hosting.php', 'WordPress Hosting');
$ca->initPage();
$ca->setTemplate('wordpress-hosting');
$ca->output();
