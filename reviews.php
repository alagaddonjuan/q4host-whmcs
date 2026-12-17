<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$ca->setPageTitle('Client Reviews & Testimonials');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('reviews.php', 'Client Reviews');
$ca->initPage();
$ca->setTemplate('reviews');
$ca->output();
