<?php
require 'includes/config.php';
include('includes/detailheader.php');
?>
    <!-- ***** Welcome Area Start ***** -->
    <div class="welcome-area" id="welcome">

        <!-- ***** Header Text Start ***** -->
        <div class="header-text">
            <div class="container">
                <div class="row">
	<?php
	if(isset($_GET["id"])){
	$sql="SELECT * FROM category where category_ID='".$_GET["id"]."'";
	$result=mysqli_query($link,$sql);
	if(mysqli_num_rows($result)>0){
	while($row=mysqli_fetch_assoc($result)){
	?>
	                    <div class="offset-xl-3 col-xl-6 offset-lg-2 col-lg-8 col-md-12 col-sm-12">
                        <h1><strong><?PHP echo $row["category_name"];?></strong><br></h1>
                        <p><?PHP echo $row["category_content"];?></p>
                        <a href="index.php" class="main-button-slider">Back to category</a>
                    </div>
	
	<?PHP
	}
	}
	}
	?>
	         </div>
            </div>
        </div>
    </div>
    <!-- ***** Welcome Area End ***** -->


    <!-- ***** Road map Start ***** -->
    <section class="mini" id="work-process">
        <div class="mini-content">
            <div class="container">
               

                <!-- ***** Mini Box Start ***** -->
                <div class="row">
				
	<?php
	if(isset($_GET["id"])){
	$sql="SELECT * FROM roadmap where category_ID='".$_GET["id"]."'";
	$result=mysqli_query($link,$sql);
	if(mysqli_num_rows($result)>0){
	while($row=mysqli_fetch_assoc($result)){
	?>
                    <div class="col-lg-2 col-md-3 col-sm-6 col-6">
                        <a href="<?php echo $row["map_link"];?>" class="mini-box">
                            <i><img src="image/work-process-item-01.png" alt=""></i>
                            <strong><?php echo $row["map_name"];?></strong>
                            <span>G<?php echo $row["map_descr"];?></span>
                        </a>
                    </div>
<?PHP
	}
	}
	}
	?>
                </div>
                <!-- ***** Mini Box End ***** -->
            </div>
        </div>
    </section>
    <!-- ***** Road map End ***** -->



    <!-- ***** references Start ***** -->
    <section class="section colored" id="pricing-plans">
        <div class="container">
            <!-- ***** Section Title Start ***** -->
            <div class="row">
                <div class="col-lg-12">
                    <div class="center-heading">
                        <h2 class="section-title">Best references</h2>
                    </div>
                </div>
            </div>
            

            <div class="row">
                <!-- ***** references  Start ***** -->
                <div class="col-lg-4 col-md-6 col-sm-12" data-scroll-reveal="enter bottom move 50px over 0.6s after 0.2s">
                    	<?php
	if(isset($_GET["id"])){
	$sql="SELECT * FROM websites where category_ID='".$_GET["id"]."'";
	$result=mysqli_query($link,$sql);
	if(mysqli_num_rows($result)>0){
	while($row=mysqli_fetch_assoc($result)){
	?>
					<div class="pricing-item">
					
                        <div class="pricing-header">
                            <h3 class="pricing-title"><?php echo $row["web_name"];?></h3>
                        </div>
                        <div class="pricing-body">
                            <div class="price-wrapper">
                                <span class="currency"><?php echo $row["web_name"];?></span>

                            </div>

                        </div>
                        <div class="pricing-footer">
                            <a href="<?php echo $row["web_link"];?>" class="main-button">start now</a>
                        </div>
                    </div>
					<?PHP
	}
	
	
	}
	}
	
	
	?>
                </div>


            </div>
        </div>
    </section>
    <!-- ***** references End ***** -->
<?php
include('includes/detailfooter.php');
?>