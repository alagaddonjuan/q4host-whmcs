<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Web Hosting Plans');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('web-hosting.php', 'Web Hosting');
$ca->initPage();
$ca->setTemplate('web-hosting');
$ca->output();
