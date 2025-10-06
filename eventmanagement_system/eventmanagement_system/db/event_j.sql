-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 04, 2025 at 09:22 AM
-- Server version: 10.5.0-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `event_j`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin1s`
--

CREATE TABLE `admin1s` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin2s`
--

CREATE TABLE `admin2s` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `total_room` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_beds` int(11) NOT NULL,
  `price` double NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organiser` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `desc` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `room_type_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `total_room`, `no_beds`, `price`, `image`, `organiser`, `status`, `desc`, `room_type_id`, `created_at`, `updated_at`) VALUES
(11, 'Banquet Hall', 3, 250000, 'img/1759559867.jpg', 'organizer', 1, 'Indoor banquet hall with premium décor & catering', 16, '2025-10-04 01:07:32', '2025-10-04 01:07:47'),
(12, 'Open Air Ground', 0, 300000, 'img/1759560187.jpg', 'organizer', 1, 'Open field for music shows & large crowds', 17, '2025-10-04 01:13:07', '2025-10-04 01:43:58'),
(13, 'Convention Center', 2, 100000, 'img/1759560246.jpg', 'organizer', 1, 'Modern convention hall with audio-visual setup', 13, '2025-10-04 01:14:06', '2025-10-04 01:14:06'),
(14, 'Training Hall', 1, 35000, 'img/1759560315.jpg', 'organizer', 1, 'Small training hall for professional workshops', 14, '2025-10-04 01:15:15', '2025-10-04 01:15:15'),
(15, 'Community Hall', 1, 25000, 'img/1759560406.jpg', 'organizer', 1, 'Affordable indoor hall for private parties', 20, '2025-10-04 01:16:46', '2025-10-04 01:16:46'),
(16, 'Auditorium', 2, 200000, 'img/1759560485.jpg', 'organizer', 1, 'Theatre-style seating for stage performances', 21, '2025-10-04 01:18:05', '2025-10-04 01:18:05'),
(17, 'Indoor Sports Arena', 2, 400000, 'img/1759560551.jpg', 'organizer', 1, 'Indoor arena for badminton & volleyball', 19, '2025-10-04 01:19:11', '2025-10-04 01:19:11'),
(18, 'Co-working Space', 1, 150000, 'img/1759560631.jpg', 'organizer', 1, 'Tech-friendly venue for coding competitions', 24, '2025-10-04 01:20:31', '2025-10-04 01:20:31'),
(19, 'Open Air Ground', 1, 320000, 'img/1759561068.jpg', 'organizer1', 1, 'Outdoor garden venue with floral stage', 16, '2025-10-04 01:27:48', '2025-10-04 01:29:41'),
(20, 'Garden Lawn', 3, 40000, 'img/1759561171.jpg', 'organizer1', 1, 'Outdoor garden lawn with décor for birthdays', 20, '2025-10-04 01:29:31', '2025-10-04 01:29:31'),
(21, 'Stadium Ground', 2, 700000, 'img/1759561264.jpg', 'organizer1', 1, 'Large stadium for football & cricket', 19, '2025-10-04 01:31:04', '2025-10-04 01:31:04'),
(22, 'Conference Room', 1, 50000, 'img/1759561459.jpg', 'organizer1', 1, 'Equipped with projector, mic & whiteboard for corporate or technical seminars.', 15, '2025-10-04 01:34:19', '2025-10-04 01:34:19'),
(23, 'Art Gallery / Expo Hall', 3, 80000, 'img/1759561551.jpg', 'organizer1', 1, 'Designed for showcasing paintings, crafts, sculptures with display booths.', 23, '2025-10-04 01:35:51', '2025-10-04 01:45:47'),
(24, 'Co-Working Meeting Room', 2, 25000, 'img/1759561686.jpg', 'organizer1', 1, 'Modern co-working space ideal for brainstorming sessions.', 22, '2025-10-04 01:38:06', '2025-10-04 01:38:06'),
(25, 'Convention Center', 2, 120000, 'img/1759561795.jpg', 'organizer1', 1, 'Garba Night - Large hall for Garba & Dandiya with music, stage lighting & seating.', 18, '2025-10-04 01:39:55', '2025-10-04 01:46:21'),
(26, 'University Auditorium', 2, 75000, 'img/1759561936.jpg', 'organizer1', 1, 'Annual coding marathon with on-stage pitching, workshops & prizes.', 24, '2025-10-04 01:42:16', '2025-10-04 01:42:16');

-- --------------------------------------------------------

--
-- Table structure for table `event_types`
--

CREATE TABLE `event_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_types`
--

INSERT INTO `event_types` (`id`, `name`, `created_at`, `updated_at`) VALUES
(13, 'Conference', '2025-10-04 00:35:35', '2025-10-04 00:40:43'),
(14, 'Workshop', '2025-10-04 00:35:54', '2025-10-04 00:35:54'),
(15, 'Seminar', '2025-10-04 00:37:03', '2025-10-04 00:37:03'),
(16, 'Wedding', '2025-10-04 00:37:17', '2025-10-04 00:37:17'),
(17, 'Concert', '2025-10-04 00:37:31', '2025-10-04 00:37:31'),
(18, 'Festival', '2025-10-04 00:37:49', '2025-10-04 00:37:49'),
(19, 'Sports Event', '2025-10-04 00:38:06', '2025-10-04 00:38:06'),
(20, 'Birthday Party', '2025-10-04 00:39:13', '2025-10-04 00:39:13'),
(21, 'Cultural Program', '2025-10-04 00:39:31', '2025-10-04 00:39:31'),
(22, 'Corporate Meeting', '2025-10-04 00:39:59', '2025-10-04 00:39:59'),
(23, 'Exhibition', '2025-10-04 00:40:13', '2025-10-04 00:40:13'),
(24, 'Hackathon', '2025-10-04 00:40:31', '2025-10-04 00:40:31');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_03_07_014731_create_room_types_table', 1),
(6, '2023_03_07_014753_create_rooms_table', 1),
(7, '2023_03_07_014808_create_orders_table', 1),
(8, '2025_09_26_094354_room', 2),
(9, '2025_09_30_045655_add_status_to_orders_table', 3),
(10, '2025_09_30_051221_add_admin_status_to_orders_table', 3),
(11, '2025_10_01_045518_orders', 3),
(12, '2025_10_01_051524_orders', 4),
(13, '2025_10_01_102300_add_unique_room_user_to_orders_table', 5),
(14, '2025_10_01_102519_orders', 5),
(15, '2025_10_03_062451_create_admin1s_table', 6),
(16, '2025_10_03_062503_create_admin2s_table', 6),
(17, '2025_10_03_102613_add_organiser_to_events_table', 7),
(18, '2025_10_03_102753_events', 7),
(19, '2025_10_03_102920_rooms', 7),
(20, '2025_10_04_034338_rename_old_table_to_new_table', 8),
(21, '2025_10_04_034653_rename_old_table_to_new_table', 9);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `check_in` timestamp NOT NULL DEFAULT current_timestamp(),
  `check_out` timestamp NOT NULL DEFAULT current_timestamp(),
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `admin_status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `check_in`, `check_out`, `room_id`, `user_id`, `admin_status`, `status`, `created_at`, `updated_at`) VALUES
(50, '2025-10-04 07:12:56', '2025-10-04 07:12:56', 12, 3, 'pending', 'approved', '2025-10-04 01:42:56', '2025-10-04 01:42:56'),
(51, '2025-10-04 07:13:58', '2025-10-04 07:13:58', 12, 5, 'pending', 'approved', '2025-10-04 01:43:58', '2025-10-04 01:43:58'),
(52, '2025-10-04 07:14:23', '2025-10-04 07:14:23', 12, 12, 'pending', 'waiting', '2025-10-04 01:44:23', '2025-10-04 01:44:23'),
(53, '2025-10-04 07:14:51', '2025-10-04 07:14:51', 12, 11, 'pending', 'waiting', '2025-10-04 01:44:51', '2025-10-04 01:44:51'),
(54, '2025-10-04 07:15:47', '2025-10-04 07:15:47', 23, 13, 'pending', 'approved', '2025-10-04 01:45:47', '2025-10-04 01:45:47'),
(55, '2025-10-04 07:16:21', '2025-10-04 07:16:21', 25, 15, 'pending', 'approved', '2025-10-04 01:46:21', '2025-10-04 01:46:21');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `is_admin`, `last_name`, `phone`, `remember_token`, `created_at`, `updated_at`) VALUES
(2, 'user', 'user@gmail.com', NULL, '$2y$10$351cjfWgbLPANnsVk/CyFeYI.eKlupGIZpAOJSvrMgNi1wHqVylIu', 0, 'user', '9685748596', NULL, '2025-09-26 01:29:14', '2025-10-01 01:03:05'),
(3, 'srushti', 'sp@gmail.com', NULL, '$2y$10$luzFhMR5AdUn40SiTCHXM.R6F8SXDYMwaYrI9qW4FnEA0d4wJU56e', 0, 'patel', '9685748596', NULL, '2025-09-26 01:37:46', '2025-09-26 01:41:51'),
(4, 'patel', 'patel@gmail.com', NULL, '$2y$10$3Ik/Eaf.BT6hN2.CzxSNg.L.0B081z.tghtfE8FaFOZ7II1QUg8WK', 0, NULL, '9685748759', NULL, '2025-10-01 05:25:42', '2025-10-01 05:25:42'),
(5, 'het', 'het@gmail.com', NULL, '$2y$10$L.nQkipvqwrxa3hNNBQ2TOJC6qdl5mc0Is7SXWOYBoCeEnHtrs7PS', 0, NULL, NULL, NULL, '2025-10-02 09:57:08', '2025-10-02 09:57:08'),
(8, 'ram', 'ram@gmail.com', NULL, '$2y$10$sacqfgW6pGISCLDU3ae3lOSGq1vQGhqqfJGiuRIDu5au7MCFy23Fm', 0, NULL, NULL, NULL, '2025-10-03 01:27:51', '2025-10-03 01:27:51'),
(9, 'organizer', 'organizer@gmail.com', NULL, '$2y$10$riIPeoO7f0.eB2cqx68oiewoVg4yvMjLd/fD.yFAmU72wTZHWOZmq', 1, NULL, NULL, NULL, '2025-10-03 01:45:38', '2025-10-03 01:45:38'),
(10, 'organizer1', 'organizer1@gmail.com', NULL, '$2y$10$nlajbU8mHO1nR5pBH3HI4eK4YpaIGmDwzlfskYN7mEx0agr74/75i', 2, NULL, NULL, NULL, '2025-10-03 01:45:38', '2025-10-03 01:45:38'),
(11, 'ramesh', 'ramesh@gmail.com', NULL, '$2y$10$Kerk.7UzHiRCK5RlMAAzF.FrcBw2SEzSeQd5GUpEZgmw/KJ1wPeQy', 0, NULL, NULL, NULL, '2025-10-03 23:32:41', '2025-10-03 23:32:41'),
(12, 'mahesh', 'mahesh@gmail.com', NULL, '$2y$10$q8DY.dBwVp.6XjtiFu10quZWdbsNqd4Kq2jlgJRLbNOuO0wwBc2Ue', 0, NULL, NULL, NULL, '2025-10-04 00:25:38', '2025-10-04 00:25:38'),
(13, 'Savan', 'savan@gmail.com', NULL, '$2y$10$DM4fFPgipfnSUhtA1awh9ejjcNpAmRDv927.jzFU9h7zV1Za9ixH.', 0, NULL, NULL, NULL, '2025-10-04 00:26:27', '2025-10-04 00:26:27'),
(14, 'Suresh', 'suresh@gmail.com', NULL, '$2y$10$0.Ob37nAVPCVq8ayOZY3WODeBty9id6aGB0kBTInoFTJZZ1kxVkqO', 0, NULL, NULL, NULL, '2025-10-04 00:27:50', '2025-10-04 00:27:50'),
(15, 'Ajay', 'ajay@gmail.com', NULL, '$2y$10$57imZprWuoCrxj.E6ZcWHOTq1vt0Y70w5O50R/6f5SlQbdPvphAGO', 0, NULL, NULL, NULL, '2025-10-04 00:29:32', '2025-10-04 00:29:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin1s`
--
ALTER TABLE `admin1s`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin2s`
--
ALTER TABLE `admin2s`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rooms_room_type_id_foreign` (`room_type_id`);

--
-- Indexes for table `event_types`
--
ALTER TABLE `event_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_room_user_unique` (`room_id`,`user_id`),
  ADD KEY `orders_room_id_foreign` (`room_id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin1s`
--
ALTER TABLE `admin1s`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admin2s`
--
ALTER TABLE `admin2s`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `event_types`
--
ALTER TABLE `event_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `rooms_room_type_id_foreign` FOREIGN KEY (`room_type_id`) REFERENCES `event_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
