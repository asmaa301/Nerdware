<?php 

//settings for the xampp
define('DB_SERVER','localhost');
define('DB_USERNAME','root');
define('DB_PASSWORD','');
define('DB_NAME','Nerdware');
///conect to DB
$link=mysqli_connect(DB_SERVER,DB_USERNAME,DB_PASSWORD,DB_NAME);

//CHECK WHETHR CONNECTED OR NOT
if($link===false)
{
	die("ERROR:Couldn't connect." .mysqli_connect_error() );
}














?>