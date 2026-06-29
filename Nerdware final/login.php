<?php 
      require 'includes/config.php';
      include('includes/headerform.php');
      include('includes/navbar.php');
	  ?>
	  <?php
	  if(isset($_POST["submit"])){
	  $usernameEmail=$_POST["usernameemail"];
	  $password=$_POST["password"];
	  $result=mysqli_query($link,"SELECT * FROM account WHERE username='$usernameEmail' OR email='$usernameEmail'");
	  $row=mysqli_fetch_assoc($result);
	  if(mysqli_num_rows($result)>0){
	  if($password==$row["password"]){
	  $_SESSION["login"]=true;
	  $_SESSION["id"]=$row["id"];
	  if($row["isadmin"]=="1"){
	  header("location:Dashboard.php");
	  }
	  else{
	  header("location:index.php");
	  }
	  }
	  else{
	  echo
      "<script> alter('Wrong password');</script>";
	  }
	  }
	  else
	  {
	  echo
      "<script> alter('User not found');</script>";
	  }
	  }
	  
	  
	  ?>
    <div class="login-dark">
        <form method="post">
            <h2 class="sr-only">Login Form</h2>
            <div class="illustration"><i class="icon ion-ios-locked-outline"></i></div>
            
            <div class="form-group"><input class="form-control" type="text" name="usernameemail" placeholder="Username or Email"></div>
    
            <div class="form-group"><input class="form-control" type="password" name="password" placeholder="Password"></div>
            <div class="form-group"><button class="btn btn-primary btn-block" type="submit" name="submit">Log In</button></div><a href="register.php" class="forgot">Already have an account?</a></form>
    </div>
<?php include('includes/footerform.php');?>