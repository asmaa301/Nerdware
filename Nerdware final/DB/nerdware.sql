-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2022 at 12:53 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nerdware`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `id` int(10) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(20) NOT NULL,
  `isadmin` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `category_ID` int(11) NOT NULL,
  `book_ID` int(11) NOT NULL,
  `book_name` varchar(200) NOT NULL,
  `book_img` varchar(200) NOT NULL,
  `book_link` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_ID` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `category_detail` varchar(200) NOT NULL,
  `category_content` varchar(800) NOT NULL,
  `category_image` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_ID`, `category_name`, `category_detail`, `category_content`, `category_image`) VALUES
(1, 'Web design', 'Learn to plan, create and code internet sites and web pages', 'Web programming, also known as web development, is the creation of dynamic web applications. Examples of web applications are social networking sites like Facebook or e-commerce sites like Amazon..', 'webdesign.png'),
(2, 'Data Science', 'Create programming code and combines it with statistical knowledge to create insights from the data', 'Data science is the field of study that combines domain expertise, programming skills, and knowledge of mathematics and statistics to extract meaningful insights from data. Data science practitioners apply machine learning algorithms to numbers, text, images, video, audio, and more to produce artificial intelligence (AI) systems to perform tasks that ordinarily require human intelligence. In turn, these systems generate insights which analysts and business users can translate into tangible business value....', 'data.png'),
(3, 'Mobile applications', 'Create software applications that run on a mobile device', 'Mobile application development is the process of creating software applications that run on a mobile device, and a typical mobile application utilizes a network connection to work with remote computing resources. Hence, the mobile development process involves creating installable software bundles (code, binaries, assets, etc.) , implementing backend services such as data access with an API, and testing the application on target devices..', 'app.png');

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `course_ID` int(11) NOT NULL,
  `course_name` varchar(200) NOT NULL,
  `course_source` varchar(100) NOT NULL,
  `course_img` varchar(50) NOT NULL,
  `course_link` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`course_ID`, `course_name`, `course_source`, `course_img`, `course_link`) VALUES
(1, 'Start here', 'Mohammed Abu-hadhoud ', 'fundimentals.png', 'https://www.youtube.com/watch?v=LWCBg5tb64I&list=PL3X--QIIK-OHgMV2yBz3GLfM5d_5BxOSj'),
(2, 'UI/UX', 'Edrrak', 'uiux.jpg', 'https://www.edraak.org/programs/specialization/uiu'),
(3, 'Wordpress', 'Edrrak', 'wordpress.png', 'https://www.edraak.org/programs/course/wordpress101-vsp-2019/'),
(4, 'Front-end', 'Elzero web school ', 'frontend.png', 'https://elzero.org/tracks/front-end/'),
(5, 'iphone Apps', 'Edraak', 'ios.jpg', 'https://www.edraak.org/programs/course/ip101-vsp-2019/'),
(6, 'Problem Solving', 'Mohammed Abu-hadhoud', 'problemsolve.jpg', 'https://www.youtube.com/playlist?list=PL3X--QIIK-OEUIwbQU79V76RHelBUQKiz'),
(7, 'Android Apps', 'Edraak', 'android.webp', 'https://www.edraak.org/programs/course/ap101-vt1-2020/'),
(8, 'Game development', 'Edraak', 'game.jpg', 'https://www.edraak.org/programs/specialization/unity-v1/');

-- --------------------------------------------------------

--
-- Table structure for table `developers`
--

CREATE TABLE `developers` (
  `dev_id` int(11) NOT NULL,
  `dev_name` varchar(100) NOT NULL,
  `dev_rule` varchar(50) NOT NULL,
  `dev_birth` varchar(100) NOT NULL,
  `dev_intrests` varchar(500) NOT NULL,
  `dev_img` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `developers`
--

INSERT INTO `developers` (`dev_id`, `dev_name`, `dev_rule`, `dev_birth`, `dev_intrests`, `dev_img`) VALUES
(1, 'Asma\'a Shaif', 'Team leader', '30th Nov,2001', '-Front-end developer <br>\r\n-Soon a back-end developer<br>\r\n-Public speaker<br>\r\n-Team leader<br>\r\n-Future professor<br> \r\n-creative idea maker<br>\r\n-Eager to learn', 'asmaa.png'),
(2, 'Olfat Alariqy', 'member', '', '-IT student', 'olfat.png'),
(3, 'Olof Alazani', 'member', '', '-IT student', 'olof.png');

-- --------------------------------------------------------

--
-- Table structure for table `ide`
--

CREATE TABLE `ide` (
  `IDE_id` int(11) NOT NULL,
  `IDE_name` varchar(200) NOT NULL,
  `IDE_img` varchar(200) NOT NULL,
  `IDE_link` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ide`
