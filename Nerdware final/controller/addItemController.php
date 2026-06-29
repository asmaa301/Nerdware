<?php
    include_once "../config/dbconnect.php";
    
    if(isset($_POST['upload']))
    {
       
        $MapName = $_POST['map_name'];
        $descr= $_POST['map_descr'];
        $maplink = $_POST['map_link'];
        $category = $_POST['category_ID'];
       

         $insert = mysqli_query($conn,"INSERT INTO product
         (map_name,map_descr,map_link,category_id) 
         VALUES ('$MapName','$descr','$maplink','$category')");
 
         if(!$insert)
         {
             echo mysqli_error($conn);
         }
         else
         {
             echo "Records added successfully.";
         }
     
    }
        
?>