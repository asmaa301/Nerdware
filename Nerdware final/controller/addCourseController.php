<?php
    include_once "../config/dbconnect.php";
    
    if(isset($_POST['upload']))
    {
       
        $cname = $_POST['course_name'];
		$csource = $_POST['course_source'];
		$clink = $_POST['course_link'];
       
         $insert = mysqli_query($conn,"INSERT INTO course
         (course_name,course_source,course_link)   VALUES ('$cname','$csource','$clink')");
 
         if(!$insert)
         {
             echo mysqli_error($conn);
             header("Location: ../index.php?size=error");
         }
         else
         {
             echo "Records added successfully.";
             header("Location: ../index.php?size=success");
         }
     
    }
        
?>