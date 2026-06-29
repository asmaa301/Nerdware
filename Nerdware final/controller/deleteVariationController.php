<?php

    include_once "../config/dbconnect.php";
    
    $id=$_POST['record'];
    $query="DELETE FROM developers where dev_id='$id'";

    $data=mysqli_query($conn,$query);

    if($data){
        echo"Developer Deleted";
    }
    else{
        echo"Not able to delete";
    }
    
?>