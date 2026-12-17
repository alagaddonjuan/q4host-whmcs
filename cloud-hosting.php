<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Cloud Hosting Infrastructure');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('cloud-hosting.php', 'Cloud Hosting');
$ca->initPage();
$ca->setTemplate('cloud-hosting');
$ca->output();
