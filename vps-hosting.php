<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Managed VPS Hosting');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('vps-hosting.php', 'VPS Hosting');
$ca->initPage();
$ca->setTemplate('vps-hosting');
$ca->output();
