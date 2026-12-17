<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Shared Web Hosting');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('shared-hosting.php', 'Shared Hosting');
$ca->initPage();
$ca->setTemplate('shared-hosting');
$ca->output();
