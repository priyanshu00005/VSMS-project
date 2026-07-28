-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 02, 2025 at 04:33 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vsms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_mast`
--

CREATE TABLE `admin_mast` (
  `admin_id` int(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pass` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_mast`
--

INSERT INTO `admin_mast` (`admin_id`, `name`, `email`, `pass`) VALUES
(1, 'priyanshu', 'priyanshustar8@gmail.com', '05312005'),
(2, 'pratham', 'prathamp1102@gmail.com', '11022004'),
(3, 'VSMS', 'vsmsonline0511@gmail.com', '0511');

-- --------------------------------------------------------

--
-- Table structure for table `enquiry`
--

CREATE TABLE `enquiry` (
  `enquiry_id` int(255) NOT NULL,
  `user_id` int(255) NOT NULL,
  `enquiry` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `enquiry_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `response` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enquiry`
--

INSERT INTO `enquiry` (`enquiry_id`, `user_id`, `enquiry`, `description`, `enquiry_date`, `response`, `status`) VALUES
(1, 1, 'price', 'what is the price of side mirror', '2025-03-03 07:39:52', 'hello', 'Responded'),
(2, 1, 'price', 'what is the price of side mirror', '2025-03-03 07:39:52', 'hi', 'Responded'),
(3, 1, 'parts', 'side mirror', '2025-03-03 08:28:12', '', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `mechanics`
--

CREATE TABLE `mechanics` (
  `mechanic_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `contact` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` longtext NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mechanics`
--

