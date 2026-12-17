<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$ca = new WHMCS\ClientArea();
$postSlug = isset($_GET['post']) ? preg_replace('/[^a-z0-9\-]/i', '', $_GET['post']) : 'securing-your-site';
$ca->setPageTitle('Securing Your Site: SSL, Backups & Hosting Essentials');
$ca->addToBreadCrumb('index.php', Lang::trans('globalsystemname'));
$ca->addToBreadCrumb('blog.php', 'Hosting Blog');
$ca->addToBreadCrumb('blog-details.php', 'Article');
$ca->initPage();
$ca->assign('postSlug', $postSlug);
$ca->setTemplate('blog-details');
$ca->output();
