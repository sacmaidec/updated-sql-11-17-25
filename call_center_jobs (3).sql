-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 17, 2025 at 08:14 AM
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
-- Database: `call_center_jobs`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `message` varchar(512) DEFAULT NULL,
  `related_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `type`, `message`, `related_id`, `created_at`) VALUES
(1, 'job_post', 'Job posted: asdad', 1, '2025-11-11 19:04:30'),
(2, 'job_delete', 'Job deleted: asdad', 1, '2025-11-11 19:13:05');

-- --------------------------------------------------------

--
-- Table structure for table `applications`
--

CREATE TABLE `applications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `resume` varchar(255) DEFAULT NULL,
  `status` enum('pending','reviewed','accepted','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `applications`
--

INSERT INTO `applications` (`id`, `user_id`, `job_id`, `resume`, `status`, `created_at`) VALUES
(1, 3, 3, NULL, 'pending', '2025-11-16 19:50:14'),
(2, 3, 2, NULL, 'pending', '2025-11-16 19:50:18'),
(3, 4, 3, NULL, 'pending', '2025-11-17 00:45:03'),
(4, 4, 2, NULL, 'pending', '2025-11-17 00:50:57'),
(5, 5, 2, NULL, 'pending', '2025-11-17 01:59:31'),
(6, 5, 3, NULL, 'pending', '2025-11-17 02:01:12');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `certificates`
--

CREATE TABLE `certificates` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `certificate_name` varchar(255) NOT NULL,
  `issued_by` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `certificates`
--

INSERT INTO `certificates` (`id`, `user_id`, `certificate_name`, `issued_by`) VALUES
(5, 2, 'sssss', 'waw'),
(8, 1, 'sssss', 'waw'),
(9, 0, 'fewe', 'efwef'),
(10, 0, 'fewe', 'efwef');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `name`, `location`, `created_at`) VALUES
(1, 'IQOR Company', '', '2025-11-11 19:04:30');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `subject`, `message`, `submitted_at`) VALUES
(1, 'kat', 'ricafortkatkat@gmail.com', 'not responding', 'sssssssss', '2025-11-12 03:30:53'),
(2, 'aaa', 'aaa@gmail.com', 'aa', 'aa', '2025-11-17 06:37:54');

-- --------------------------------------------------------

--
-- Table structure for table `education`
--

CREATE TABLE `education` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `school` varchar(255) NOT NULL,
  `degree` varchar(255) NOT NULL,
  `year` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `education`
--

INSERT INTO `education` (`id`, `user_id`, `school`, `degree`, `year`) VALUES
(7, 2, 'cst', 'act', '2024-2026'),
(10, 1, 'cst', 'ace', '2024-2026'),
(16, 0, 'rtwret', 'efwefe', 'ffesfew'),
(17, 0, 'rtwret', 'efwefe', 'ffesfew'),
(18, 0, 'rtwret', 'efwefe', 'ffesfew');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` int(11) NOT NULL,
  `company_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `company_id`, `title`, `description`, `requirements`, `image`, `status`, `created_at`, `updated_at`) VALUES
