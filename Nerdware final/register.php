<?php 
      require 'includes/config.php';
      include('includes/headerform.php');
      include('includes/navbar.php');
	  ?>
<?php
if(isset($_POST["submit"])){
$username=$_POST["username"];
$email=$_POST["email"];
$password=$_POST["password"];
$conf_password=$_POST["conf-password"];
$duplicate=mysqli_query($link,"SELECT * FROM account
                               WHERE username='$username' OR email='$email'");

if(mysqli_num_rows($duplicate)>0){
echo
 "<script> alter('Username or Email has already taken');</script>";
 }
else{
if($password==$conf_password){
$sql="INSERT INTO account VALUES('','$username','$email','$password')";
mysqli_query($link,$sql);
echo 
"<script> alter('Your information have been inserted');</script>";
}
else{
echo
 "<script> alter('Password dosen't match');</script>";
}
}
}
?>
    <div class="login-dark">
        <form action="" method="post">
            <h2 class="sr-only">Registration</h2>
            <div class="illustration"><i class="icon ion-ios-locked-outline"></i></div>
            <div class="form-group"><input class="form-control" type="text" name="username" required placeholder="Username"></div>
            <div class="form-group"><input class="form-control" type="email" name="email" required placeholder="Email"></div>
            <div class="form-group"><input class="form-control" type="password" name="password" required placeholder="Password"></div>
            <div class="form-group"><input class="form-control" type="password" name="conf-password" placeholder="Confirm Password"></div>
            <div class="form-group"><button class="btn btn-primary btn-block" type="submit" name="submit">Register now!</button></div>
<?php include('includes/footerform.php');?>