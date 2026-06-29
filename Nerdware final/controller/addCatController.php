<?php
    include_once "../config/dbconnect.php";
    
    if(isset($_POST['upload']))
    {
       
        $catname = $_POST['c_name'];
		$catdetail = $_POST['d_name'];
		$catcontent = $_POST['co_name'];
       
         $insert = mysqli_query($conn,"INSERT INTO category
         (category_name,category_detail,category_content) 
         VALUES ('$catname','$catdetail','$catcontent')");
 
         if(!$insert)
         {
             echo mysqli_error($conn);
             header("Location: ../dashboard.php?category=error");
         }
         else
         {
             echo "Records added successfully.";
             header("Location: ../dashboard.php?category=success");
         }
     
    }
        
?>