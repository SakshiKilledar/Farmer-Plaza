-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 28, 2023 at 06:19 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `farmer_plaza_kit`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `password` varchar(100) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `email`, `name`, `mobile`, `password`, `status`) VALUES
(1, 'admin', 'shdinde@gmail.com', 'Admin User', '8888888896', '21232f297a57a5a743894a0e4a801fc3', '1'),
(4, 'shailesh', 'shdinde11@gmail.com', 'Shailesh Dinde', '2000000002', '7ed08d2383bb39dbeed97fa581d9cbeb', '0'),
(5, 'mukta', 'muktag2708@gmail.com', 'Mukta Gurav', '2000000007', 'd89382f8776404d4a8292ec047fc7e7e', '1'),
(6, 'aditi', 'aditidhanawade212@gmail.com', 'Aditi', '2000000001', '2b197829d548512d1d4b8bd5c773d6c3', '1'),
(9, 'shaileshd', 'shdinde+01@gmail.com', 'demo', '8888555888', '14c1e62f9492229d271cdacb7efc05eb', '1');

-- --------------------------------------------------------

--
-- Table structure for table `agency`
--

CREATE TABLE `agency` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `registration` varchar(200) NOT NULL,
  `details` text NOT NULL,
  `address` text NOT NULL,
  `cantactnumber` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `spoc` varchar(100) NOT NULL,
  `password` varchar(50) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `agency`
--

INSERT INTO `agency` (`id`, `name`, `registration`, `details`, `address`, `cantactnumber`, `email`, `spoc`, `password`, `status`) VALUES
(2, 'Shailesh Foundation', '125488SHD', 'Working in seed and fertilizer invention', 'Sane Guruji Kolhapur', '2000000003', 'shdinde@gmail.com', 'Shailesh Dinde', '7f125dd8c17fc02ab20338fbcf27abfe', '1');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `notificationid` int(11) NOT NULL,
  `details` text NOT NULL,
  `farmerid` int(11) NOT NULL,
  `status` varchar(10) NOT NULL,
  `date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custmer`
--

