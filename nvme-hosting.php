<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('High-Speed NVMe Hosting');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('nvme-hosting.php', 'NVMe Hosting');
$ca->initPage();
$ca->setTemplate('nvme-hosting');
$ca->output();
