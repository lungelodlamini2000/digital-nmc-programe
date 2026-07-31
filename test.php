<?php
require 'c:/xampp/htdocs/nmc_subsidy_system/includes/db_connect.php';
$c=getConnection();
$r=$c->query('SELECT * FROM agro_dealers WHERE id=6');
print_r($r->fetch_assoc());