CREATE TABLE `custmer` (
  `id` int(11) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `mname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` text NOT NULL,
  `district` varchar(50) NOT NULL,
  `pincode` varchar(10) NOT NULL,
  `state` varchar(50) NOT NULL,
  `photo` varchar(50) NOT NULL,
  `status` varchar(10) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `custmer`
--

INSERT INTO `custmer` (`id`, `fname`, `mname`, `lname`, `mobile`, `email`, `address`, `district`, `pincode`, `state`, `photo`, `status`, `password`) VALUES
(1, 'Shailesh', 'Hari', 'Dinde', '8888777756', 'shdinde1@gmail.com', 'Kolhapur', 'Kolhapur', '416012', 'Maharashtra', '1.png', '1', '7f125dd8c17fc02ab20338fbcf27abfe'),
(2, 'Shailesh', 'H', 'Dinde', '2000000003', 'shdinde@gmail.com', 'Kolhapur', 'Kolhapur', '416012', 'Madhya Pradesh', '1.png', '1', '7f125dd8c17fc02ab20338fbcf27abfe');

-- --------------------------------------------------------

--
-- Table structure for table `device`
--

CREATE TABLE `device` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `details` text NOT NULL,
  `serial` varchar(20) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `device`
--

INSERT INTO `device` (`id`, `name`, `details`, `serial`, `status`) VALUES
(1, 'Device1', 'IoT Smart Green House', '12345678', 'Active'),
(2, 'Device2', 'IoT device for Green House', 'ABCD4578', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `farmer`
--

CREATE TABLE `farmer` (
  `id` int(11) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `mname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `address` text NOT NULL,
  `state` varchar(50) NOT NULL,
  `district` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `photo` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `farmer`
--

INSERT INTO `farmer` (`id`, `fname`, `mname`, `lname`, `mobile`, `address`, `state`, `district`, `email`, `photo`, `password`, `status`) VALUES
(1, 'Shailesh', 'Hari', 'Dinde', '8888777754', 'Sane Guruji, Kolhapur', 'Maharashtra', 'Kolhapur', 'shdinde1@gmail.com', '1.png', '3691308f2a4c2f6983f2880d32e29c84', '1'),
(2, 'Shailesh', 'H', 'Dinde', '2000000002', 'Kolhapur', 'Bihar', 'Kolhapur', 'shdinde@gmail.com', '1.png', '7f125dd8c17fc02ab20338fbcf27abfe', '1');

-- --------------------------------------------------------

--
-- Table structure for table `mapping`
--

CREATE TABLE `mapping` (
  `id` int(11) NOT NULL,
  `deviceid` int(11) NOT NULL,
  `farmerid` int(11) NOT NULL,
  `startdate` date NOT NULL,
  `status` varchar(10) NOT NULL,
  `bulb` varchar(10) NOT NULL,
  `fan` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

CREATE TABLE `notification` (
  `id` int(11) NOT NULL,
  `agencyid` int(11) NOT NULL,
  `title` text NOT NULL,
  `details` longtext NOT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `summary` text NOT NULL,
  `date` date NOT NULL,
  `validupto` date DEFAULT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notification`
--

INSERT INTO `notification` (`id`, `agencyid`, `title`, `details`, `photo`, `summary`, `date`, `validupto`, `status`) VALUES
(2, 2, 'Demo', 'a\r\n	b\r\n	c\r\n	d', NULL, 'demo', '2021-11-27', '2023-12-11', '1'),
(3, 2, 'aa', '1\n	2\n	3\n	4', NULL, 'aa', '2021-11-28', '2023-12-11', '1'),
(6, 2, 'abc', '<table border=\"1\" cellpadding=\"1\" cellspacing=\"1\" style=\"width:500px\">\n	<tbody>\n		<tr>\n			<td>a</td>\n			<td>a</td>\n		</tr>\n		<tr>\n			<td>a</td>\n			<td>a</td>\n		</tr>\n		<tr>\n			<td>a</td>\n			<td>a</td>\n		</tr>\n	</tbody>\n</table>\n\n<p><img alt=\"demo\" src=\"https://www.kitcoek.in/agnis_upload/slider/kit-college-of-engineering-kolhapur-64.jpg\" style=\"float:left; height:100px; width:256px\" /></p>\n', NULL, 'abc', '2023-03-28', '2024-04-29', '1'),
(8, 2, 'Demo title', '<ul>\n	<li>\n	<h2>a</h2>\n	</li>\n	<li>\n	<h2>e</h2>\n	</li>\n	<li>\n	<h2>c</h2>\n	</li>\n	<li>\n	<h2>d</h2>\n	</li>\n</ul>\n\n<h1><big><em><strong>This is text</strong></em></big></h1>\n\n<p><big><em><strong><img alt=\"srti\" src=\"http://www.seti.edu.in/uploads/home_photos/steping.JPG\" style=\"float:left; height:200px; width:352px\" /></strong></em></big></p>\n', NULL, 'Summary of blog is provided here', '2021-11-29', '2024-05-20', '1');

-- --------------------------------------------------------

--
-- Table structure for table `orderdetails`
--

CREATE TABLE `orderdetails` (
  `id` int(11) NOT NULL,
  `productid` int(11) NOT NULL,
  `custmerid` int(11) NOT NULL,
  `farmerid` int(11) NOT NULL,
  `amount` double NOT NULL,
  `date` datetime NOT NULL,
  `status` varchar(20) NOT NULL,
  `quantity` double NOT NULL,
  `rate` double NOT NULL,
  `farmerfeedback` float DEFAULT NULL,
  `farmercomment` text DEFAULT NULL,
  `custmerfeedback` float DEFAULT NULL,
  `custmercomment` text DEFAULT NULL,
  `farmerdate` datetime DEFAULT NULL,
  `custmerdate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderdetails`
--

INSERT INTO `orderdetails` (`id`, `productid`, `custmerid`, `farmerid`, `amount`, `date`, `status`, `quantity`, `rate`, `farmerfeedback`, `farmercomment`, `custmerfeedback`, `custmercomment`, `farmerdate`, `custmerdate`) VALUES
(1, 11, 2, 2, 100, '2022-03-27 00:00:00', 'Cancel', 10, 10, 1, 'Good', NULL, NULL, '2022-03-31 23:23:23', NULL),
(2, 11, 2, 2, 100, '2022-03-27 23:32:35', 'Cancel', 10, 10, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 11, 2, 2, 50, '2022-03-31 23:46:34', 'Cancel', 5, 10, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 11, 2, 2, 50, '2022-04-01 00:49:05', 'Cancel', 5, 10, NULL, NULL, NULL, NULL, NULL, NULL),
(5, 11, 2, 2, 50, '2022-04-01 00:50:14', 'Received', 5, 10, 2, 'Good', 5, 'Good Product', '2022-04-01 00:59:22', '2022-04-01 00:59:42'),
(6, 11, 2, 2, 100, '2022-04-04 11:39:13', 'Received', 10, 10, 4, 'abc', 5, 'good   product', '2022-04-04 11:43:57', '2022-04-04 11:43:13');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `details` text NOT NULL,
  `photo` varchar(50) DEFAULT NULL,
  `farmerid` int(11) NOT NULL,
  `rate` double NOT NULL,
  `pertype` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `validupto` date DEFAULT NULL,
  `quantity` double NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `name`, `details`, `photo`, `farmerid`, `rate`, `pertype`, `date`, `validupto`, `quantity`, `status`) VALUES
(1, 'demo', 'demo\r\nas', '', 1, 20, 'KG', '2021-12-06', '2021-12-31', 500, '1'),
(2, 'p1', 'p', '', 1, 100, 'Liter', '2021-12-06', '2021-12-21', 16, '1'),
(9, 'abc', 'a\r\nb', '', 2, 15, 'KG', '2023-10-20', '2023-10-27', 2000, '1'),
(10, 'a', 'a', '212-12-2021 00-09-35.jpg', 2, 0.1, 'KG', '2021-12-12', '2021-12-24', 1, '1'),
(11, 'Demo', 'Demo', '227-03-2022 22-26-14.png', 2, 10, 'KG', '2022-03-27', '2022-04-07', 1000, '1');

-- --------------------------------------------------------

--
-- Table structure for table `sensordata`
--

CREATE TABLE `sensordata` (
  `id` int(11) NOT NULL,
  `farmerid` int(11) NOT NULL,
  `deviceid` int(11) NOT NULL,
  `temp` float NOT NULL,
  `humidity` float NOT NULL,
  `mq135` float NOT NULL,
  `ldr` float NOT NULL,
  `soil1` float NOT NULL,
  `waterlevel` float NOT NULL,
  `mq2` float NOT NULL,
  `status` varchar(10) NOT NULL,
  `datetime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sensordata`
--

INSERT INTO `sensordata` (`id`, `farmerid`, `deviceid`, `temp`, `humidity`, `mq135`, `ldr`, `soil1`, `waterlevel`, `mq2`, `status`, `datetime`) VALUES
(1, 2, 2, 35, 65, 1140, 2300, 1452, 1890, 4201, '1', '2022-04-05 00:11:53'),
(2, 2, 2, 35, 65, 1140, 2300, 1452, 1890, 4201, '1', '2022-04-05 00:12:53'),
(3, 2, 2, 35, 65, 1140, 2300, 1452, 1890, 4201, '1', '2022-04-05 00:13:53'),
(4, 2, 2, 35, 65, 1140, 2300, 1452, 1890, 4201, '1', '2022-04-05 00:14:53'),
(5, 2, 2, 35, 65, 1140, 2300, 1452, 1890, 4201, '1', '2022-04-05 00:15:53'),
(6, 2, 2, 35, 65, 1140, 2300, 1452, 1890, 4201, '1', '2022-04-05 00:16:53'),
(7, 2, 2, 35, 65, 1140, 2300, 1452, 1890, 4201, '1', '2022-04-05 00:17:53'),
(8, 2, 2, 35, 65, 1140, 2300, 1452, 1890, 4201, '1', '2022-04-05 00:18:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`,`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `agency`
--
ALTER TABLE `agency`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `registration` (`registration`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custmer`
--
ALTER TABLE `custmer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `device`
--
ALTER TABLE `device`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `serial` (`serial`);

--
-- Indexes for table `farmer`
--
ALTER TABLE `farmer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mobile` (`mobile`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `mapping`
--
ALTER TABLE `mapping`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sensordata`
--
ALTER TABLE `sensordata`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `agency`
--
ALTER TABLE `agency`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custmer`
--
ALTER TABLE `custmer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `device`
--
ALTER TABLE `device`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `farmer`
--
ALTER TABLE `farmer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `mapping`
--
ALTER TABLE `mapping`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification`
--
ALTER TABLE `notification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orderdetails`
--
ALTER TABLE `orderdetails`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `sensordata`
--
ALTER TABLE `sensordata`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
