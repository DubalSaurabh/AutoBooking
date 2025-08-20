-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 20, 2024 at 05:52 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cms_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking_list`
--

CREATE TABLE `booking_list` (
  `id` int(30) NOT NULL,
  `ref_code` varchar(100) NOT NULL,
  `client_id` int(30) NOT NULL,
  `cab_id` int(30) NOT NULL,
  `pickup_zone` text NOT NULL,
  `drop_zone` text NOT NULL,
  `status` tinyint(2) NOT NULL DEFAULT 0 COMMENT '0 = Pending,\r\n1 = Driver has Confirmed,\r\n2 = Pickup,\r\n3 = drop-off,\r\n4 = cancelled',
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking_list`
--

INSERT INTO `booking_list` (`id`, `ref_code`, `client_id`, `cab_id`, `pickup_zone`, `drop_zone`, `status`, `date_created`, `date_updated`) VALUES
(2, '202202-00003', 1, 2, 'Sample Pickup Zone 1', 'Sample Drop-off Zone 1', 4, '2022-02-16 13:53:27', '2022-02-16 15:01:16'),
(3, '202202-00003', 1, 2, 'Sample Pickup Zone 1', 'Sample Drop off Zone 1', 3, '2022-02-16 15:33:10', '2022-02-16 15:40:01'),
(4, '202411-00001', 3, 2, 's', 's', 1, '2024-11-10 03:58:29', '2024-11-10 04:02:20'),
(5, '202411-00001', 4, 1, 'r', 'r', 0, '2024-11-10 04:10:14', NULL),
(6, '202411-00002', 1, 5, 'punr', 'mumbau', 0, '2024-11-10 18:34:23', NULL),
(7, '202411-00007', 10, 6, '', '', 0, '2024-11-13 18:51:51', NULL),
(8, '202411-00007', 10, 7, '', '', 4, '2024-11-13 18:54:14', '2024-11-13 19:15:16'),
(9, '202411-00007', 10, 8, '', '', 4, '2024-11-13 18:54:39', '2024-11-13 19:15:10'),
(10, '202411-00007', 10, 9, '', '', 4, '2024-11-13 18:56:48', '2024-11-13 19:15:04'),
(11, '202411-00007', 10, 10, '', '', 4, '2024-11-13 18:59:30', '2024-11-13 19:14:59'),
(12, '202411-00008', 10, 11, '', '', 4, '2024-11-13 19:13:31', '2024-11-13 19:14:53'),
(13, '202411-00008', 10, 7, '', '', 4, '2024-11-13 19:16:03', '2024-11-13 22:46:44'),
(14, '202411-00008', 10, 8, '', '', 4, '2024-11-13 19:17:22', '2024-11-13 22:46:39'),
(15, '202411-00008', 10, 9, '', '', 4, '2024-11-13 22:46:15', '2024-11-13 22:46:31'),
(16, '202411-00008', 10, 7, 'pune', 'mumbai', 4, '2024-11-14 05:49:03', '2024-11-14 06:44:32'),
(17, '202411-00008', 10, 8, 'o', 'p', 0, '2024-11-14 06:28:02', NULL),
(18, '202411-00008', 10, 9, '', '', 4, '2024-11-14 06:30:19', '2024-11-14 06:52:54'),
(19, '202411-00008', 10, 9, '', '', 4, '2024-11-14 06:30:25', '2024-11-14 06:44:38'),
(20, '202411-00008', 10, 9, 'k', 'k', 4, '2024-11-14 06:30:34', '2024-11-14 06:52:49'),
(21, '202411-00008', 10, 10, 'm', 'm', 4, '2024-11-14 06:36:40', '2024-11-14 06:44:45'),
(22, '202411-00008', 10, 11, 'pune', 'mumbai', 4, '2024-11-14 06:44:23', '2024-11-14 06:52:44'),
(23, '202411-00008', 10, 7, 'pune', 'mumbai', 4, '2024-11-14 06:51:41', '2024-11-14 06:52:39'),
(24, '202411-00008', 10, 10, 'pune', 'mumbai', 4, '2024-11-14 06:52:12', '2024-11-14 06:52:31'),
(25, '202411-00008', 10, 7, 'ok', 'ok', 0, '2024-11-14 07:14:32', NULL),
(26, '202411-00008', 10, 9, '', '', 4, '2024-11-14 07:14:58', '2024-11-14 18:04:23'),
(27, '202411-00008', 10, 10, 'pune', 'nagar', 4, '2024-11-14 07:17:38', '2024-11-14 18:04:17'),
(28, '202411-00008', 10, 11, 'pune', 'mumbai', 4, '2024-11-14 18:03:58', '2024-11-14 18:04:12'),
(29, '202411-00008', 1, 9, 'pimpri chinchwad science park', ' Bhakti shakti Chak', 0, '2024-11-20 04:47:50', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cab_list`
--

CREATE TABLE `cab_list` (
  `id` int(30) NOT NULL,
  `reg_code` varchar(100) NOT NULL,
  `category_id` int(30) NOT NULL,
  `cab_reg_no` varchar(200) NOT NULL,
  `body_no` varchar(100) NOT NULL,
  `cab_model` text NOT NULL,
  `cab_driver` text NOT NULL,
  `driver_contact` text NOT NULL,
  `driver_address` text NOT NULL,
  `password` text NOT NULL,
  `image_path` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cab_list`
--

INSERT INTO `cab_list` (`id`, `reg_code`, `category_id`, `cab_reg_no`, `body_no`, `cab_model`, `cab_driver`, `driver_contact`, `driver_address`, `password`, `image_path`, `status`, `delete_flag`, `date_created`, `date_updated`) VALUES
(1, '202202-00002', 1, 'GBN-2306', '1014', 'Sample', 'Mark Cooper', '09123456789', 'This is a sample address of the cab driver', 'c7162ff89c647f444fcaa5c635dac8c3', 'uploads/dirvers/1.png?v=1644981064', 0, 0, '2022-02-16 10:59:12', '2024-11-13 19:00:42'),
(2, '202202-00001', 2, 'CDM-0715', '2306', 'TEst 101', 'George Williams', '09456987123', 'This is the address of the driver.', '7ad1aea197a92805ac70f71bdec579d3', 'uploads/dirvers/2.png?v=1644981833', 0, 0, '2022-02-16 11:13:30', '2024-11-13 19:00:29'),
(5, '202411-00001', 1, 'CDM-071555 ', 'sam', '1510', 'George Williams', '8656523568', 'pune', '202cb962ac59075b964b07152d234b70', NULL, 0, 0, '2024-11-10 04:16:33', NULL),
(6, '202411-00002', 1, 'DL-1R-2345', '9876543210', 'Bajaj RE 4S', 'Ravi Kumar', '91 98765 43210', '45, Gali No. 10, Shivaji Nagar, Delhi - 110020', 'a3de90c0d6a5ec7dd82a779958d76a1c', NULL, 0, 0, '2024-11-11 01:06:35', NULL),
(7, '202411-00003', 1, 'TN-10-AF-1234', '1234567890', 'Bajaj RE 4S', 'Arun Raj', '91 98765 43210', '23, Anna Nagar, Chennai - 600040', '5455c33e251ab225e5c61c67e1902769', NULL, 0, 0, '2024-11-11 01:07:51', NULL),
(8, '202411-00004', 2, 'MH-14-DP-5678', ' 2345678901', 'TVS King', ' Vijay Patil', '91 90212 34567', '12, Ganesh Nagar, Pune - 411002', '03f8e154b1ff9a18c1a238a42e558f1a', NULL, 0, 0, '2024-11-11 01:08:47', '2024-11-13 19:00:52'),
(9, '202411-00005', 2, ' KA-51-AB-4567', '3456789012', 'Piaggio Ape Xtra', 'Ramesh Rao', 'admin', '8, Whitefield Road, Bangalore - 560066', 'f925916e2754e5e03f75dd58a5733251', NULL, 0, 0, '2024-11-11 01:09:42', '2024-11-13 19:01:04'),
(10, '202411-00006', 2, 'UP-14-AS-9876', ' 5678901234', 'Mahindra Alfa', 'Rajesh Yadav', '91452 ', '32, Civil Lines, Lucknow - 226001', '2c45e4712996516b54d88480d90a868c', NULL, 1, 0, '2024-11-11 01:11:09', NULL),
(11, '202411-00007', 2, 'DL-1R-2333', '123456782', 'Bajaj RE 4R', 'Samlal', '85656589859', 'pune,Pimpri', '37244e6b9600999782d80637b433aad7', NULL, 0, 0, '2024-11-13 19:10:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `category_list`
--

CREATE TABLE `category_list` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category_list`
--

INSERT INTO `category_list` (`id`, `name`, `description`, `delete_flag`, `status`, `date_created`, `date_updated`) VALUES
(1, '5 Seater Sedan', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean convallis et elit sit amet tristique. Maecenas felis lectus, ullamcorper nec rhoncus vel, auctor id risus. Duis volutpat suscipit nulla sit amet fermentum. Nullam ac turpis at tellus efficitur luctus vel ut leo.', 0, 1, '2022-02-16 10:03:54', '2024-11-13 19:05:59'),
(2, '6 Seater', 'Quisque iaculis ipsum egestas nisi pharetra, ac laoreet felis tincidunt. Cras id gravida justo. Nulla non gravida risus, vel finibus leo. Phasellus vel eros ligula. Fusce a erat sed quam vehicula convallis.', 0, 1, '2022-02-16 10:08:10', '2024-11-13 19:02:23'),
(3, 'Single', 'Pune Inside Olny', 0, 1, '2024-11-14 17:59:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `client_list`
--

CREATE TABLE `client_list` (
  `id` int(30) NOT NULL,
  `firstname` text NOT NULL,
  `middlename` text DEFAULT NULL,
  `lastname` text NOT NULL,
  `gender` text NOT NULL,
  `contact` text NOT NULL,
  `address` text NOT NULL,
  `email` text NOT NULL,
  `password` text NOT NULL,
  `image_path` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_added` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client_list`
--

INSERT INTO `client_list` (`id`, `firstname`, `middlename`, `lastname`, `gender`, `contact`, `address`, `email`, `password`, `image_path`, `status`, `delete_flag`, `date_created`, `date_added`) VALUES
(1, 'Claire', 'C', 'Female', 'Male', '091234569987', 'Block 6 Lot 23, Here Subd., There City, Anywhere, 2306', 'cblake@sample.com', '4744ddea876b11dcb1d169fadf494418', 'uploads/clients/1.png?v=1644995661', 1, 0, '2022-02-16 13:06:42', '2024-11-20 04:32:21'),
(2, 'mk', 'mk', 'Male', '', '4555545754', 'block 6 pune', 'mkmk@gmail.com', '6bcd4817088a4bc68bbee1d34d14b541', NULL, 1, 0, '2024-11-10 03:54:25', NULL),
(3, 's', 's', 'Male', '', 's', 'block 6 Mumbai', 's@gmail.com', '9f6e6800cfae7749eb6c486619254b9c', NULL, 1, 0, '2024-11-10 03:57:53', NULL),
(4, 'rrrrrr', 'r', 'Male', 'Male', '6565656565', 'block 6 pune', 'r@gmail.com', '6b76b5b54567ec0008287d11a2e9e22a', NULL, 1, 0, '2024-11-10 04:07:53', '2024-11-10 04:11:19'),
(5, 'r', 'r', 'Male', '', 'c', 'block 6 indor', 'rrrr@gmail.com', 'eb9279982226a42afdf2860dbdc29b45', NULL, 1, 0, '2024-11-10 04:09:37', NULL),
(6, 'w', 'w', 'Female', 'Male', '85455454544', 'block 7 jalgoan', 'w@gmail.com', 'ad57484016654da87125db86f4227ea3', NULL, 0, 0, '2024-11-10 04:24:03', '2024-11-13 19:02:52'),
(7, 'e', 'e', 'Male', 'Male', '7878787878', 'block 4', 'e@gmail.com', '08a4415e9d594ff960030b921d42b91e', NULL, 0, 0, '2024-11-10 05:00:35', '2024-11-13 19:03:09'),
(8, 'mayur', 'Sanjay', 'Male', '', '8656565236', 'block 6 lot 23 Mumbai', 'mayur123@gmail.com', 'fedd5a126bd8f361b5a2e390e7f6ca8d', NULL, 1, 0, '2024-11-10 18:41:41', NULL),
(9, 'mayur', 'Sanjay', 'Male', '', '8656565236', 'block 6 pune', 'm123@gmail.com', '1e2a796539042ca860c3091662aa4346', NULL, 1, 0, '2024-11-10 18:42:25', NULL),
(10, 'Anshu', 'Prakash', 'Male', 'Male', '5878545878', 'Block 6 lot 6 Mumbai', 'Anshu123@gmail.com', '3b27013b96739fc2b51747410c88716f', NULL, 1, 0, '2024-11-11 01:00:46', '2024-11-14 18:11:25');

-- --------------------------------------------------------

--
-- Table structure for table `system_info`
--

CREATE TABLE `system_info` (
  `id` int(30) NOT NULL,
  `meta_field` text NOT NULL,
  `meta_value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_info`
--

INSERT INTO `system_info` (`id`, `meta_field`, `meta_value`) VALUES
(1, 'name', 'Auto Booking Management System'),
(6, 'short_name', 'AutoBooking'),
(11, 'logo', 'uploads/1731228600_rickshaw_11799288.png'),
(13, 'user_avatar', 'uploads/user_avatar.jpg'),
(14, 'cover', 'uploads/7923562.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(50) NOT NULL,
  `firstname` varchar(250) NOT NULL,
  `lastname` varchar(250) NOT NULL,
  `username` text NOT NULL,
  `password` text NOT NULL,
  `avatar` text DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 0,
  `date_added` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `username`, `password`, `avatar`, `last_login`, `type`, `date_added`, `date_updated`) VALUES
(1, 'Adminstrator', 'Admin', 'admin', '0192023a7bbd73250516f069df18b500', 'uploads/1624240500_avatar.png', NULL, 1, '2021-01-20 14:02:37', '2021-06-21 09:55:07'),
(8, 'Samantha Jane', 'Miller', 'sam23', '45bff2a14658fc9b21c6e5e9bf75186b', 'uploads/avatar-8.png?v=1644999240', NULL, 2, '2022-02-16 16:14:00', '2022-02-16 16:14:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking_list`
--
ALTER TABLE `booking_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cab_id` (`cab_id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indexes for table `cab_list`
--
ALTER TABLE `cab_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `category_list`
--
ALTER TABLE `category_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `client_list`
--
ALTER TABLE `client_list`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`) USING HASH;

--
-- Indexes for table `system_info`
--
ALTER TABLE `system_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking_list`
--
ALTER TABLE `booking_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `cab_list`
--
ALTER TABLE `cab_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `category_list`
--
ALTER TABLE `category_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `client_list`
--
ALTER TABLE `client_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_info`
--
ALTER TABLE `system_info`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking_list`
--
ALTER TABLE `booking_list`
  ADD CONSTRAINT `booking_list_ibfk_1` FOREIGN KEY (`cab_id`) REFERENCES `cab_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_list_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `client_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cab_list`
--
ALTER TABLE `cab_list`
  ADD CONSTRAINT `cab_list_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category_list` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
