<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Zero-Downtime Website Migration');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('website-migration.php', 'Website Migration');
$ca->initPage();
$ca->setTemplate('website-migration');
$ca->output();
