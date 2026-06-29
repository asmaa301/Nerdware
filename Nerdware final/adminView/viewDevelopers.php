
<div >
  <h2>Product Sizes Item</h2>
  <table class="table ">
    <thead>
      <tr>
        <th class="text-center">ID</th>
        <th class="text-center">Name</th>
        <th class="text-center">Rule</th>
        <th class="text-center">Birthdate</th>
        <th class="text-center">Intrests</th>
      </tr>
    </thead>
    <?php
      include_once "../config/dbconnect.php";
      $sql="SELECT * from developers ";
      $result=$conn-> query($sql);
      $count=1;
      if ($result-> num_rows > 0){
        while ($row=$result-> fetch_assoc()) {
    ?>
    <tr>
      <td><?=$count?></td>
      <td><?=$row["dev_name"]?></td>
      <td><?=$row["dev_rule"]?></td>      
      <td><?=$row["dev_birth"]?></td>  
      <td><?=$row["dev_intrests"]?></td> 	  
      <td><button class="btn btn-danger" style="height:40px"  onclick="variationDelete('<?=$row['dev_id']?>')">Delete</button></td>
      </tr>
      <?php
            $count=$count+1;
          }
        }
      ?>
  </table>

  <!-- Trigger the modal with a button -->
  
    </div>

   