--

INSERT INTO `ide` (`IDE_id`, `IDE_name`, `IDE_img`, `IDE_link`) VALUES
(1, 'W3schools', 'w3.png', 'https://www.w3schools.com/tryit/'),
(2, 'BETA', 'code.jpg', 'https://www.online-ide.com/'),
(3, 'codepen', 'pen.png', 'https://codepen.io/');

-- --------------------------------------------------------

--
-- Table structure for table `roadmap`
--

CREATE TABLE `roadmap` (
  `category_ID` int(11) NOT NULL,
  `map_id` int(11) NOT NULL,
  `map_name` varchar(200) NOT NULL,
  `map_descr` varchar(500) NOT NULL,
  `map_link` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `roadmap`
--

INSERT INTO `roadmap` (`category_ID`, `map_id`, `map_name`, `map_descr`, `map_link`) VALUES
(3, 1, 'KOTLIN', 'choose a programming language to start ', 'https://www.youtube.com/watch?v=BBWyXo-3JGQ'),
(3, 2, 'cross-platform', 'Build Cross-Platform Native Mobile Apps using Java/Kotlin for iOS, Android, Desktop & Web', 'https://www.youtube.com/watch?v=rl6z7DD2-vg'),
(3, 3, 'user interface', 'Basics of UI Design for Mobile Apps - Artboard Size, Screen Density and Resolution for Beginners', 'https://www.youtube.com/watch?v=viNNYye4qG0'),
(1, 4, 'HTML&CSS', ' Responsive Web Design with HTML & CSS', 'https://www.youtube.com/watch?v=srvUrASNj0s'),
(1, 5, 'Javascript', 'Make your website interactive', 'https://www.youtube.com/watch?v=W6NZfCO5SIk'),
(1, 6, 'PHP & MYSQL', 'Make your website dynamic', 'https://www.youtube.com/watch?v=pWG7ajC_OVo&list=PL4cUxeGkcC9gksOX3Kd9KPo-O68ncT05o'),
(2, 7, 'Machine Learning ', 'Machine Learning for Everybody', 'https://www.youtube.com/watch?v=i_LwzRVP7bg'),
(2, 8, 'Data Visualization', 'Data Visualization Tutorial For Beginners', 'https://www.youtube.com/watch?v=MiiANxRHSv4'),
(2, 9, 'Data Analytic', 'Data Analytics For Beginners', 'https://www.youtube.com/watch?v=CaqJ65CIoMw'),
(1, 10, 'freeCodeCamp', 'UI / UX Design ', 'https://www.youtube.com/watch?v=c9Wg6Cb_YlU'),
(1, 11, 'freeCodeCamp', 'Bootstrap CSS Framework', 'https://www.youtube.com/watch?v=-qfEOE4vtxE'),
(1, 12, 'full stack', 'Full Stack Web Development for Beginners', 'https://www.youtube.com/watch?v=nu_pCVPKzTk');

-- --------------------------------------------------------

--
-- Table structure for table `websites`
--

CREATE TABLE `websites` (
  `category_ID` int(11) NOT NULL,
  `web_id` int(11) NOT NULL,
  `web_name` varchar(200) NOT NULL,
  `web_img` varchar(200) NOT NULL,
  `web_link` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `websites`
--

INSERT INTO `websites` (`category_ID`, `web_id`, `web_name`, `web_img`, `web_link`) VALUES
(1, 1, 'w3schools', 'w3.png', 'https://www.w3schools.com/html/'),
(1, 2, 'Elzero web school', 'elzero.png', 'https://elzero.org/'),
(3, 3, 'Edraak', 'edraak.png', 'https://www.edraak.org/en/'),
(2, 4, 'W3schools<br>\r\nData Science', 'w3.png', 'https://www.w3schools.com/datascience/default.asp'),
(1, 5, 'Mosh', 'mosh.jpg', 'https://www.youtube.com/watch?v=qz0aGYrrlhU');

-- --------------------------------------------------------

--
-- Table structure for table `youtube`
--

CREATE TABLE `youtube` (
  `category_ID` int(11) NOT NULL,
  `youtube_id` int(11) NOT NULL,
  `youtube_name` varchar(200) NOT NULL,
  `youtube_img` varchar(200) NOT NULL,
  `youtube_link` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `youtube`
--

INSERT INTO `youtube` (`category_ID`, `youtube_id`, `youtube_name`, `youtube_img`, `youtube_link`) VALUES
(1, 1, 'Mosh', 'mosh.jpg', 'https://www.youtube.com/@programmingwithmosh'),
(3, 2, 'freeCodeCamp', 'codecamp.jpg', 'https://www.youtube.com/watch?v=fis26HvvDII'),
(2, 3, 'freeCodeCamp', 'codecamp.jpg', 'https://www.youtube.com/watch?v=-ETQ97mXXF0');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`book_ID`),
  ADD KEY `category_ID` (`category_ID`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_ID`);

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`course_ID`);

--
-- Indexes for table `developers`
--
ALTER TABLE `developers`
  ADD PRIMARY KEY (`dev_id`);

--
-- Indexes for table `ide`
--
ALTER TABLE `ide`
  ADD PRIMARY KEY (`IDE_id`);

--
-- Indexes for table `roadmap`
--
ALTER TABLE `roadmap`
  ADD PRIMARY KEY (`map_id`),
  ADD KEY `category_ID` (`category_ID`);

--
-- Indexes for table `websites`
--
ALTER TABLE `websites`
  ADD PRIMARY KEY (`web_id`),
  ADD KEY `category_ID` (`category_ID`);

--
-- Indexes for table `youtube`
--
ALTER TABLE `youtube`
  ADD PRIMARY KEY (`youtube_id`),
  ADD KEY `category_ID` (`category_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account`
--
ALTER TABLE `account`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `book_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `course_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `developers`
--
ALTER TABLE `developers`
  MODIFY `dev_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ide`
--
ALTER TABLE `ide`
  MODIFY `IDE_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `roadmap`
--
ALTER TABLE `roadmap`
  MODIFY `map_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `websites`
--
ALTER TABLE `websites`
  MODIFY `web_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `youtube`
--
ALTER TABLE `youtube`
  MODIFY `youtube_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_ibfk_1` FOREIGN KEY (`category_ID`) REFERENCES `category` (`category_ID`);

--
-- Constraints for table `roadmap`
--
ALTER TABLE `roadmap`
  ADD CONSTRAINT `roadmap_ibfk_1` FOREIGN KEY (`category_ID`) REFERENCES `category` (`category_ID`);

--
-- Constraints for table `websites`
--
ALTER TABLE `websites`
  ADD CONSTRAINT `websites_ibfk_1` FOREIGN KEY (`category_ID`) REFERENCES `category` (`category_ID`);

--
-- Constraints for table `youtube`
--
ALTER TABLE `youtube`
  ADD CONSTRAINT `youtube_ibfk_1` FOREIGN KEY (`category_ID`) REFERENCES `category` (`category_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
