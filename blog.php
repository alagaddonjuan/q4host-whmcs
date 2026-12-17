<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Hosting Blog & Insights');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('blog.php', 'Hosting Blog');
$ca->initPage();
$ca->setTemplate('blog');
$ca->output();
