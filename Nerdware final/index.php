<?php
require 'includes/config.php';
include('includes/header.php');
?>

<!-- home section starts  -->

<section class="home" id="home">

    <div class="content">
        <h3>Here where    <span>Nerds</span> start..!</h3>
        <p>learn more about programming,web design,and much more....</p>
        <a href="#categories" class="btn">start learning</a>
    </div>
    <div class="home_img">
        <img src="image/logolamp.png">
    </div>

</section>

<!-- home section ends -->

<!-- catigories section starts  -->

<section class="catigores" id="catigores">

    <h1 class="heading"> Top <span>catigores</span> </h1>

    <div class="box-container">
	<?php
	$sql="SELECT * FROM `category` ";
	$result=mysqli_query($link,$sql);
	if(mysqli_num_rows($result)>0){
	while($row=mysqli_fetch_assoc($result)){
	?>
	        <div class="box">
            <img src="image/<?php echo $row["category_image"];?> alt="">
            <h3><?php echo $row["category_name"];?></h3>
            <p> <?php echo $row["category_detail"];?></p>
            <a href="detail.php?id=<?php echo $row["category_ID"];?>" class="btn">read more</a>
        </div>
	
	<?php
	}
	
	}
	
	
	?>
    </div>

</section>

<!-- catigores section ends -->

<!-- courses section starts  -->

<section class="courses" id="courses">

    <h1 class="heading"> Top <span>courses</span> </h1>

    <div class="swiper courses-slider">

        <div class="swiper-wrapper">

<?php
	$sql="SELECT * FROM `course` ";
	$result=mysqli_query($link,$sql);
	if(mysqli_num_rows($result)>0){
	while($row=mysqli_fetch_assoc($result)){
?>
            <div class="swiper-slide box">
                <img src="image/<?php echo $row["course_img"];?>" alt="">
                <h3><?php echo $row["course_name"];?></h3>
                <div class="price"> <?php echo $row["course_source"];?> </div>
                <div class="stars">
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star-half-alt"></i>
                </div>
                <a href="<?php echo $row["course_link"];?>" class="btn" target="_blank">view course</a>
            </div>
				<?php
	                  }
	
	                  }
	
	
	                ?>
        </div>
    </div>
</section>

<!-- courses section ends -->

<!--References section starts  -->

<section class="References " id="References">

    <h1 class="heading"> All <span>References </span> </h1>

    <div class="box-container">

        <div class="box">
            <img src="image/book.png" alt="">
            <h3>Books</h3>
            <p>More than 100 book</p>
            <a href="#" class="btn">Read now</a>
        </div>

        <div class="box">
            <img src="image/video.png" alt="">
            <h3>Youtube</h3>
            <p>Educational,powerful, and amazing channel </p>
            <a href="#" class="btn">Watch now</a>
        </div>

        <div class="box">
            <img src="image/website.png" alt="">
            <h3>Websites</h3>
            <p>All you need in one place</p>
            <a href="#" class="btn">Visite now</a>
        </div>

        <div class="box">
            <img src="image/Social media-bro.png" alt="">
            <h3>IDE /Compilers</h3>
            <p>work on your project online</p>
            <a href="#" class="btn">work now</a>
        </div>

    </div>

</section>

<!-- categories section ends -->

<!-- Devolopers section starts  -->

<section class="Developers" id="Developers">

    <h1 class="heading"> About <span>Developers</span> </h1>

    <div class="box-container">
	<?php
	$sql="SELECT * FROM `Developers` ";
	$result=mysqli_query($link,$sql);
	if(mysqli_num_rows($result)>0){
	while($row=mysqli_fetch_assoc($result)){
	?>

        <div class="box">
            <img src="image/<?php echo $row["dev_img"];?>" alt="">
            <div class="content">
                <div class="icons">
                <a href="#"> <i class="fas fa-user"></i> <?php echo $row["dev_rule"];?></a>
                <a href="#"> <i class="fas fa-calendar"></i><?php echo $row["dev_birth"];?></a>
                </div>
                <h3><?php echo $row["dev_name"];?></h3>
                <p> <?php echo $row["dev_intrests"];?><br></p>
                <a href = "mailto: asmaa.shaif05@gmail.com" class="btn">Email me</a>
            </div>
        </div>
						<?php
	                  }
	
	                  }
	
	
	                ?>
    </div>

</section>

<!-- blogs section ends -->
<?php
include('includes/footer.php');

?>