INSERT INTO `mechanics` (`mechanic_id`, `name`, `contact`, `email`, `address`, `image`) VALUES
(5, 'Chirag Patel', 2147483647, 'chirag1245@gmail.com', 'udvada', 'uploads/1740906428_IMG_2126.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `service_id` int(255) NOT NULL,
  `user_id` int(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `vehicle_name` varchar(255) NOT NULL,
  `vehicle_model` varchar(255) NOT NULL,
  `vehicle_brand` varchar(255) NOT NULL,
  `vehicle_rc` varchar(255) NOT NULL,
  `service_date` varchar(20) NOT NULL,
  `service_time` varchar(20) NOT NULL,
  `delivery_type` varchar(255) NOT NULL,
  `pickup_address` varchar(255) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `admin_remark` varchar(20) NOT NULL,
  `service_by` varchar(255) NOT NULL,
  `service_charge` decimal(10,2) NOT NULL,
  `parts_charge` decimal(10,2) NOT NULL,
  `total_charge` decimal(10,2) NOT NULL,
  `gst` decimal(10,2) NOT NULL,
  `final_amount` decimal(10,2) NOT NULL,
  `admin_status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`service_id`, `user_id`, `category`, `vehicle_name`, `vehicle_model`, `vehicle_brand`, `vehicle_rc`, `service_date`, `service_time`, `delivery_type`, `pickup_address`, `status`, `admin_remark`, `service_by`, `service_charge`, `parts_charge`, `total_charge`, `gst`, `final_amount`, `admin_status`) VALUES
(12, 1, 'car', 'BMW', 'M5', 'BMW', 'GJ15PS0531', '04/01/2025', '10:30', 'dropoff', '', 'Rejected', '', '', 0.00, 0.00, 0.00, 0.00, 0.00, ''),
(13, 1, 'car', 'BMW', 'M5', 'BMW', 'GJ15PS0531', '04/01/2025', '19:34', 'dropoff', '', 'Rejected', '', '', 0.00, 0.00, 0.00, 0.00, 0.00, ''),
(14, 3, 'bike', 'Tvs', 'raider', 'Tvs', 'GJ15DB1257', '04/01/2025', '23:34', 'pickup', '', 'Approved', 'bskdhk', 'Provider 1', 64.00, 5655.00, 5719.00, 1029.42, 6748.42, 'Completed'),
(16, 3, 'car', 'bmw', 'x1', 'bmw', 'GJ15BD1111', '03/17/2025', '00:17', 'dropoff', '', 'Approved', 'isdfiuas', 'Provider 1', 5214.00, 542.00, 5756.00, 1036.08, 6792.08, 'Completed'),
(21, 3, '4', 'TVS', 'RIDER', 'TVS', 'GJ15DB1257', '03/17/2025', '00:30', 'dropoff', '', 'Approved', '', '', 0.00, 0.00, 0.00, 0.00, 0.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `user_mast`
--

CREATE TABLE `user_mast` (
  `user_id` int(255) NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `phno` int(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pass` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_mast`
--

INSERT INTO `user_mast` (`user_id`, `fullname`, `phno`, `email`, `pass`) VALUES
(1, 'Priyanshu Maisuriya', 2147483647, 'lttldynamo@gmail.com', '$2y$10$n2cP2TEcL3dOUkY.YlxnD.uDAY8Z6bsOn1WPxWhxAVo6wZ3Dr/aqu'),
(2, 'krishna', 2147483647, 'krishna.surti.2002@gmail.com', '$2y$10$n2cP2TEcL3dOUkY.YlxnD.uDAY8Z6bsOn1WPxWhxAVo6wZ3Dr/aqu'),
(3, 'pratham', 769787678, 'prathampatel471@gmail.com', '$2y$10$pzXOYNMB0okYxz3tliKJNOGsMmXhhcIZ5McXZDWcJ/Z83Rn3W2PEK'),
(4, 'krishna suratiiii', 2147483647, 'krishna.surati.2002@gmail.com', '$2y$10$n2cP2TEcL3dOUkY.YlxnD.uDAY8Z6bsOn1WPxWhxAVo6wZ3Dr/aqu'),
(5, 'karan', 2147483647, 'karan@gmail.com', '$2y$10$n2cP2TEcL3dOUkY.YlxnD.uDAY8Z6bsOn1WPxWhxAVo6wZ3Dr/aqu'),
(6, 'sonali', 0, 'tandelsonali13@gmail.com', '$2y$10$n2cP2TEcL3dOUkY.YlxnD.uDAY8Z6bsOn1WPxWhxAVo6wZ3Dr/aqu'),
(7, 'maitri', 123456789, 'maitri@gmail.com', '$2y$10$n2cP2TEcL3dOUkY.YlxnD.uDAY8Z6bsOn1WPxWhxAVo6wZ3Dr/aqu'),
(8, 'tirth patel', 0, 'tirthpatel1539@gmail.com', '$2y$10$n2cP2TEcL3dOUkY.YlxnD.uDAY8Z6bsOn1WPxWhxAVo6wZ3Dr/aqu'),
(9, 'parthiv tandel', 0, 'parthivtandel2@gmail.com', '$2y$10$n2cP2TEcL3dOUkY.YlxnD.uDAY8Z6bsOn1WPxWhxAVo6wZ3Dr/aqu');

-- --------------------------------------------------------

--
-- Table structure for table `vehicle_categories`
--

CREATE TABLE `vehicle_categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vehicle_categories`
--

INSERT INTO `vehicle_categories` (`category_id`, `category_name`) VALUES
(4, 'Car');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_mast`
--
ALTER TABLE `admin_mast`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `enquiry`
--
ALTER TABLE `enquiry`
  ADD PRIMARY KEY (`enquiry_id`),
  ADD KEY `user_id_fk` (`user_id`);

--
-- Indexes for table `mechanics`
--
ALTER TABLE `mechanics`
  ADD PRIMARY KEY (`mechanic_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_id`);

--
-- Indexes for table `user_mast`
--
ALTER TABLE `user_mast`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `vehicle_categories`
--
ALTER TABLE `vehicle_categories`
  ADD PRIMARY KEY (`category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_mast`
--
ALTER TABLE `admin_mast`
  MODIFY `admin_id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `enquiry`
--
ALTER TABLE `enquiry`
  MODIFY `enquiry_id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `mechanics`
--
ALTER TABLE `mechanics`
  MODIFY `mechanic_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `service_id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `user_mast`
--
ALTER TABLE `user_mast`
  MODIFY `user_id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `vehicle_categories`
--
ALTER TABLE `vehicle_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