(2, 1, 'Customer Support Representative', 'Handles incoming customer calls and emails', 'Good communication skills', NULL, 'active', '2025-11-16 18:19:32', NULL),
(3, 2, 'Technical Support Agent', 'Solves technical issues for clients', 'Basic IT knowledge', NULL, 'active', '2025-11-16 18:19:32', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `job_categories`
--

CREATE TABLE `job_categories` (
  `job_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `id` int(11) NOT NULL,
  `firstname` varchar(250) NOT NULL,
  `lastname` varchar(250) NOT NULL,
  `email` varchar(250) NOT NULL,
  `password` varchar(250) NOT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`id`, `firstname`, `lastname`, `email`, `password`, `created`) VALUES
(2, 'Katrina', 'Ricafort', 'ricafortkatkat@gmail.com', '$2y$10$IJcz5t.Ff9mj0fCaCCOws.sFvc7H/Thkw0RTYTPW32HJwssR6Pa3e', '2025-11-11 17:03:29'),
(3, 'Tasha', 'Evangelista', 'tashaevangelista@gmail.com', '$2y$10$aPK0M8/QDQi0HaxiK/WIx.GFwJIdb8jQrNuF635XLkUZSSsielaOq', '2025-11-12 07:51:24'),
(4, 'abdul', 'niggs', 'admin@gmail.com', '$2y$10$vKXuKKtv2BYBSJql1SsA9exjtKGucVNRuovwT5hcf28Cj76tKCxom', '2025-11-14 06:25:08'),
(5, 'fdfew', 'sdfewfew', 'dedfee@gmail.com', '$2y$10$Y1KjkyB9BGQzLXCpSNwvIOHbMd6W4wyU3BO0.ly.j/v2Ha6lOMZ72', '2025-11-14 08:10:04'),
(16, 'Isaiah', 'Ricafort', 'katrinaricafort8@gmail.com', '$2y$10$sDqkXVos6RhwX/B.R4KIFO0SmVcQkijCsjyA6rF0rpjhEvLnG.GgK', '2025-11-15 04:36:57'),
(17, 'Miguel', 'Lulu', 'miguellulu34@gmail.com', '$2y$10$gxZC/Ks6KBUu955A7JWKOeIiaXrAtFybNbvWFLYh9Xc7AZsXR3hZK', '2025-11-15 04:41:29'),
(18, 'Isaiah', 'Ricafort', 'ricafortisaiah6@gmail.com', '$2y$10$MXliO694ll9bcbRilfvT9e0A9MhEjokICrfnUIkGvr8M0VWzUCZW6', '2025-11-15 04:44:47'),
(19, 'pota', 'ina', 'put@gmail.com', '$2y$10$4SP6xAoJsu8CgEWkjrVdPOGrMjMw0f8FQRUl5W1444AdT4.Hm.QZ2', '2025-11-15 13:32:52'),
(20, 'rafael', 'abay', 'Rafaelabay@gmail.com', '$2y$10$TXQeqJStuQTctUi1IbqBje3.dQ77lKlHATz.iPwkKSZWki2ESKNNC', '2025-11-16 14:23:26'),
(21, 'abdul', 'hakim', 'abdulhakimpalo8@gmail.com', '$2y$10$HVsMnCli4RVWXFaRVovvGe9J7abue4MjQGdMFatzPpRU.9FyceN9i', '2025-11-16 18:04:46');

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `skill_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`id`, `user_id`, `skill_name`) VALUES
(9, 2, 'ss'),
(11, 1, 'heh'),
(12, 0, 'efewf'),
(13, 0, 'efewf');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `firstname` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `email`, `password`, `role`, `status`) VALUES
(1, 'abdul', 'hakim', 'abdul@gmail.com', '$2y$10$QHZJXZwm5m/KBf.CRE6wnODIVsKoK7GqQg.67WznJ0E4ryKyl032q', 'user', 'active'),
(3, 'abdul', 'hakim', 'abdulhakim@gmail.com', '$2y$10$LQGvgLXPGq4fMm4kDVmy9.1V2vRPwUEk5wlRDElgsHaRaSBiD0KhO', 'user', 'active'),
(4, 'admin', '', 'admin@gmail.com', '$2y$10$LQGvgLXPGq4fMm4kDVmy9.1V2vRPwUEk5wlRDElgsHaRaSBiD0KhO', 'admin', 'active'),
(5, 'Katrina', 'Ricafort', 'katrinaricafort8@gmail.com', '$2y$10$jkCjGN8J8z0UjnrtsZPC8eUEcU0Pqq5wXs2jtijFT2wP5qwKhh5/6', 'user', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `user_photos`
--

CREATE TABLE `user_photos` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `photo` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_photos`
--

INSERT INTO `user_photos` (`id`, `user_id`, `photo`, `uploaded_at`) VALUES
(1, 1, '1763108651_images.jpg', '2025-11-14 08:24:11'),
(2, 1, '1763108750_images.jpg', '2025-11-14 08:25:50'),
(3, 1, '1763176243_example.jpg', '2025-11-15 03:10:43'),
(4, 1, '1763176256_example.jpg', '2025-11-15 03:10:56'),
(5, 1, '1763176259_example.jpg', '2025-11-15 03:10:59'),
(6, 1, '1763176383_example.jpg', '2025-11-15 03:13:03');

-- --------------------------------------------------------

--
-- Table structure for table `user_resume`
--

CREATE TABLE `user_resume` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `country_code` varchar(10) DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `birth_month` varchar(20) DEFAULT NULL,
  `birth_date` varchar(5) DEFAULT NULL,
  `birth_year` varchar(6) DEFAULT NULL,
  `nationality` varchar(50) DEFAULT NULL,
  `education` varchar(100) DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_resume`
--

INSERT INTO `user_resume` (`id`, `user_id`, `first_name`, `last_name`, `email`, `address`, `country_code`, `contact_number`, `birth_month`, `birth_date`, `birth_year`, `nationality`, `education`, `summary`, `created_at`) VALUES
(8, 1, 'tasha', 'cute', 'tashamanyaman21@gmail.com', 'dyan sa bahay nyo street', '+63', '+63 619031749', 'October', '21', '2004', 'Filipino', 'Postgraduate', 'eto pagod na', '2025-11-14 05:58:57'),
(9, 1, 'tasha', 'cute', 'tashamanyaman21@gmail.com', 'dyan sa bahay nyo street', '+63', '+63 619031749', 'October', '21', '2004', 'Filipino', 'Postgraduate', 'eto pagod na', '2025-11-14 06:02:24'),
(10, 1, 'tasha', 'cute', 'tashamanyaman21@gmail.com', 'dyan sa bahay nyo street', '+63', '+63 619031749', 'October', '21', '2004', 'Filipino', 'Postgraduate', 'eto pagod na', '2025-11-14 06:02:46'),
(11, 1, 'tasha', 'cute', 'tashamanyaman21@gmail.com', 'dyan sa bahay nyo street', '+63', '+63 619031749', 'October', '21', '2004', 'Filipino', 'Postgraduate', 'eto pagod na', '2025-11-14 06:03:15'),
(12, 1, 'rewr3', 'erer5', 'kellychen@sicat.com', 'erew4dfg5', '+63', '+63 5665467678', 'September', '16', '2011', 'Non-Filipino', 'College Undergraduate', 'uyjuyiu', '2025-11-14 08:14:58'),
(13, 1, '', 'asdfhasdhasdh', 'asdgasdhasdhsdhasdhg@gmail.com', 'asdfhasdhasdh', '+63', '+63 2342352134', 'February', '19', '2007', 'Filipino', 'College Undergraduate', 'ashqadfhjasdfjdsfsj', '2025-11-15 15:14:33');

-- --------------------------------------------------------

--
-- Table structure for table `work_experience`
--

CREATE TABLE `work_experience` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `job_title` varchar(255) NOT NULL,
  `company` varchar(255) NOT NULL,
  `duration` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `work_experience`
--

INSERT INTO `work_experience` (`id`, `user_id`, `job_title`, `company`, `duration`, `created_at`) VALUES
(3, 0, 'dfewreqw', 'wdwq', 'wdqwd', '2025-11-17 02:53:23'),
(12, 2, 'Crew', 'Mcdonalds', '1 Month', '2025-11-12 05:03:40'),
(19, 1, 'Crew', 'Mcdonalds', '1 Month', '2025-11-15 02:55:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `job_id` (`job_id`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `certificates`
--
ALTER TABLE `certificates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `education`
--
ALTER TABLE `education`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `company_id` (`company_id`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `job_categories`
--
ALTER TABLE `job_categories`
  ADD PRIMARY KEY (`job_id`,`category_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_photos`
--
ALTER TABLE `user_photos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_resume`
--
ALTER TABLE `user_resume`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `work_experience`
--
ALTER TABLE `work_experience`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `applications`
--
ALTER TABLE `applications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `certificates`
--
ALTER TABLE `certificates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `education`
--
ALTER TABLE `education`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `register`
--
ALTER TABLE `register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user_photos`
--
ALTER TABLE `user_photos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_resume`
--
ALTER TABLE `user_resume`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `work_experience`
--
ALTER TABLE `work_experience`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
