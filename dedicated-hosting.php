<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Dedicated Server Hosting');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('dedicated-hosting.php', 'Dedicated Hosting');
$ca->initPage();
$ca->setTemplate('dedicated-hosting');
$ca->output();
