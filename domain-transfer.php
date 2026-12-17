<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Domain Name Transfer');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('domains.php', 'Domains');
$ca->addToBreadCrumb('domain-transfer.php', 'Domain Transfer');
$ca->initPage();
$ca->setTemplate('domain-transfer');
$ca->output();
