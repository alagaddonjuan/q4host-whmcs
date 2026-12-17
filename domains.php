<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Domain Name Search & Registration');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('domains.php', 'Domains');
$ca->initPage();
$ca->setTemplate('domains');
$ca->output();
