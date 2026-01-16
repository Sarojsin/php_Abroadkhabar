-- phpMyAdmin SQL Dump
-- version 4.9.7
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 03, 2022 at 02:20 PM
-- Server version: 10.3.35-MariaDB
-- PHP Version: 7.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ppsgtech_main`
--

-- --------------------------------------------------------

--
-- Table structure for table `aboutuses`
--

CREATE TABLE `aboutuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `aboutus` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `aboutuses`
--

INSERT INTO `aboutuses` (`id`, `aboutus`, `created_at`, `updated_at`) VALUES
(1, '<style>\r\n@media screen and (min-width: 200px) and (max-width: 567px) and (orientation: landscape) {\r\nhtml {\r\ntransform: rotate(-90deg);\r\ntransform-origin: left top;\r\nwidth: 100vh;\r\noverflow-x: hidden;\r\nposition: absolute;\r\n}\r\n}\r\n@media screen and (min-width: 200px) and (max-width: 767px){\r\n.sticky {\r\ntop: 0px;\r\n-webkit-box-shadow: 0 0 20px 0 rgba(0, 0, 0, 0.9);\r\n-moz-box-shadow: 0 0 20px 0 rgba(0, 0, 0, 0.9);\r\nbox-shadow: 0 0 20px 0 rgba(0, 0, 0, 0.9);\r\nright: 0px;\r\nposition: fixed;\r\nwidth: 50%;\r\nz-index: 1;\r\nbackground-color: black;\r\nborder: 1px solid white;\r\ntext-align: center;\r\npadding-right:24.5%;\r\npadding-left:24.5%;\r\n}}\r\n@media screen and (min-width: 768px) and (max-width: 1300px){\r\n.sticky {\r\ntop: 0px;\r\n-webkit-box-shadow: 0 0 20px 0 rgba(0, 0, 0, 0.9);\r\n-moz-box-shadow: 0 0 20px 0 rgba(0, 0, 0, 0.9);\r\nbox-shadow: 0 0 20px 0 rgba(0, 0, 0, 0.9);\r\nposition: fixed;\r\ntop: 80%;\r\nright: 10px;\r\nwidth: 20%;\r\nz-index: 1;\r\nbackground-color: black;\r\nborder: 1px solid white;\r\ntext-align: center;\r\npadding-right:0%;\r\npadding-left:0%;\r\n}}\r\n</style>', '2021-08-07 07:44:43', '2021-11-26 17:05:45');

-- --------------------------------------------------------

--
-- Table structure for table `ads`
--

CREATE TABLE `ads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sn` int(11) NOT NULL DEFAULT 0,
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clickcount` int(11) NOT NULL DEFAULT 0,
  `viewcount` int(11) NOT NULL DEFAULT 0,
  `adsposition_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_to` date DEFAULT NULL,
  `display_from` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ads`
--

INSERT INTO `ads` (`id`, `sn`, `image_id`, `url`, `clickcount`, `viewcount`, `adsposition_id`, `status`, `created_at`, `updated_at`, `title`, `display_to`, `display_from`) VALUES
(78, 1, 391, NULL, 12, 10927, 3, 'active', '2022-01-30 11:36:27', '2022-07-03 20:00:06', NULL, '2024-05-24', NULL),
(79, 2, 392, NULL, 11, 10766, 3, 'active', '2022-01-30 11:36:45', '2022-07-03 20:00:06', NULL, '2024-03-14', NULL),
(80, 3, 377, NULL, 23, 11778, 2, 'active', '2022-01-30 11:37:53', '2022-07-03 20:00:06', NULL, '2024-06-27', NULL),
(81, 4, 393, NULL, 1, 4875, 3, 'active', '2022-06-01 05:32:14', '2022-07-03 20:00:06', NULL, '2023-04-20', NULL),
(82, 5, 394, NULL, 2, 4985, 1, 'active', '2022-06-01 05:34:27', '2022-07-03 20:00:06', 'car', '2024-03-22', NULL),
(83, 6, 395, NULL, 1, 4872, 1, 'active', '2022-06-01 05:34:55', '2022-07-03 20:00:06', 'nic asia', '2023-06-30', NULL),
(84, 7, 396, NULL, 1, 4800, 1, 'active', '2022-06-01 05:35:25', '2022-07-03 20:00:06', 'xaviar', '2023-03-23', NULL),
(85, 8, 397, NULL, 0, 4739, 1, 'active', '2022-06-01 05:35:50', '2022-07-03 20:00:06', 'world link', '2023-06-23', NULL),
(86, 9, 398, NULL, 0, 4661, 1, 'active', '2022-06-01 05:37:08', '2022-07-03 20:00:06', NULL, '2023-10-20', NULL),
(87, 10, 399, NULL, 0, 4616, 1, 'active', '2022-06-01 05:37:28', '2022-07-03 20:00:06', NULL, '2023-05-12', NULL),
(88, 11, 400, NULL, 0, 4558, 1, 'active', '2022-06-01 05:38:40', '2022-07-03 20:00:06', NULL, '2023-06-29', NULL),
(89, 12, 401, 'https://ppsgtech.com/', 0, 41, 5, 'inactive', '2022-06-09 09:54:59', '2022-06-09 10:01:44', 'PPSG TECH Pvt.Ltd.', '2023-03-23', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `adspositions`
--

CREATE TABLE `adspositions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ismultiple` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `adspositions`
--

INSERT INTO `adspositions` (`id`, `title`, `ismultiple`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Body Long Ads', 0, 'active', '2021-08-03 11:34:38', '2021-08-03 11:34:38'),
(2, 'Top Header Ads Section', 0, 'active', '2021-08-03 11:35:00', '2021-08-03 11:35:00'),
(3, 'Body Side Ads', 0, 'active', '2021-08-03 11:34:49', '2021-08-03 11:34:49'),
(5, 'PopUp Ads Section', 0, 'active', '2021-08-03 13:23:38', '2021-08-03 13:23:38'),
(13, 'News Detail Page Paragraph Ads', 0, 'active', '2021-10-18 17:50:17', '2021-10-18 17:50:17');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sn` int(11) NOT NULL DEFAULT 0,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_parent` tinyint(1) NOT NULL DEFAULT 1,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `display_nav` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `sn`, `name`, `is_parent`, `parent_id`, `status`, `slag`, `created_at`, `updated_at`, `display_nav`) VALUES
(1, 1, 'समाचार', 1, NULL, 'active', 'samacara', '2021-08-03 10:40:06', '2021-12-14 20:40:59', 1),
(4, 8, 'राजनीति', 1, NULL, 'active', 'rajanata', '2021-08-03 11:19:19', '2021-12-16 16:17:57', 1),
(5, 6, 'जीवनशैली', 1, NULL, 'active', 'biography', '2021-08-03 11:19:43', '2021-12-16 16:17:57', 1),
(7, 7, 'विजनेस', 1, NULL, 'active', 'business', '2021-08-03 11:20:16', '2021-12-30 16:35:50', 1),
(9, 17, 'अर्थ', 1, NULL, 'active', 'economy\'s', '2021-08-03 11:21:13', '2022-01-20 14:12:44', 0),
(10, 12, 'शिक्षा', 1, NULL, 'active', 'education', '2021-08-03 11:21:45', '2021-12-16 16:17:57', 1),
(11, 10, 'प्रदेश', 1, NULL, 'active', 'province', '2021-08-03 11:23:40', '2021-12-16 16:17:57', 1),
(19, 41, 'राष्ट्रिय समाचार', 0, 1, 'active', 'national-news', '2021-08-03 11:26:06', '2021-12-16 16:17:57', 1),
(20, 42, 'अन्तर्राष्ट्रिय समाचार', 0, 1, 'active', 'internation-news', '2021-08-03 11:26:10', '2021-12-16 16:17:57', 1),
(21, 19, 'खेलकुद', 1, NULL, 'active', 'khalkatha', '2021-08-03 11:27:03', '2021-12-16 16:17:57', 0),
(23, 11, 'मनाेरञ्जन', 1, NULL, 'active', 'manaraniajana', '2021-08-07 05:43:29', '2021-12-16 16:17:57', 1),
(29, 9, 'स्वास्थ्य', 1, NULL, 'active', 'स्वास्थ्य', '2021-09-06 20:59:43', '2021-12-30 16:36:24', 1),
(30, 2, 'कृषि', 1, NULL, 'active', 'कृषि सम्बन्धि जानकारी', '2021-09-11 08:23:07', '2021-12-14 20:42:04', 1),
(37, 20, 'भिडियो', 1, NULL, 'active', 'video', '2021-09-20 16:02:22', '2021-12-16 16:17:57', 1),
(41, 45, 'Epaper', 1, NULL, 'active', 'epaper', '2021-10-22 09:09:20', '2022-01-20 14:11:40', 1),
(42, 44, 'Gallery', 1, NULL, 'active', 'gallery', '2021-10-22 09:09:30', '2021-12-16 16:17:57', 1),
(56, 46, 'English', 1, NULL, 'active', 'eng', '2022-01-11 12:56:04', '2022-01-11 12:56:12', 1);

-- --------------------------------------------------------

--
-- Table structure for table `contactuses`
--

CREATE TABLE `contactuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `contactus` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contactuses`
--

INSERT INTO `contactuses` (`id`, `contactus`, `created_at`, `updated_at`) VALUES
(1, '<h1><b>सम्पर्क</b></h1><p><br></p><p><span style=\"text-align: center;\">RayTvHD</span>&nbsp;मिडिया प्रा.लि.</p><p><br></p><p>मोबाइल: +977-9845341601</p><p><br></p><p>Email: raymedianepal@gmail.com</p><p><br></p><p>हाम्रो सुदूरपश्चिम सन्देश मिडियामा विज्ञापन तथा समाचार का लागि मोबाईल न. +977-9845341601</p><div></div>', '2021-08-07 08:21:55', '2021-12-18 16:19:39');

-- --------------------------------------------------------

--
-- Table structure for table `epapers`
--

CREATE TABLE `epapers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `epapers`
--

INSERT INTO `epapers` (`id`, `name`, `image`, `description`, `status`, `slag`, `created_at`, `updated_at`) VALUES
(6, 'w', 'content/epaper/imageuvzj54odi.pdf', 'w', 'active', 'wxNsoN2IZ', '2021-10-22 08:24:06', '2021-10-22 08:24:53'),
(7, 's', 'content/epaper/imagepukedwrra.pdf', 's', 'active', 'sZMHIDGWE', '2021-10-22 08:49:17', '2021-10-22 08:49:17'),
(8, 's', 'content/epaper/imagew9odaxlot.pdf', 's', 'active', 's2hKcCyYl', '2021-10-22 08:49:24', '2021-10-22 08:49:24'),
(9, 's', 'content/epaper/image7voxhjkdg.pdf', 's', 'active', 'smDXSeTlw', '2021-10-22 08:49:30', '2021-10-22 08:49:30'),
(10, 's', 'content/epaper/image0xp2af1bg.pdf', 's', 'active', 'sCHwIpmno', '2021-10-22 08:49:36', '2021-10-22 08:49:36');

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
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `like` int(11) NOT NULL DEFAULT 0,
  `dislike` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `post_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `message`, `like`, `dislike`, `status`, `slag`, `post_id`, `created_at`, `updated_at`) VALUES
(1, 'Pradip kumar Sah', 'pradipks2020@gmail.com', 'This is Nice News Informative. Thank you', 0, 0, 'active', 'pradip-kumar-sahMzOEjq2s', NULL, '2021-11-28 10:26:31', '2021-11-28 10:26:31');

-- --------------------------------------------------------

--
-- Table structure for table `galleries`
--

CREATE TABLE `galleries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `galleries`
--

INSERT INTO `galleries` (`id`, `name`, `image_id`, `description`, `status`, `slag`, `created_at`, `updated_at`) VALUES
(5, NULL, 102, NULL, 'active', '9XW0MwSB', '2021-09-20 17:29:59', '2021-09-20 17:29:59'),
(7, NULL, 102, NULL, 'active', '7Q7Y6OQW', '2021-09-20 17:30:49', '2021-09-20 17:30:49'),
(9, NULL, 161, NULL, 'active', 'V3GVB4CQ', '2021-10-02 07:53:42', '2021-10-02 07:53:42'),
(11, NULL, 161, NULL, 'active', 'U4ohewsE', '2021-10-02 07:54:20', '2021-10-02 07:54:20'),
(16, NULL, 166, NULL, 'active', 'LbEy4z0B', '2021-10-25 06:01:08', '2021-10-25 06:01:08'),
(17, NULL, 167, NULL, 'active', 'W8LQP6c5', '2021-10-25 06:01:26', '2021-10-25 06:01:26'),
(18, NULL, 169, NULL, 'active', 'FrXIhT1p', '2021-10-25 06:01:46', '2021-10-25 06:01:46'),
(19, NULL, 170, NULL, 'active', 'Kcaavoaz', '2021-10-25 06:01:57', '2021-10-25 06:01:57');

-- --------------------------------------------------------

--
-- Table structure for table `links`
--

CREATE TABLE `links` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `facebook` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `whatsapp` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `youtube` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `links`
--

INSERT INTO `links` (`id`, `facebook`, `whatsapp`, `instagram`, `twitter`, `youtube`, `linkedin`, `status`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'https://www.facebook.com/RayTelevision', NULL, 'https://www.facebook.com/RayTelevision', 'https://www.facebook.com/RayTelevision', 'https://www.youtube.com/c/RayTVofficial', 'https://www.facebook.com/RayTelevision', 'inactive', 'eQonO5F3', '2021-08-05 08:13:19', '2021-12-16 15:33:42');

-- --------------------------------------------------------

--
-- Table structure for table `lives`
--

CREATE TABLE `lives` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `link` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
(0, '2021_10_18_114321_create_lives_table', 2),
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2021_06_20_125739_create_galleries_table', 1),
(5, '2021_06_20_133207_create_links_table', 1),
(6, '2021_06_20_163248_create_videos_table', 1),
(7, '2021_06_24_125809_create_categories_table', 1),
(8, '2021_06_25_110111_create_post_images_table', 1),
(9, '2021_06_25_141526_create_settings_table', 1),
(10, '2021_06_26_125857_create_posts_table', 1),
(11, '2021_06_27_040753_create_tags_table', 1),
(12, '2021_06_27_045525_create_new_table_for_post_cat_relation', 1),
(13, '2021_06_28_061606_create_adspositions_table', 1),
(14, '2021_06_29_112146_create_ads_table', 1),
(15, '2021_06_30_200333_create_feedback_table', 1),
(16, '2021_08_01_080831_create_aboutuses_table', 1),
(17, '2021_08_01_081406_create_contactuses_table', 1),
(18, '2021_08_01_081428_create_privacypolicies_table', 1),
(19, '2021_08_02_112938_create_termsandconditions_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `nepaliprices`
--

CREATE TABLE `nepaliprices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fine_gold` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tejabi_gold` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `silver` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `petrol` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `diesel` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kerosen` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lpgas` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wticrude` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brentcrude` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `naturalgas` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `heatingoil` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opecbasket` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extraone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extratwo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extratheree` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extrafour` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extrafive` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nepaliprices`
--

INSERT INTO `nepaliprices` (`id`, `fine_gold`, `tejabi_gold`, `silver`, `petrol`, `diesel`, `kerosen`, `lpgas`, `wticrude`, `brentcrude`, `naturalgas`, `heatingoil`, `opecbasket`, `extraone`, `extratwo`, `extratheree`, `extrafour`, `extrafive`, `created_at`, `updated_at`) VALUES
(2, '925', '758', '968', '454', '587', '452', '157', '857', '487', '459', '224', '165', NULL, NULL, NULL, NULL, NULL, '2021-08-05 01:15:19', '2021-08-05 01:21:02');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_title` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_content` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_export` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_tags` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_keywords` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_author` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_view` int(11) NOT NULL DEFAULT 0,
  `post_share` int(11) NOT NULL DEFAULT 0,
  `post_status` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT 'active',
  `post_slug` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `feature_time` timestamp NULL DEFAULT NULL,
  `is_main` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `post_title`, `post_content`, `post_export`, `post_tags`, `post_keywords`, `post_author`, `post_view`, `post_share`, `post_status`, `post_slug`, `image_id`, `created_at`, `updated_at`, `is_featured`, `feature_time`, `is_main`) VALUES
(1, 'आजदेखि आधारभूत र माध्यमिक तहका विद्यालय बन्द', '<p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">काेभिड-१९ काे संक्रमण उकालाे लाग्न थालेपछि सरकारले आजदेखि आधारभूत र माध्यमिक तहका विद्यालय १५ माघसम्मका लागि बन्द गरेकाे छ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">२५ पुसकाे सिसिएमसिसीकाे सिफारिस र त्यसकाे भाेलिपल्ट शिक्षा मन्त्रालयकाे निर्णयअनुसार आजदेखि लागू हुनेगरी देशभरका ३५ हजार विद्यालयमा पठनपाठन बन्द भएकाे हाे।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">विश्वविद्यालय र शैक्षिक प्रतिष्ठानको पठनपाठनका विषयमा भने कुनै निर्णय भएको छैन । यद्यपि परीक्षाका कार्यक्रम भने जनस्वास्थ्य मापदण्ड अपनाएर सञ्चालन गर्न भनिएकाे छ। बिदाको अवधिमा विद्यालयहरूले सिकाइ सहजीकरण निर्देशिका, २०७७ अनुसार विद्यार्थीको सिकाइमा आवश्यक सहजीकरणको प्रबन्ध मिलाउन शिक्षा मन्त्रालयले आग्रह गरेको छ।</p><p style=\"outline: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">सिसिएमसिसीका प्रवक्ता सुनिता नेपाल बालबालिकामा काेभिडकाे जाेखिम बढेपछि यस्ताे निर्णय लिनुपरेकाे बताउँछिन्। साथै शिक्षा मन्त्रालयले बिदाकाे अवधिमा १२ देखि १७ वर्ष उमेर समूहका विद्यार्थीलाई सबै स्थानीय तहमा खोप लगाउन स्वास्थ्य मन्त्रालयलाई अनुराेध गरेकाे छ। ललितपुरमा आजदेखि बालबालिकालाई खाेप लगाइँदैछ।</p><p style=\"outline: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\"><img src=\"data:image/png;base64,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\" style=\"width: 100%;\" data-filename=\"gorkhali-news-01.png\"><br></p>', NULL, NULL, NULL, '19', 47, 0, 'active', 'OF7prM-2022-01-13-023545', 386, '2022-01-13 14:35:45', '2022-06-21 13:11:37', 0, NULL, 0);
INSERT INTO `posts` (`id`, `post_title`, `post_content`, `post_export`, `post_tags`, `post_keywords`, `post_author`, `post_view`, `post_share`, `post_status`, `post_slug`, `image_id`, `created_at`, `updated_at`, `is_featured`, `feature_time`, `is_main`) VALUES
(2, 'सकेसम्म सहमतिको आधारमा नेतृत्व चुन्छौं : देउवा सकेसम्म सहमतिको आधारमा नेतृत्व चुन्छौं : देउवा', '<p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">प्रधानमन्त्री शेरबहादुर देउवाले सर्वदलीय बैठक नबोलाएको सञ्चार तथा सूचना प्रविधिमन्त्री एवम् सरकारका प्रवक्ता ज्ञानेन्द्रबहादुर कार्कीले बताएका छन् ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">प्रधानमन्त्रीले शनिबारका लागि&nbsp;<a href=\"https://www.onlinekhabar.com/2022/01/1068695\" target=\"_blank\" rel=\"noopener\" style=\"outline: 0px; margin: 0px; padding: 0px; color: rgb(51, 51, 51); text-decoration: none; border: 0px; font-style: inherit; font-variant: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; transition: all 0.3s ease-in-out 0s; display: inline;\">सर्वदलीय बैठक बोलाए</a>को समाचार आएपछि प्रवक्ता कार्कीले भने प्रधानमन्त्रीले बैठक नै नबोलाएको बताए । ‘सर्वदलीय बैठक प्रधानमन्त्रीले बोलाउनुभएकै छैन । कसरी समाचार मिडियामा आयो ?’ प्रवक्ता कार्कीले भने ।</p><p style=\"outline: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">प्रधानमन्त्रीले पाँच दलीय गठबन्धनबीच छलफल गररहेको प्रवक्ता कार्कीको भनाइ छ । संसद खुलाउने र आगामी स्थानीय तहको चुनावलगायतका विषयमा आवश्यक परे छलफलपछि सर्वदलीय बैठक बोलाउने उनले बताए ।</p>', NULL, NULL, NULL, '19', 37, 0, 'active', 'HPP1tY-2022-01-22-014530', 384, '2022-01-22 13:45:30', '2022-06-27 10:58:31', 0, NULL, 1),
(3, 'नेपाली नर्स बेलायत पठाउन श्रम सम्झौता गर्दै सरकार', '<p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">सरकारले बेलायतसँग श्रम सम्झौता गरी रोजगारीका लागि नेपाली नर्स पठाउने तयारीलाई अन्तिम चरणमा पुर्याएको बताएको छ ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">श्रम, रोजगार तथा सामाजिक सुरक्षामन्त्री कृष्णकुमार श्रेष्ठले काम, पारिश्रमिक तथा सेवासुविधाका हिसाबले आकर्षक तथा सुरक्षित गन्तव्य मुलुक खोजी गर्ने क्रममा बेलायतसँग श्रम सम्झौता गर्ने तयारी अन्तिम चरणमा पुगेको बताएका हुन् ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">शुक्रबार दुई पक्षबीच भएको औपचारिक छलफलबाट बेलायतसँग श्रम सम्झौता गरी रोजगारीका लागि नेपाली नर्स पठाउने समझदारी भएको उनले बताएका छन् । नेपालबाट श्रम, परराष्ट्र, कानुन मन्त्रालय र चिकित्सा शिक्षा आयोगका प्रतिनिधि तथा बेलायतको स्वास्थ्य विभाग, राष्ट्रिय स्वास्थ्य सेवा र नेपालस्थित दुतावासका अधिकारीहरु सम्मिलित पहिलो वैठकले एक साताभित्र श्रम सम्झौता (एमओयु)को मस्यौदा तयार गर्ने सहमति समेत भएको मन्त्री श्रेष्ठको दाबी छ ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">नेपाल र बेलायतबीच सरकारी स्तर (जीटूजी)बाट मात्र नेपाली नर्स रोजगारीका लागि बेलायत पठाउने सहमति भएको उनले बताएका छन् । नेपालका नर्सिङ कलेजको क्षमता बढाउन बेलायत सरकारले सहयोग गर्ने छ । त्यसका लागि&nbsp; छात्रवृत्ति दिएर नेपालमा नर्स उत्पादनमा सहयोग गर्ने प्रतिवद्धता बेलायत सरकारले जनाएको श्रमिमन्त्री श्रेष्ठको भनाइ छ ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">रोजगार सम्झौताको अवधि पाँच वर्षको हुने नेपालले प्रस्ताव गरेको छ । रोजगारीका लागि बेलायत जाने नर्सले कुनै पनि शुल्क बुझाउनु पर्दैन । छनोट भएका नर्सले बेलायत गएपछि बेलायतको स्वास्थ्य काउन्सिलले लिने परीक्षा उत्तीर्ण गर्नुपर्ने छ । यद्यपि, उक्त अवधिमा पनि सहायक नर्सको रुपमा रोजगारी भने सुनिश्चित हुने बताइएको छ ।</p><p style=\"outline: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">रोजगारदाता र कामदार स्रोत मुलुकबीचको श्रम सम्झौतालाई आप्रवासी कामदारको हित सुनिश्चित गर्ने प्रभावकारी उपाय मानिन्छ । बेलायतसँग हुने श्रम सम्झौता ऐतिहासिक उपलब्धी हुने सरकारको बुझाइ छ ।</p>', NULL, NULL, NULL, '19', 25, 0, 'active', '6J1KTn-2022-01-22-014857', 381, '2022-01-22 13:48:57', '2022-06-13 23:29:14', 0, NULL, 0),
(4, 'स्वेच्छाचारी खेलकुद संघलाई ऐनको डण्डा', '<p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">नेपालले अहिलेसम्म ओलम्पिक गेम्समा पदकको खाता खोल्न सकेको छैन । सोझै छनोट चरण पार गरेर ओलम्पिक खेल्नसमेत नेपाललाई फलामको चिउरा चपाए सरह छ ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">नेपालबाट ओलम्पिकमा सोझै छनोट भएर प्रतिस्पर्धा गर्नेमा तेक्वान्दोकी संगीता वैद्य र तेक्वान्दोकै दीपक विष्ट दुई जना मात्र हुनुहुन्छ । अन्यथा नेपालको ओलम्पिक सहभागिता आयोजकले उपलब्ध गराउने ‘वाइल्ड कार्ड’को सहारा हो । एसियाली खेलकुदमा पनि नेपालको अवस्था दयनीय छ ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">यसरी नगन्य खेलले अन्तर्राष्ट्रिय एरिनामा सफलमा हात पारे पनि नेपालमा खेलकुद संघको हुल भने गनेर नभ्याउने छ । नेपाली खेलकुदको कार्यकारी निकाय राष्ट्रिय खेलकुद परिषद् (राखेप) मा संघ दर्ता गर्ने र पदाधिकारीको रुपमा वर्षौंसम्म अखडा जमाउने प्रवृति दिन प्रतिदिन बढ्दो रहेको राखेप अन्तर्गत संघसंस्था समन्वय शाखाका प्रमुख सरोजकुमार पोखरेल बताउनुहुन्छ ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">‘राखेपमा अहिले एक सय ८३ वटा राष्ट्रिय खेलकुद संघ दर्ता भएका छन् । ती खेलकुद संघले के कस्तो गतिविधि गरिरहेका छन्, पत्तो हुँदैन । संघले हरेक वर्ष खेलकुद प्रतियोगिता आयोजना, खेलाडी उत्पादन, प्रगति विवरण, वार्षिक साधारण सभा, अडिट रिपोर्ट सार्वजनिक, पेस्की फस्र्यौट, चार–चार वर्षमा चुनावी साधारणसभा गर्नुपर्ने प्रावधान छ’, पोखरेल भन्नुहुन्छ, ‘यस्ता प्रावधानलाई अक्षरस पालना गर्ने संघ पाउन गाह्रो छ ।’</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">अधिकांश संघका पदाधिकारीले दुई कार्यकाल पूरा गरे पनि चुनावी साधारणसभा गर्न तत्परता नदेखाएको पोखरेलको भनाइ छ । ‘खेलकुदमा संघ दर्ता गर्न लालायित हुने क्रम बढ्दो छ । संघका पदाधिकारी आफूलाई खेलकुदमा स्वयंसेवक बन्न आएको बताउने गर्छन्’, पोखरेल भन्नुहुन्छ, ‘आफै ठूलो खर्च गरिरहेको गुनासो पनि गर्छन् । तर, पद छाड्न मान्दैनन् । अझ श्रीमान्ले छाडेपछि श्रीमती वा परिवारका अन्य व्यक्तिलाई संघको पदाधिकारी बनाउने चलन मौलाउँदो छ । खेलकुदमा किन यस्तो हुन्छ ? यो खोजीको विषय हो ।’ खेलकुद विदेश सयर र उपल्लो ओहोदामा रहेका व्यक्तिसँगको भेटघाटका लागि राम्रो माध्यम भएकोले एक पटक संघको पदाधिकारी बनेको व्यक्ति सधैँ खेलकुद संघमा टाँसिएर बसिरहेको पोखरेलको बुझाइछ ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\"><img src=\"https://i0.wp.com/gorkhapatraonline.com/laravel-filemanager/photos/shares/Design/sports.gif?ssl=1\" alt=\"\" data-recalc-dims=\"1\" class=\"jetpack-lazy-image jetpack-lazy-image--handled\" data-lazy-loaded=\"1\" loading=\"eager\" style=\"outline: 0px; margin: 0px; padding: 0px; border: 0px; height: auto; max-width: 100%; font: inherit;\"></p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\"><span style=\"outline: 0px; margin: 0px; padding: 0px; font: inherit; border: 0px;\">कस्तो छ कानुनी प्रावधान</span><br style=\"outline: 0px; margin: 0px; padding: 0px;\">राष्ट्रिय खेलकुद विकास ऐन, २०७७ बनेपछि खेलकुद संघको गठन प्रक्रियासमेत फरक हुँदा समयमा निर्वाचन नगरी बसेका संघलाई अहिले चिठ्ठा परेको छ । यसअघि २०४८ सालको खेलकुद विकास ऐनमा खेलकुद संघ दर्ता हुन राखेपमा दर्ता भएपछि कम्तीमा १५ वटा जिल्लामा शाखा हुनुपर्ने प्रावधान थियो ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">नयाँ ऐन २०७७ मा राष्ट्रिय संघ हुन स्थानीय तह (गाउँ–नगर) देखि जिल्ला, क्षेत्र हुँदै केन्द्रमा पुग्नुपर्ने प्रावधान राखिएको छ । राष्ट्रिय संघ दर्ता हुन जिल्लाका चार वटा गाउँपालिका वा नगरपालिकामा संघ दर्ता भएपछि जिल्ला संघ बन्नेछ । त्यसपछि कम्तिमा पाँच वटा जिल्ला संघ गठन भएपछि प्रदेश संघ गठन गर्न सकिनेछ । सात प्रदेशमध्ये कम्तीमा चार प्रदेशमा प्रदेश संघ बनेपछि मात्र त्यस संघले केन्द्रीय (राष्ट्रिय) संघको मान्यता पाउनेछ ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\"><span style=\"outline: 0px; margin: 0px; padding: 0px; font: inherit; border: 0px;\">असारदेखि ऐनको डण्डा</span><br style=\"outline: 0px; margin: 0px; padding: 0px;\">नयाँ राष्ट्रिय खेलकुद विकास ऐन, २०७७ आगामी असार १७ गतेदेखि लागु हुनेछ । त्यसपछि नियममा नरहने सबै संघ स्वतः खारेज हुने पोखरेलको भनाइ छ । ‘कतिपय संघले आफूखुशी साधारणसभा गरेका छन् । तर प्रक्रिया नपुगेको संघले मान्यता पाउँदैन’, पोखरेल भन्नुहुन्छ, ‘तेक्वान्दो संघले हालै चितवनमा गरेको निर्वाचित साधारण सभालाई पनि राखेपले मान्यता दिएको छैन ।’</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">राष्ट्रलाई पदक दिलाउने राष्ट्रिय गौरवका संघलाई राखेपले वार्षिक साधारणसभा गर्न दिएको र उसको कार्यक्रमलाई नियमितता प्रदान गरेको जानकारी पोखरेलले दिनुभयो । पोखरेलले भन्नुभयो, ‘खेलाडी अन्तर्राष्ट्रिय प्रतियोगितामा भाग लिन विदेश जानबाट बन्चित हुने देखिएपछि केही संघलाई सहजीकरण गरेका हौँ । लामो समयदेखि संघमा अखडा जमाएर बसेका पदाधिकारीलाई असारसम्म राहत मिलेको छ । तर असारपछि ऐनको डण्डा लाग्नेछ । त्यसपछि मनखुशी गर्ने संघको राखेपले लगत कट्टा गर्नेछ ।’</p><p style=\"outline: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">राखेपका नवनियुक्त सदस्य सचिव टंकलाल घिसिङले लामो समयदेखि साधारणसभा नगरी निस्क्रिय रहेका संघलाई ऐनको आधारमा ट्रयाकमा ल्याउने बताउनुभयो । यसअघि केशवकुमार विष्ट राखेपको सदस्य सचिव हुँदा निस्क्रिय रहेका र एउटै प्रकृतिका २५ वटा राष्ट्रिय खेल संघ खारेज भएका थिए ।</p>', NULL, NULL, NULL, '19', 27, 0, 'active', 'EDL3bk-2022-01-22-015559', 380, '2022-01-22 13:55:59', '2022-06-16 23:39:04', 0, NULL, 0),
(5, 'सकेसम्म सहमतिको आधारमा नेतृत्व चुन्छौं : देउवा', '<p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">प्रधानमन्त्री एवम् नेपाली कांग्रेसका सभापति एवम् शेरबहादुर देउवाले पार्टीको १४औं महाधिवेशनमा सकेसम्म सहमतिको आधारमा नेतृत्व चयन गर्ने बताएका छन् । सहमति नभए प्रजातान्त्रिक प्रक्रियाबाट प्रतिस्पर्धामा जाने उनले बताए ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">सहमहामन्त्री महामन्त्री डा. प्रकाशहरण महतले लेखेको पुस्तक बिहीबार काठमाडौंमा विमोचन गर्दै प्रधानमन्त्री देउवाले प्रतिस्पर्धामा हुने जितहारलाई स्वाभाविक रुपमा लिएर कुनै पनि प्रकारको कटुता नराख्न आह्वान गरे ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">देउवाले भने, ‘हामी भरसक सहमतिको आधारमा अगाडि जान्छौं । केही लागेन भने प्रजातान्त्रिक तरिकाले प्रतिस्पर्धा पनि होला । प्रतिस्पर्धामा जितहार हुन्छ । हार्नेले जित्नेलाई सहयोग गर्ने, जित्नेले हार्नेको सहयोग लिने । यसलाई सामान्य प्रक्रियालाई लिएर कुनै पनि प्रकारको कटुता, मनोमालिन्य, असहिष्णुता नआओस् ।’</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">महाधिवेशनमा भाग लिन उत्साहपूर्वक काठमाडौं आएका नेता-कार्यकर्ताहरू उस्तै उत्साह बोेकेर जिल्ला फर्किने र आगामी चुनावमा नेपाली कांग्रेसलाई बहुमत प्राप्त पार्टी बनाउने कार्यमा लाग्न सभापति देउवाले आह्वान गरे ।</p><p style=\"outline: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">१४औं महाधिवेशन नेपाली कांग्रेस र प्रजातान्त्रिक भविष्यका लागि पनि अत्यन्त महत्वपूर्ण रहेको बताउँदै सभापति देउवाले भने, ‘यसलाई सफल पारेर फर्किएर यो पार्टीलाई बलियो बनाएर कांग्रेसलाई बहुमत पार्टी बनाउन लाग्न साथीहरू लाग्नेछन् ।’</p>', NULL, NULL, NULL, '19', 115, 0, 'active', 'cv0LQT-2022-01-22-020029', 379, '2022-01-22 14:00:29', '2022-06-19 17:47:49', 0, NULL, 1),
(6, 'वीपी प्रतिष्ठानमा थप दुई जना संक्रमितको मृत्यु', '<p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"outline: 0px; margin-bottom: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"outline: 0px; padding: 10px 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit; font-size: 16px; line-height: 26px; font-family: karma, serif; text-align: justify; color: rgb(34, 34, 34);\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।</p>', NULL, NULL, NULL, '19', 2341, 2222, 'active', 'ktC0Fh-2022-01-22-021509', 378, '2022-01-22 14:15:09', '2022-06-25 23:57:02', 1, NULL, 1),
(7, 'सकेसम्म सहमतिको आधारमा नेतृत्व चुन्छौं : देउवा सकेसम्म सहमतिको आधारमा नेतृत्व चुन्छौं : देउवा', '<p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।</p>', 'राष्ट्रिय सभा निर्वाचनको तयारी पूरा, भोलि बिहान ९ बजेदेखि मतदान', '[{\"value\":\"COVID\"}]', NULL, '19', 14, 0, 'active', 'e2ODU4-2022-06-01-110003', 387, '2022-06-01 05:15:03', '2022-06-21 13:08:48', 0, NULL, 0),
(8, 'सकेसम्म सहमतिको आधारमा नेतृत्व चुन्छौं : देउवा सकेसम्म सहमतिको आधारमा नेतृत्व चुन्छौं : देउवा', '<p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।धरानस्थित बीपी कोइराला स्वास्थ्य विज्ञान प्रतिष्ठानमा दुईजना कोरोना संक्रमितको मृत्यु भएको छ।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">उपचारको क्रममा शुक्रबार दुईजना कोरोना संक्रमितको मृत्यु भएको अस्पताल प्रशासनले जनाएको छ। मृत्यु हुने दुबै सिरहाका हुन्।</p><p style=\"margin-bottom: 0px; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">सिरहाका ८० वर्षीय पुरुष र ६६ वर्षीय महिलाको उपचारको क्रममा मृत्यु भएको प्रतिष्ठानका सहप्रवक्ता डा।चुडामणी पोखरेलले जानकारी दिए।</p><p style=\"margin-bottom: 1rem; padding: 10px 0px; border: 0px; font-size: 16px; color: rgb(34, 34, 34); text-align: justify; font-family: karma, serif; line-height: 26px; outline: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-stretch: inherit;\">मृतक दुबै दीर्घरोगी रहेका उपचारमा संलग्न चिकित्सकले बताएका छन्।</p>', 'राष्ट्रिय सभा निर्वाचनको तयारी पूरा, भोलि बिहान ९ बजेदेखि मतदान', '[{\"value\":\"Youth\"}]', NULL, '19', 59, 0, 'active', 'NHQnvn-2022-06-01-110238', 390, '2022-06-01 05:17:38', '2022-06-19 17:47:34', 0, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `post_categories`
--

CREATE TABLE `post_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `post_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `post_categories`
--

INSERT INTO `post_categories` (`id`, `category_id`, `post_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL),
(2, 1, 2, NULL, NULL),
(3, 19, 2, NULL, NULL),
(4, 20, 2, NULL, NULL),
(5, 4, 2, NULL, NULL),
(6, 5, 2, NULL, NULL),
(8, 7, 2, NULL, NULL),
(9, 9, 2, NULL, NULL),
(10, 10, 2, NULL, NULL),
(11, 11, 2, NULL, NULL),
(19, 21, 2, NULL, NULL),
(20, 1, 3, NULL, NULL),
(21, 19, 3, NULL, NULL),
(22, 20, 3, NULL, NULL),
(23, 4, 3, NULL, NULL),
(24, 5, 3, NULL, NULL),
(26, 7, 3, NULL, NULL),
(27, 9, 3, NULL, NULL),
(28, 10, 3, NULL, NULL),
(29, 11, 3, NULL, NULL),
(37, 21, 3, NULL, NULL),
(38, 1, 4, NULL, NULL),
(39, 19, 4, NULL, NULL),
(40, 20, 4, NULL, NULL),
(41, 4, 4, NULL, NULL),
(42, 5, 4, NULL, NULL),
(44, 7, 4, NULL, NULL),
(45, 9, 4, NULL, NULL),
(46, 10, 4, NULL, NULL),
(47, 11, 4, NULL, NULL),
(50, 21, 4, NULL, NULL),
(51, 1, 5, NULL, NULL),
(52, 19, 5, NULL, NULL),
(53, 20, 5, NULL, NULL),
(54, 4, 5, NULL, NULL),
(55, 5, 5, NULL, NULL),
(57, 7, 5, NULL, NULL),
(58, 9, 5, NULL, NULL),
(59, 10, 5, NULL, NULL),
(60, 11, 5, NULL, NULL),
(65, 21, 5, NULL, NULL),
(66, 21, 6, NULL, NULL),
(67, 1, 7, NULL, NULL),
(68, 1, 8, NULL, NULL),
(69, 19, 8, NULL, NULL),
(70, 20, 8, NULL, NULL),
(71, 4, 8, NULL, NULL),
(72, 5, 8, NULL, NULL),
(74, 7, 8, NULL, NULL),
(75, 9, 8, NULL, NULL),
(76, 10, 8, NULL, NULL),
(77, 11, 8, NULL, NULL),
(85, 21, 8, NULL, NULL),
(87, 23, 8, NULL, NULL),
(88, 1, 9, NULL, NULL),
(89, 1, 10, NULL, NULL),
(90, 20, 10, NULL, NULL),
(91, 4, 10, NULL, NULL),
(92, 5, 10, NULL, NULL),
(93, 6, 10, NULL, NULL),
(94, 7, 10, NULL, NULL),
(95, 21, 10, NULL, NULL),
(96, 22, 10, NULL, NULL),
(97, 1, 11, NULL, NULL),
(98, 4, 11, NULL, NULL),
(99, 1, 12, NULL, NULL),
(100, 4, 12, NULL, NULL),
(101, 1, 13, NULL, NULL),
(102, 19, 13, NULL, NULL),
(103, 4, 13, NULL, NULL),
(104, 11, 13, NULL, NULL),
(105, 18, 13, NULL, NULL),
(106, 1, 14, NULL, NULL),
(107, 19, 14, NULL, NULL),
(108, 4, 14, NULL, NULL),
(109, 11, 14, NULL, NULL),
(110, 18, 14, NULL, NULL),
(111, 1, 15, NULL, NULL),
(112, 19, 15, NULL, NULL),
(113, 4, 15, NULL, NULL),
(114, 11, 15, NULL, NULL),
(115, 18, 15, NULL, NULL),
(116, 1, 16, NULL, NULL),
(117, 19, 16, NULL, NULL),
(118, 11, 16, NULL, NULL),
(119, 12, 16, NULL, NULL),
(120, 13, 16, NULL, NULL),
(121, 14, 16, NULL, NULL),
(122, 15, 16, NULL, NULL),
(123, 16, 16, NULL, NULL),
(124, 17, 16, NULL, NULL),
(125, 18, 16, NULL, NULL),
(126, 1, 17, NULL, NULL),
(127, 19, 17, NULL, NULL),
(128, 4, 17, NULL, NULL),
(129, 11, 17, NULL, NULL),
(130, 18, 17, NULL, NULL),
(131, 1, 18, NULL, NULL),
(132, 19, 18, NULL, NULL),
(133, 4, 18, NULL, NULL),
(134, 11, 18, NULL, NULL),
(135, 18, 18, NULL, NULL),
(136, 1, 19, NULL, NULL),
(137, 19, 19, NULL, NULL),
(138, 4, 19, NULL, NULL),
(139, 11, 19, NULL, NULL),
(140, 18, 19, NULL, NULL),
(141, 1, 20, NULL, NULL),
(142, 19, 20, NULL, NULL),
(143, 11, 20, NULL, NULL),
(144, 1, 21, NULL, NULL),
(145, 19, 21, NULL, NULL),
(146, 4, 21, NULL, NULL),
(147, 11, 21, NULL, NULL),
(148, 12, 21, NULL, NULL),
(149, 13, 21, NULL, NULL),
(150, 14, 21, NULL, NULL),
(151, 15, 21, NULL, NULL),
(152, 16, 21, NULL, NULL),
(153, 17, 21, NULL, NULL),
(154, 18, 21, NULL, NULL),
(155, 1, 22, NULL, NULL),
(156, 19, 22, NULL, NULL),
(157, 11, 22, NULL, NULL),
(158, 16, 22, NULL, NULL),
(159, 29, 22, NULL, NULL),
(160, 1, 23, NULL, NULL),
(161, 19, 23, NULL, NULL),
(162, 4, 23, NULL, NULL),
(163, 10, 23, NULL, NULL),
(164, 11, 23, NULL, NULL),
(165, 18, 23, NULL, NULL),
(166, 1, 24, NULL, NULL),
(167, 19, 24, NULL, NULL),
(168, 4, 24, NULL, NULL),
(169, 11, 24, NULL, NULL),
(170, 12, 24, NULL, NULL),
(171, 13, 24, NULL, NULL),
(172, 14, 24, NULL, NULL),
(173, 15, 24, NULL, NULL),
(174, 16, 24, NULL, NULL),
(175, 17, 24, NULL, NULL),
(176, 18, 24, NULL, NULL),
(177, 1, 25, NULL, NULL),
(178, 19, 25, NULL, NULL),
(179, 11, 25, NULL, NULL),
(180, 12, 25, NULL, NULL),
(181, 13, 25, NULL, NULL),
(182, 14, 25, NULL, NULL),
(183, 15, 25, NULL, NULL),
(184, 16, 25, NULL, NULL),
(185, 17, 25, NULL, NULL),
(186, 18, 25, NULL, NULL),
(187, 29, 25, NULL, NULL),
(188, 1, 26, NULL, NULL),
(189, 11, 26, NULL, NULL),
(190, 12, 26, NULL, NULL),
(191, 13, 26, NULL, NULL),
(192, 14, 26, NULL, NULL),
(193, 15, 26, NULL, NULL),
(194, 16, 26, NULL, NULL),
(195, 17, 26, NULL, NULL),
(196, 18, 26, NULL, NULL),
(197, 1, 27, NULL, NULL),
(198, 19, 27, NULL, NULL),
(199, 4, 27, NULL, NULL),
(200, 6, 27, NULL, NULL),
(201, 11, 27, NULL, NULL),
(202, 18, 27, NULL, NULL),
(203, 1, 28, NULL, NULL),
(204, 11, 28, NULL, NULL),
(205, 12, 28, NULL, NULL),
(206, 13, 28, NULL, NULL),
(207, 14, 28, NULL, NULL),
(208, 15, 28, NULL, NULL),
(209, 16, 28, NULL, NULL),
(210, 17, 28, NULL, NULL),
(211, 18, 28, NULL, NULL),
(212, 1, 29, NULL, NULL),
(213, 11, 29, NULL, NULL),
(214, 12, 29, NULL, NULL),
(215, 13, 29, NULL, NULL),
(216, 14, 29, NULL, NULL),
(217, 15, 29, NULL, NULL),
(218, 16, 29, NULL, NULL),
(219, 17, 29, NULL, NULL),
(220, 18, 29, NULL, NULL),
(221, 29, 29, NULL, NULL),
(222, 1, 30, NULL, NULL),
(223, 19, 30, NULL, NULL),
(224, 11, 30, NULL, NULL),
(225, 12, 30, NULL, NULL),
(226, 13, 30, NULL, NULL),
(227, 14, 30, NULL, NULL),
(228, 15, 30, NULL, NULL),
(229, 16, 30, NULL, NULL),
(230, 17, 30, NULL, NULL),
(231, 18, 30, NULL, NULL),
(232, 1, 31, NULL, NULL),
(233, 11, 31, NULL, NULL),
(234, 12, 31, NULL, NULL),
(235, 13, 31, NULL, NULL),
(236, 14, 31, NULL, NULL),
(237, 15, 31, NULL, NULL),
(238, 16, 31, NULL, NULL),
(239, 17, 31, NULL, NULL),
(240, 18, 31, NULL, NULL),
(241, 5, 33, NULL, NULL),
(242, 11, 33, NULL, NULL),
(243, 1, 34, NULL, NULL),
(244, 29, 34, NULL, NULL),
(245, 1, 35, NULL, NULL),
(246, 29, 35, NULL, NULL),
(247, 1, 36, NULL, NULL),
(248, 19, 36, NULL, NULL),
(249, 6, 36, NULL, NULL),
(250, 11, 36, NULL, NULL),
(251, 1, 37, NULL, NULL),
(252, 19, 37, NULL, NULL),
(253, 6, 37, NULL, NULL),
(254, 11, 37, NULL, NULL),
(255, 1, 38, NULL, NULL),
(256, 19, 38, NULL, NULL),
(257, 11, 38, NULL, NULL),
(258, 18, 38, NULL, NULL),
(259, 1, 39, NULL, NULL),
(260, 19, 39, NULL, NULL),
(261, 11, 39, NULL, NULL),
(262, 18, 39, NULL, NULL),
(263, 1, 40, NULL, NULL),
(264, 19, 40, NULL, NULL),
(265, 11, 40, NULL, NULL),
(266, 18, 40, NULL, NULL),
(267, 1, 41, NULL, NULL),
(268, 19, 41, NULL, NULL),
(269, 11, 41, NULL, NULL),
(270, 12, 41, NULL, NULL),
(271, 13, 41, NULL, NULL),
(272, 14, 41, NULL, NULL),
(273, 15, 41, NULL, NULL),
(274, 16, 41, NULL, NULL),
(275, 17, 41, NULL, NULL),
(276, 18, 41, NULL, NULL),
(277, 1, 42, NULL, NULL),
(278, 11, 42, NULL, NULL),
(279, 12, 42, NULL, NULL),
(280, 13, 42, NULL, NULL),
(281, 14, 42, NULL, NULL),
(282, 15, 42, NULL, NULL),
(283, 16, 42, NULL, NULL),
(284, 17, 42, NULL, NULL),
(285, 18, 42, NULL, NULL),
(286, 1, 43, NULL, NULL),
(287, 20, 43, NULL, NULL),
(288, 21, 43, NULL, NULL),
(289, 1, 44, NULL, NULL),
(290, 19, 44, NULL, NULL),
(291, 11, 44, NULL, NULL),
(292, 12, 44, NULL, NULL),
(293, 13, 44, NULL, NULL),
(294, 14, 44, NULL, NULL),
(295, 15, 44, NULL, NULL),
(296, 16, 44, NULL, NULL),
(297, 17, 44, NULL, NULL),
(298, 18, 44, NULL, NULL),
(299, 11, 45, NULL, NULL),
(300, 12, 45, NULL, NULL),
(301, 13, 45, NULL, NULL),
(302, 14, 45, NULL, NULL),
(303, 15, 45, NULL, NULL),
(304, 16, 45, NULL, NULL),
(305, 17, 45, NULL, NULL),
(306, 18, 45, NULL, NULL),
(307, 31, 45, NULL, NULL),
(308, 1, 46, NULL, NULL),
(309, 19, 46, NULL, NULL),
(310, 4, 46, NULL, NULL),
(311, 12, 46, NULL, NULL),
(312, 1, 47, NULL, NULL),
(313, 19, 47, NULL, NULL),
(314, 11, 47, NULL, NULL),
(315, 12, 47, NULL, NULL),
(316, 13, 47, NULL, NULL),
(317, 14, 47, NULL, NULL),
(318, 15, 47, NULL, NULL),
(319, 16, 47, NULL, NULL),
(320, 17, 47, NULL, NULL),
(321, 18, 47, NULL, NULL),
(322, 1, 48, NULL, NULL),
(323, 19, 48, NULL, NULL),
(324, 4, 48, NULL, NULL),
(325, 11, 48, NULL, NULL),
(326, 18, 48, NULL, NULL),
(327, 1, 49, NULL, NULL),
(328, 19, 49, NULL, NULL),
(329, 11, 49, NULL, NULL),
(330, 18, 49, NULL, NULL),
(331, 29, 49, NULL, NULL),
(332, 1, 50, NULL, NULL),
(333, 19, 50, NULL, NULL),
(334, 20, 50, NULL, NULL),
(335, 11, 50, NULL, NULL),
(336, 12, 50, NULL, NULL),
(337, 13, 50, NULL, NULL),
(338, 14, 50, NULL, NULL),
(339, 15, 50, NULL, NULL),
(340, 16, 50, NULL, NULL),
(341, 17, 50, NULL, NULL),
(342, 18, 50, NULL, NULL),
(343, 21, 50, NULL, NULL),
(344, 1, 51, NULL, NULL),
(345, 19, 51, NULL, NULL),
(346, 11, 51, NULL, NULL),
(347, 18, 51, NULL, NULL),
(348, 1, 52, NULL, NULL),
(349, 19, 52, NULL, NULL),
(350, 11, 52, NULL, NULL),
(351, 12, 52, NULL, NULL),
(352, 1, 53, NULL, NULL),
(353, 19, 53, NULL, NULL),
(354, 11, 53, NULL, NULL),
(355, 18, 53, NULL, NULL),
(356, 1, 54, NULL, NULL),
(357, 19, 54, NULL, NULL),
(358, 11, 54, NULL, NULL),
(359, 18, 54, NULL, NULL),
(360, 1, 55, NULL, NULL),
(361, 11, 55, NULL, NULL),
(362, 18, 55, NULL, NULL),
(363, 1, 56, NULL, NULL),
(364, 11, 56, NULL, NULL),
(365, 18, 56, NULL, NULL),
(366, 1, 57, NULL, NULL),
(367, 19, 57, NULL, NULL),
(368, 11, 57, NULL, NULL),
(369, 18, 57, NULL, NULL),
(370, 1, 58, NULL, NULL),
(371, 19, 58, NULL, NULL),
(372, 11, 58, NULL, NULL),
(373, 12, 58, NULL, NULL),
(374, 13, 58, NULL, NULL),
(375, 14, 58, NULL, NULL),
(376, 15, 58, NULL, NULL),
(377, 16, 58, NULL, NULL),
(378, 17, 58, NULL, NULL),
(379, 18, 58, NULL, NULL),
(380, 29, 58, NULL, NULL),
(381, 11, 59, NULL, NULL),
(382, 18, 59, NULL, NULL),
(384, 1, 60, NULL, NULL),
(385, 1, 61, NULL, NULL),
(386, 1, 62, NULL, NULL),
(387, 1, 63, NULL, NULL),
(388, 1, 64, NULL, NULL),
(389, 19, 64, NULL, NULL),
(390, 20, 64, NULL, NULL),
(391, 4, 64, NULL, NULL),
(392, 5, 64, NULL, NULL),
(393, 6, 64, NULL, NULL),
(394, 7, 64, NULL, NULL),
(395, 9, 64, NULL, NULL),
(396, 10, 64, NULL, NULL),
(397, 11, 64, NULL, NULL),
(398, 12, 64, NULL, NULL),
(399, 13, 64, NULL, NULL),
(400, 14, 64, NULL, NULL),
(401, 15, 64, NULL, NULL),
(402, 16, 64, NULL, NULL),
(403, 17, 64, NULL, NULL),
(404, 18, 64, NULL, NULL),
(405, 21, 64, NULL, NULL),
(406, 22, 64, NULL, NULL),
(407, 23, 64, NULL, NULL),
(408, 29, 64, NULL, NULL),
(409, 30, 64, NULL, NULL),
(410, 35, 64, NULL, NULL),
(411, 36, 64, NULL, NULL),
(412, 1, 66, NULL, NULL),
(413, 19, 66, NULL, NULL),
(414, 20, 66, NULL, NULL),
(415, 4, 66, NULL, NULL),
(416, 5, 66, NULL, NULL),
(417, 6, 66, NULL, NULL),
(418, 7, 66, NULL, NULL),
(419, 9, 66, NULL, NULL),
(420, 10, 66, NULL, NULL),
(421, 11, 66, NULL, NULL),
(422, 12, 66, NULL, NULL),
(423, 13, 66, NULL, NULL),
(424, 14, 66, NULL, NULL),
(425, 15, 66, NULL, NULL),
(426, 16, 66, NULL, NULL),
(427, 17, 66, NULL, NULL),
(428, 18, 66, NULL, NULL),
(429, 21, 66, NULL, NULL),
(430, 22, 66, NULL, NULL),
(431, 23, 66, NULL, NULL),
(432, 29, 66, NULL, NULL),
(433, 30, 66, NULL, NULL),
(434, 35, 66, NULL, NULL),
(435, 36, 66, NULL, NULL),
(436, 1, 67, NULL, NULL),
(437, 19, 67, NULL, NULL),
(438, 20, 67, NULL, NULL),
(439, 4, 67, NULL, NULL),
(440, 5, 67, NULL, NULL),
(441, 7, 67, NULL, NULL),
(442, 9, 67, NULL, NULL),
(443, 10, 67, NULL, NULL),
(444, 11, 67, NULL, NULL),
(445, 12, 67, NULL, NULL),
(446, 13, 67, NULL, NULL),
(447, 14, 67, NULL, NULL),
(448, 15, 67, NULL, NULL),
(449, 16, 67, NULL, NULL),
(450, 17, 67, NULL, NULL),
(451, 18, 67, NULL, NULL),
(452, 21, 67, NULL, NULL),
(453, 22, 67, NULL, NULL),
(454, 23, 67, NULL, NULL),
(455, 29, 67, NULL, NULL),
(456, 30, 67, NULL, NULL),
(457, 35, 67, NULL, NULL),
(458, 19, 68, NULL, NULL),
(459, 20, 68, NULL, NULL),
(460, 4, 68, NULL, NULL),
(461, 5, 68, NULL, NULL),
(462, 7, 68, NULL, NULL),
(463, 9, 68, NULL, NULL),
(464, 10, 68, NULL, NULL),
(465, 11, 68, NULL, NULL),
(466, 12, 68, NULL, NULL),
(467, 13, 68, NULL, NULL),
(468, 14, 68, NULL, NULL),
(469, 15, 68, NULL, NULL),
(470, 16, 68, NULL, NULL),
(471, 17, 68, NULL, NULL),
(472, 18, 68, NULL, NULL),
(473, 21, 68, NULL, NULL),
(474, 22, 68, NULL, NULL),
(475, 23, 68, NULL, NULL),
(476, 29, 68, NULL, NULL),
(477, 30, 68, NULL, NULL),
(478, 35, 68, NULL, NULL),
(479, 4, 55, NULL, NULL),
(480, 5, 55, NULL, NULL),
(481, 7, 55, NULL, NULL),
(482, 9, 55, NULL, NULL),
(483, 10, 55, NULL, NULL),
(484, 21, 55, NULL, NULL),
(485, 22, 55, NULL, NULL),
(486, 23, 55, NULL, NULL),
(487, 29, 55, NULL, NULL),
(488, 30, 55, NULL, NULL),
(489, 35, 55, NULL, NULL),
(490, 37, 55, NULL, NULL),
(491, 4, 52, NULL, NULL),
(492, 5, 52, NULL, NULL),
(493, 7, 52, NULL, NULL),
(494, 9, 52, NULL, NULL),
(495, 10, 52, NULL, NULL),
(496, 21, 52, NULL, NULL),
(497, 22, 52, NULL, NULL),
(498, 23, 52, NULL, NULL),
(499, 29, 52, NULL, NULL),
(500, 30, 52, NULL, NULL),
(501, 35, 52, NULL, NULL),
(502, 37, 52, NULL, NULL),
(503, 4, 56, NULL, NULL),
(504, 5, 56, NULL, NULL),
(505, 7, 56, NULL, NULL),
(506, 9, 56, NULL, NULL),
(507, 10, 56, NULL, NULL),
(508, 21, 56, NULL, NULL),
(509, 22, 56, NULL, NULL),
(510, 23, 56, NULL, NULL),
(511, 29, 56, NULL, NULL),
(512, 30, 56, NULL, NULL),
(513, 35, 56, NULL, NULL),
(514, 37, 56, NULL, NULL),
(515, 4, 57, NULL, NULL),
(516, 5, 57, NULL, NULL),
(517, 7, 57, NULL, NULL),
(518, 9, 57, NULL, NULL),
(519, 10, 57, NULL, NULL),
(520, 21, 57, NULL, NULL),
(521, 22, 57, NULL, NULL),
(522, 23, 57, NULL, NULL),
(523, 29, 57, NULL, NULL),
(524, 30, 57, NULL, NULL),
(525, 35, 57, NULL, NULL),
(526, 4, 59, NULL, NULL),
(527, 5, 59, NULL, NULL),
(528, 7, 59, NULL, NULL),
(529, 9, 59, NULL, NULL),
(530, 10, 59, NULL, NULL),
(531, 21, 59, NULL, NULL),
(532, 22, 59, NULL, NULL),
(533, 23, 59, NULL, NULL),
(534, 29, 59, NULL, NULL),
(535, 30, 59, NULL, NULL),
(536, 35, 59, NULL, NULL),
(537, 4, 58, NULL, NULL),
(538, 5, 58, NULL, NULL),
(539, 7, 58, NULL, NULL),
(540, 9, 58, NULL, NULL),
(541, 10, 58, NULL, NULL),
(542, 21, 58, NULL, NULL),
(543, 22, 58, NULL, NULL),
(544, 23, 58, NULL, NULL),
(545, 30, 58, NULL, NULL),
(546, 35, 58, NULL, NULL),
(547, 4, 69, NULL, NULL),
(550, 4, 70, NULL, NULL),
(551, 1, 71, NULL, NULL),
(552, 5, 72, NULL, NULL),
(553, 19, 73, NULL, NULL),
(554, 1, 75, NULL, NULL),
(555, 19, 75, NULL, NULL),
(556, 1, 76, NULL, NULL),
(557, 19, 76, NULL, NULL),
(558, 4, 76, NULL, NULL),
(559, 19, 77, NULL, NULL),
(560, 4, 77, NULL, NULL),
(561, 11, 77, NULL, NULL),
(562, 1, 78, NULL, NULL),
(563, 19, 78, NULL, NULL),
(564, 4, 78, NULL, NULL),
(565, 11, 78, NULL, NULL),
(566, 1, 79, NULL, NULL),
(567, 19, 79, NULL, NULL),
(568, 4, 79, NULL, NULL),
(569, 1, 80, NULL, NULL),
(570, 19, 80, NULL, NULL),
(571, 4, 80, NULL, NULL),
(572, 11, 80, NULL, NULL),
(573, 1, 81, NULL, NULL),
(574, 19, 81, NULL, NULL),
(575, 21, 81, NULL, NULL),
(576, 1, 82, NULL, NULL),
(577, 19, 82, NULL, NULL),
(578, 4, 82, NULL, NULL),
(579, 11, 82, NULL, NULL),
(580, 1, 83, NULL, NULL),
(581, 19, 83, NULL, NULL),
(582, 5, 83, NULL, NULL),
(583, 19, 84, NULL, NULL),
(584, 4, 84, NULL, NULL),
(585, 11, 84, NULL, NULL),
(586, 19, 85, NULL, NULL),
(587, 4, 85, NULL, NULL),
(588, 10, 85, NULL, NULL),
(589, 11, 85, NULL, NULL),
(590, 19, 86, NULL, NULL),
(591, 4, 86, NULL, NULL),
(592, 10, 86, NULL, NULL),
(593, 11, 86, NULL, NULL),
(594, 11, 87, NULL, NULL),
(595, 1, 88, NULL, NULL),
(596, 19, 88, NULL, NULL),
(597, 20, 88, NULL, NULL),
(598, 4, 88, NULL, NULL),
(599, 11, 88, NULL, NULL),
(600, 1, 89, NULL, NULL),
(601, 19, 89, NULL, NULL),
(602, 20, 89, NULL, NULL),
(603, 4, 89, NULL, NULL),
(604, 5, 89, NULL, NULL),
(605, 11, 89, NULL, NULL),
(606, 1, 90, NULL, NULL),
(607, 19, 90, NULL, NULL),
(608, 20, 90, NULL, NULL),
(609, 4, 90, NULL, NULL),
(610, 11, 90, NULL, NULL),
(611, 41, 90, NULL, NULL),
(612, 42, 90, NULL, NULL),
(613, 19, 91, NULL, NULL),
(614, 20, 91, NULL, NULL),
(615, 11, 91, NULL, NULL),
(616, 21, 91, NULL, NULL),
(617, 41, 91, NULL, NULL),
(618, 42, 91, NULL, NULL),
(619, 19, 92, NULL, NULL),
(620, 4, 92, NULL, NULL),
(621, 5, 92, NULL, NULL),
(622, 7, 92, NULL, NULL),
(623, 9, 92, NULL, NULL),
(624, 11, 92, NULL, NULL),
(625, 41, 92, NULL, NULL),
(626, 42, 92, NULL, NULL),
(627, 1, 93, NULL, NULL),
(628, 19, 93, NULL, NULL),
(629, 5, 93, NULL, NULL),
(630, 11, 93, NULL, NULL),
(631, 41, 93, NULL, NULL),
(632, 42, 93, NULL, NULL),
(633, 19, 94, NULL, NULL),
(634, 4, 94, NULL, NULL),
(635, 5, 94, NULL, NULL),
(636, 7, 94, NULL, NULL),
(637, 11, 94, NULL, NULL),
(638, 41, 94, NULL, NULL),
(639, 42, 94, NULL, NULL),
(640, 1, 97, NULL, NULL),
(641, 19, 97, NULL, NULL),
(642, 11, 97, NULL, NULL),
(643, 41, 97, NULL, NULL),
(644, 42, 97, NULL, NULL),
(645, 1, 98, NULL, NULL),
(646, 19, 98, NULL, NULL),
(647, 4, 98, NULL, NULL),
(648, 5, 98, NULL, NULL),
(649, 9, 98, NULL, NULL),
(650, 11, 98, NULL, NULL),
(651, 41, 98, NULL, NULL),
(652, 42, 98, NULL, NULL),
(653, 1, 99, NULL, NULL),
(654, 19, 99, NULL, NULL),
(655, 4, 99, NULL, NULL),
(656, 5, 99, NULL, NULL),
(657, 10, 99, NULL, NULL),
(658, 11, 99, NULL, NULL),
(659, 41, 99, NULL, NULL),
(660, 42, 99, NULL, NULL),
(661, 1, 100, NULL, NULL),
(662, 19, 100, NULL, NULL),
(663, 4, 100, NULL, NULL),
(664, 5, 100, NULL, NULL),
(665, 7, 100, NULL, NULL),
(666, 11, 100, NULL, NULL),
(667, 41, 100, NULL, NULL),
(668, 42, 100, NULL, NULL),
(669, 1, 101, NULL, NULL),
(670, 19, 101, NULL, NULL),
(671, 4, 101, NULL, NULL),
(672, 11, 101, NULL, NULL),
(673, 1, 102, NULL, NULL),
(674, 19, 102, NULL, NULL),
(675, 4, 102, NULL, NULL),
(676, 5, 102, NULL, NULL),
(677, 7, 102, NULL, NULL),
(678, 11, 102, NULL, NULL),
(679, 41, 102, NULL, NULL),
(680, 42, 102, NULL, NULL),
(681, 1, 103, NULL, NULL),
(682, 19, 103, NULL, NULL),
(683, 4, 103, NULL, NULL),
(684, 1, 104, NULL, NULL),
(685, 19, 104, NULL, NULL),
(686, 29, 104, NULL, NULL),
(687, 1, 105, NULL, NULL),
(688, 19, 105, NULL, NULL),
(689, 4, 105, NULL, NULL),
(690, 1, 106, NULL, NULL),
(691, 19, 106, NULL, NULL),
(692, 4, 106, NULL, NULL),
(693, 11, 106, NULL, NULL),
(694, 37, 106, NULL, NULL),
(695, 1, 108, NULL, NULL),
(696, 19, 108, NULL, NULL),
(697, 11, 108, NULL, NULL),
(698, 1, 109, NULL, NULL),
(699, 19, 109, NULL, NULL),
(700, 4, 109, NULL, NULL),
(701, 5, 109, NULL, NULL),
(702, 11, 109, NULL, NULL),
(703, 1, 110, NULL, NULL),
(704, 19, 110, NULL, NULL),
(705, 4, 110, NULL, NULL),
(706, 5, 110, NULL, NULL),
(707, 1, 111, NULL, NULL),
(708, 19, 111, NULL, NULL),
(709, 1, 112, NULL, NULL),
(710, 19, 112, NULL, NULL),
(711, 1, 113, NULL, NULL),
(712, 19, 113, NULL, NULL),
(713, 4, 113, NULL, NULL),
(714, 1, 114, NULL, NULL),
(715, 19, 114, NULL, NULL),
(716, 4, 114, NULL, NULL),
(717, 1, 115, NULL, NULL),
(718, 19, 115, NULL, NULL),
(719, 29, 115, NULL, NULL),
(720, 1, 116, NULL, NULL),
(721, 19, 116, NULL, NULL),
(722, 4, 116, NULL, NULL),
(723, 29, 116, NULL, NULL),
(724, 19, 117, NULL, NULL),
(725, 4, 117, NULL, NULL),
(726, 11, 117, NULL, NULL),
(727, 37, 117, NULL, NULL),
(728, 41, 117, NULL, NULL),
(729, 42, 117, NULL, NULL),
(730, 1, 118, NULL, NULL),
(731, 19, 118, NULL, NULL),
(732, 4, 118, NULL, NULL),
(733, 7, 118, NULL, NULL),
(734, 11, 118, NULL, NULL),
(735, 37, 118, NULL, NULL),
(736, 41, 118, NULL, NULL),
(737, 42, 118, NULL, NULL),
(738, 1, 119, NULL, NULL),
(739, 19, 119, NULL, NULL),
(740, 4, 119, NULL, NULL),
(741, 5, 119, NULL, NULL),
(742, 7, 119, NULL, NULL),
(743, 10, 119, NULL, NULL),
(744, 11, 119, NULL, NULL),
(745, 37, 119, NULL, NULL),
(746, 41, 119, NULL, NULL),
(747, 42, 119, NULL, NULL),
(748, 1, 120, NULL, NULL),
(749, 19, 120, NULL, NULL),
(750, 4, 120, NULL, NULL),
(751, 11, 120, NULL, NULL),
(752, 29, 120, NULL, NULL),
(753, 41, 120, NULL, NULL),
(754, 42, 120, NULL, NULL),
(755, 1, 121, NULL, NULL),
(756, 19, 121, NULL, NULL),
(757, 4, 121, NULL, NULL),
(758, 5, 121, NULL, NULL),
(759, 7, 121, NULL, NULL),
(760, 11, 121, NULL, NULL),
(761, 37, 121, NULL, NULL),
(762, 41, 121, NULL, NULL),
(763, 1, 122, NULL, NULL),
(764, 19, 122, NULL, NULL),
(765, 7, 122, NULL, NULL),
(766, 11, 122, NULL, NULL),
(767, 1, 123, NULL, NULL),
(768, 19, 123, NULL, NULL),
(769, 4, 123, NULL, NULL),
(770, 5, 123, NULL, NULL),
(771, 11, 123, NULL, NULL),
(772, 21, 123, NULL, NULL),
(773, 37, 123, NULL, NULL),
(774, 42, 123, NULL, NULL),
(775, 1, 124, NULL, NULL),
(776, 19, 124, NULL, NULL),
(777, 4, 124, NULL, NULL),
(778, 1, 125, NULL, NULL),
(779, 19, 125, NULL, NULL),
(780, 4, 125, NULL, NULL),
(781, 1, 126, NULL, NULL),
(782, 19, 126, NULL, NULL),
(783, 4, 126, NULL, NULL),
(784, 11, 126, NULL, NULL),
(785, 1, 127, NULL, NULL),
(786, 19, 127, NULL, NULL),
(787, 4, 127, NULL, NULL),
(788, 11, 127, NULL, NULL),
(789, 1, 128, NULL, NULL),
(790, 19, 128, NULL, NULL),
(791, 4, 128, NULL, NULL),
(792, 1, 129, NULL, NULL),
(793, 19, 129, NULL, NULL),
(794, 4, 129, NULL, NULL),
(795, 5, 129, NULL, NULL),
(796, 11, 129, NULL, NULL),
(797, 41, 129, NULL, NULL),
(798, 42, 129, NULL, NULL),
(799, 1, 130, NULL, NULL),
(800, 20, 130, NULL, NULL),
(801, 41, 130, NULL, NULL),
(802, 42, 130, NULL, NULL),
(803, 1, 131, NULL, NULL),
(804, 19, 131, NULL, NULL),
(805, 5, 131, NULL, NULL),
(806, 11, 131, NULL, NULL),
(807, 21, 131, NULL, NULL),
(808, 23, 131, NULL, NULL),
(809, 41, 131, NULL, NULL),
(810, 42, 131, NULL, NULL),
(811, 1, 132, NULL, NULL),
(812, 4, 132, NULL, NULL),
(813, 5, 132, NULL, NULL),
(814, 11, 132, NULL, NULL),
(815, 37, 132, NULL, NULL),
(816, 41, 132, NULL, NULL),
(817, 42, 132, NULL, NULL),
(818, 1, 133, NULL, NULL),
(819, 19, 133, NULL, NULL),
(820, 20, 133, NULL, NULL),
(821, 21, 133, NULL, NULL),
(822, 41, 133, NULL, NULL),
(823, 42, 133, NULL, NULL),
(824, 1, 134, NULL, NULL),
(825, 19, 134, NULL, NULL),
(826, 4, 134, NULL, NULL),
(827, 9, 134, NULL, NULL),
(828, 11, 134, NULL, NULL),
(829, 1, 135, NULL, NULL),
(830, 19, 135, NULL, NULL),
(831, 4, 135, NULL, NULL),
(832, 5, 135, NULL, NULL),
(833, 11, 135, NULL, NULL),
(834, 1, 136, NULL, NULL),
(835, 19, 136, NULL, NULL),
(836, 11, 136, NULL, NULL),
(837, 29, 136, NULL, NULL),
(838, 41, 136, NULL, NULL),
(839, 42, 136, NULL, NULL),
(840, 1, 137, NULL, NULL),
(841, 29, 137, NULL, NULL),
(842, 41, 137, NULL, NULL),
(843, 42, 137, NULL, NULL),
(844, 1, 138, NULL, NULL),
(845, 19, 138, NULL, NULL),
(846, 4, 138, NULL, NULL),
(847, 1, 139, NULL, NULL),
(848, 19, 139, NULL, NULL),
(849, 4, 139, NULL, NULL),
(850, 41, 139, NULL, NULL),
(851, 42, 139, NULL, NULL),
(852, 1, 140, NULL, NULL),
(853, 19, 140, NULL, NULL),
(854, 4, 140, NULL, NULL),
(855, 1, 141, NULL, NULL),
(856, 4, 141, NULL, NULL),
(857, 41, 141, NULL, NULL),
(858, 42, 141, NULL, NULL),
(859, 1, 142, NULL, NULL),
(860, 19, 142, NULL, NULL),
(861, 5, 142, NULL, NULL),
(862, 9, 142, NULL, NULL),
(863, 30, 142, NULL, NULL),
(864, 41, 142, NULL, NULL),
(865, 42, 142, NULL, NULL),
(866, 1, 143, NULL, NULL),
(867, 19, 143, NULL, NULL),
(868, 4, 143, NULL, NULL),
(869, 11, 143, NULL, NULL),
(870, 41, 143, NULL, NULL),
(871, 42, 143, NULL, NULL),
(872, 1, 144, NULL, NULL),
(873, 19, 144, NULL, NULL),
(874, 4, 144, NULL, NULL),
(875, 41, 144, NULL, NULL),
(876, 42, 144, NULL, NULL),
(877, 1, 145, NULL, NULL),
(878, 19, 145, NULL, NULL),
(879, 29, 145, NULL, NULL),
(880, 41, 145, NULL, NULL),
(881, 42, 145, NULL, NULL),
(882, 1, 146, NULL, NULL),
(883, 19, 146, NULL, NULL),
(884, 4, 146, NULL, NULL),
(885, 5, 146, NULL, NULL),
(886, 7, 146, NULL, NULL),
(887, 9, 146, NULL, NULL),
(888, 11, 146, NULL, NULL),
(889, 37, 146, NULL, NULL),
(890, 41, 146, NULL, NULL),
(891, 1, 147, NULL, NULL),
(892, 19, 147, NULL, NULL),
(893, 4, 147, NULL, NULL),
(894, 5, 147, NULL, NULL),
(895, 9, 147, NULL, NULL),
(896, 11, 147, NULL, NULL),
(897, 37, 147, NULL, NULL),
(898, 41, 147, NULL, NULL),
(899, 42, 147, NULL, NULL),
(900, 1, 148, NULL, NULL),
(901, 19, 148, NULL, NULL),
(902, 4, 148, NULL, NULL),
(903, 41, 148, NULL, NULL),
(904, 42, 148, NULL, NULL),
(905, 1, 149, NULL, NULL),
(906, 19, 149, NULL, NULL),
(907, 4, 149, NULL, NULL),
(908, 9, 149, NULL, NULL),
(909, 41, 149, NULL, NULL),
(910, 42, 149, NULL, NULL),
(911, 1, 150, NULL, NULL),
(912, 19, 150, NULL, NULL),
(913, 4, 150, NULL, NULL),
(914, 11, 150, NULL, NULL),
(915, 41, 150, NULL, NULL),
(916, 42, 150, NULL, NULL),
(917, 1, 151, NULL, NULL),
(918, 19, 151, NULL, NULL),
(919, 4, 151, NULL, NULL),
(920, 5, 151, NULL, NULL),
(921, 11, 151, NULL, NULL),
(922, 41, 151, NULL, NULL),
(923, 42, 151, NULL, NULL),
(924, 1, 152, NULL, NULL),
(925, 19, 152, NULL, NULL),
(926, 4, 152, NULL, NULL),
(927, 1, 153, NULL, NULL),
(928, 19, 153, NULL, NULL),
(929, 29, 153, NULL, NULL),
(930, 41, 153, NULL, NULL),
(931, 42, 153, NULL, NULL),
(932, 1, 154, NULL, NULL),
(933, 19, 154, NULL, NULL),
(934, 4, 154, NULL, NULL),
(935, 11, 154, NULL, NULL),
(936, 41, 154, NULL, NULL),
(937, 42, 154, NULL, NULL),
(938, 1, 155, NULL, NULL),
(939, 19, 155, NULL, NULL),
(940, 4, 155, NULL, NULL),
(941, 1, 156, NULL, NULL),
(942, 4, 156, NULL, NULL),
(943, 11, 156, NULL, NULL),
(944, 41, 156, NULL, NULL),
(945, 42, 156, NULL, NULL),
(946, 1, 157, NULL, NULL),
(947, 19, 157, NULL, NULL),
(948, 4, 157, NULL, NULL),
(949, 5, 157, NULL, NULL),
(950, 9, 157, NULL, NULL),
(951, 37, 157, NULL, NULL),
(952, 41, 157, NULL, NULL),
(953, 42, 157, NULL, NULL),
(954, 1, 158, NULL, NULL),
(955, 19, 158, NULL, NULL),
(956, 4, 158, NULL, NULL),
(957, 11, 158, NULL, NULL),
(958, 41, 158, NULL, NULL),
(959, 42, 158, NULL, NULL),
(960, 1, 159, NULL, NULL),
(961, 19, 159, NULL, NULL),
(962, 4, 159, NULL, NULL),
(963, 5, 159, NULL, NULL),
(964, 7, 159, NULL, NULL),
(965, 11, 159, NULL, NULL),
(966, 37, 159, NULL, NULL),
(967, 41, 159, NULL, NULL),
(968, 42, 159, NULL, NULL),
(969, 1, 160, NULL, NULL),
(970, 19, 160, NULL, NULL),
(971, 4, 160, NULL, NULL),
(972, 5, 160, NULL, NULL),
(973, 7, 160, NULL, NULL),
(974, 11, 160, NULL, NULL),
(975, 37, 160, NULL, NULL),
(976, 41, 160, NULL, NULL),
(977, 42, 160, NULL, NULL),
(978, 1, 161, NULL, NULL),
(979, 19, 161, NULL, NULL),
(980, 5, 161, NULL, NULL),
(981, 9, 161, NULL, NULL),
(982, 1, 162, NULL, NULL),
(983, 19, 162, NULL, NULL),
(984, 5, 162, NULL, NULL),
(985, 9, 162, NULL, NULL),
(986, 1, 163, NULL, NULL),
(987, 19, 163, NULL, NULL),
(988, 4, 163, NULL, NULL),
(989, 11, 163, NULL, NULL),
(990, 41, 163, NULL, NULL),
(991, 42, 163, NULL, NULL),
(992, 1, 164, NULL, NULL),
(993, 19, 164, NULL, NULL),
(994, 4, 164, NULL, NULL),
(995, 5, 164, NULL, NULL),
(996, 10, 164, NULL, NULL),
(997, 11, 164, NULL, NULL),
(998, 29, 164, NULL, NULL),
(999, 37, 164, NULL, NULL),
(1000, 41, 164, NULL, NULL),
(1001, 1, 165, NULL, NULL),
(1002, 19, 165, NULL, NULL),
(1003, 4, 165, NULL, NULL),
(1004, 5, 165, NULL, NULL),
(1005, 7, 165, NULL, NULL),
(1006, 10, 165, NULL, NULL),
(1007, 11, 165, NULL, NULL),
(1008, 37, 165, NULL, NULL),
(1009, 41, 165, NULL, NULL),
(1010, 42, 165, NULL, NULL),
(1011, 1, 166, NULL, NULL),
(1012, 19, 166, NULL, NULL),
(1013, 4, 166, NULL, NULL),
(1014, 11, 166, NULL, NULL),
(1015, 41, 166, NULL, NULL),
(1016, 42, 166, NULL, NULL),
(1017, 1, 167, NULL, NULL),
(1018, 19, 167, NULL, NULL),
(1019, 4, 167, NULL, NULL),
(1020, 11, 167, NULL, NULL),
(1021, 41, 167, NULL, NULL),
(1022, 42, 167, NULL, NULL),
(1023, 1, 168, NULL, NULL),
(1024, 19, 168, NULL, NULL),
(1025, 4, 168, NULL, NULL),
(1026, 1, 169, NULL, NULL),
(1027, 19, 169, NULL, NULL),
(1028, 1, 170, NULL, NULL),
(1029, 19, 170, NULL, NULL),
(1030, 29, 170, NULL, NULL),
(1031, 41, 170, NULL, NULL),
(1032, 42, 170, NULL, NULL),
(1033, 1, 171, NULL, NULL),
(1034, 19, 171, NULL, NULL),
(1035, 4, 171, NULL, NULL),
(1036, 5, 171, NULL, NULL),
(1037, 7, 171, NULL, NULL),
(1038, 10, 171, NULL, NULL),
(1039, 11, 171, NULL, NULL),
(1040, 37, 171, NULL, NULL),
(1041, 41, 171, NULL, NULL),
(1042, 42, 171, NULL, NULL),
(1043, 1, 172, NULL, NULL),
(1044, 19, 172, NULL, NULL),
(1045, 4, 172, NULL, NULL),
(1046, 5, 172, NULL, NULL),
(1047, 7, 172, NULL, NULL),
(1048, 9, 172, NULL, NULL),
(1049, 11, 172, NULL, NULL),
(1050, 1, 173, NULL, NULL),
(1051, 19, 173, NULL, NULL),
(1052, 4, 173, NULL, NULL),
(1053, 7, 173, NULL, NULL),
(1054, 9, 173, NULL, NULL),
(1055, 10, 173, NULL, NULL),
(1056, 29, 173, NULL, NULL),
(1057, 30, 173, NULL, NULL),
(1058, 37, 173, NULL, NULL),
(1059, 41, 173, NULL, NULL),
(1060, 42, 173, NULL, NULL),
(1061, 1, 174, NULL, NULL),
(1062, 19, 174, NULL, NULL),
(1063, 4, 174, NULL, NULL),
(1064, 5, 174, NULL, NULL),
(1065, 11, 174, NULL, NULL),
(1066, 41, 174, NULL, NULL),
(1067, 42, 174, NULL, NULL),
(1068, 1, 175, NULL, NULL),
(1069, 19, 175, NULL, NULL),
(1070, 4, 175, NULL, NULL),
(1071, 41, 175, NULL, NULL),
(1072, 42, 175, NULL, NULL),
(1073, 1, 176, NULL, NULL),
(1074, 19, 176, NULL, NULL),
(1075, 4, 176, NULL, NULL),
(1076, 11, 176, NULL, NULL),
(1077, 41, 176, NULL, NULL),
(1078, 42, 176, NULL, NULL),
(1079, 1, 177, NULL, NULL),
(1080, 19, 177, NULL, NULL),
(1081, 4, 177, NULL, NULL),
(1082, 5, 177, NULL, NULL),
(1083, 7, 177, NULL, NULL),
(1084, 9, 177, NULL, NULL),
(1085, 11, 177, NULL, NULL),
(1086, 37, 177, NULL, NULL),
(1087, 1, 178, NULL, NULL),
(1088, 19, 178, NULL, NULL),
(1089, 4, 178, NULL, NULL),
(1090, 5, 178, NULL, NULL),
(1091, 7, 178, NULL, NULL),
(1092, 9, 178, NULL, NULL),
(1093, 10, 178, NULL, NULL),
(1094, 11, 178, NULL, NULL),
(1095, 41, 178, NULL, NULL),
(1096, 42, 178, NULL, NULL),
(1097, 1, 179, NULL, NULL),
(1098, 19, 179, NULL, NULL),
(1099, 4, 179, NULL, NULL),
(1100, 41, 179, NULL, NULL),
(1101, 42, 179, NULL, NULL),
(1102, 1, 180, NULL, NULL),
(1103, 19, 180, NULL, NULL),
(1104, 4, 180, NULL, NULL),
(1105, 11, 180, NULL, NULL),
(1106, 41, 180, NULL, NULL),
(1107, 42, 180, NULL, NULL),
(1108, 1, 181, NULL, NULL),
(1109, 19, 181, NULL, NULL),
(1110, 4, 181, NULL, NULL),
(1111, 41, 181, NULL, NULL),
(1112, 42, 181, NULL, NULL),
(1113, 1, 182, NULL, NULL),
(1114, 19, 182, NULL, NULL),
(1115, 41, 182, NULL, NULL),
(1116, 42, 182, NULL, NULL),
(1117, 1, 183, NULL, NULL),
(1118, 19, 183, NULL, NULL),
(1119, 4, 183, NULL, NULL),
(1120, 1, 184, NULL, NULL),
(1121, 19, 184, NULL, NULL),
(1122, 4, 184, NULL, NULL),
(1123, 41, 184, NULL, NULL),
(1124, 42, 184, NULL, NULL),
(1125, 1, 185, NULL, NULL),
(1126, 19, 185, NULL, NULL),
(1127, 4, 185, NULL, NULL),
(1128, 11, 185, NULL, NULL),
(1129, 41, 185, NULL, NULL),
(1130, 42, 185, NULL, NULL),
(1131, 1, 186, NULL, NULL),
(1132, 19, 186, NULL, NULL),
(1133, 4, 186, NULL, NULL),
(1134, 11, 186, NULL, NULL),
(1135, 41, 186, NULL, NULL),
(1136, 42, 186, NULL, NULL),
(1137, 1, 187, NULL, NULL),
(1138, 19, 187, NULL, NULL),
(1139, 4, 187, NULL, NULL),
(1140, 11, 187, NULL, NULL),
(1141, 41, 187, NULL, NULL),
(1142, 42, 187, NULL, NULL),
(1143, 1, 188, NULL, NULL),
(1144, 19, 188, NULL, NULL),
(1145, 4, 188, NULL, NULL),
(1146, 11, 188, NULL, NULL),
(1147, 41, 188, NULL, NULL),
(1148, 42, 188, NULL, NULL),
(1149, 1, 189, NULL, NULL),
(1150, 19, 189, NULL, NULL),
(1151, 4, 189, NULL, NULL),
(1152, 11, 189, NULL, NULL),
(1153, 29, 189, NULL, NULL),
(1154, 41, 189, NULL, NULL),
(1155, 42, 189, NULL, NULL),
(1156, 1, 190, NULL, NULL),
(1157, 19, 190, NULL, NULL),
(1158, 4, 190, NULL, NULL),
(1159, 11, 190, NULL, NULL),
(1160, 41, 190, NULL, NULL),
(1161, 42, 190, NULL, NULL),
(1162, 1, 191, NULL, NULL),
(1163, 19, 191, NULL, NULL),
(1164, 4, 191, NULL, NULL),
(1165, 41, 191, NULL, NULL),
(1166, 42, 191, NULL, NULL),
(1167, 1, 192, NULL, NULL),
(1168, 19, 192, NULL, NULL),
(1169, 4, 192, NULL, NULL),
(1170, 11, 192, NULL, NULL),
(1171, 41, 192, NULL, NULL),
(1172, 42, 192, NULL, NULL),
(1173, 1, 193, NULL, NULL),
(1174, 19, 193, NULL, NULL),
(1175, 4, 193, NULL, NULL),
(1176, 11, 193, NULL, NULL),
(1177, 41, 193, NULL, NULL),
(1178, 42, 193, NULL, NULL),
(1179, 1, 194, NULL, NULL),
(1180, 19, 194, NULL, NULL),
(1181, 4, 194, NULL, NULL),
(1182, 11, 194, NULL, NULL),
(1183, 41, 194, NULL, NULL),
(1184, 42, 194, NULL, NULL),
(1185, 1, 195, NULL, NULL),
(1186, 19, 195, NULL, NULL),
(1187, 4, 195, NULL, NULL),
(1188, 9, 195, NULL, NULL),
(1189, 11, 195, NULL, NULL),
(1190, 29, 195, NULL, NULL),
(1191, 41, 195, NULL, NULL),
(1192, 42, 195, NULL, NULL),
(1193, 1, 196, NULL, NULL),
(1194, 19, 196, NULL, NULL),
(1195, 4, 196, NULL, NULL),
(1196, 41, 196, NULL, NULL),
(1197, 42, 196, NULL, NULL),
(1198, 1, 197, NULL, NULL),
(1199, 19, 197, NULL, NULL),
(1200, 4, 197, NULL, NULL),
(1201, 11, 197, NULL, NULL),
(1202, 41, 197, NULL, NULL),
(1203, 42, 197, NULL, NULL),
(1204, 1, 198, NULL, NULL),
(1205, 19, 198, NULL, NULL),
(1206, 4, 198, NULL, NULL),
(1207, 11, 198, NULL, NULL),
(1208, 41, 198, NULL, NULL),
(1209, 42, 198, NULL, NULL),
(1210, 1, 199, NULL, NULL),
(1211, 19, 199, NULL, NULL),
(1212, 4, 199, NULL, NULL),
(1213, 5, 199, NULL, NULL),
(1214, 7, 199, NULL, NULL),
(1215, 9, 199, NULL, NULL),
(1216, 10, 199, NULL, NULL),
(1217, 11, 199, NULL, NULL),
(1218, 21, 199, NULL, NULL),
(1219, 23, 199, NULL, NULL),
(1220, 29, 199, NULL, NULL),
(1221, 30, 199, NULL, NULL),
(1222, 41, 199, NULL, NULL),
(1223, 42, 199, NULL, NULL),
(1224, 1, 200, NULL, NULL),
(1225, 19, 200, NULL, NULL),
(1226, 4, 200, NULL, NULL),
(1227, 5, 200, NULL, NULL),
(1228, 7, 200, NULL, NULL),
(1229, 9, 200, NULL, NULL),
(1230, 10, 200, NULL, NULL),
(1231, 11, 200, NULL, NULL),
(1232, 1, 201, NULL, NULL),
(1233, 19, 201, NULL, NULL),
(1234, 4, 201, NULL, NULL),
(1235, 5, 201, NULL, NULL),
(1236, 7, 201, NULL, NULL),
(1237, 9, 201, NULL, NULL),
(1238, 10, 201, NULL, NULL),
(1239, 11, 201, NULL, NULL),
(1240, 37, 201, NULL, NULL),
(1241, 41, 201, NULL, NULL),
(1242, 42, 201, NULL, NULL),
(1243, 5, 202, NULL, NULL),
(1244, 1, 203, NULL, NULL),
(1245, 19, 203, NULL, NULL),
(1246, 4, 203, NULL, NULL),
(1247, 11, 203, NULL, NULL),
(1248, 41, 203, NULL, NULL),
(1249, 42, 203, NULL, NULL),
(1250, 1, 204, NULL, NULL),
(1251, 19, 204, NULL, NULL),
(1252, 29, 204, NULL, NULL),
(1253, 41, 204, NULL, NULL),
(1254, 42, 204, NULL, NULL),
(1255, 1, 205, NULL, NULL),
(1256, 19, 205, NULL, NULL),
(1257, 4, 205, NULL, NULL),
(1258, 11, 205, NULL, NULL),
(1259, 41, 205, NULL, NULL),
(1260, 42, 205, NULL, NULL),
(1261, 1, 206, NULL, NULL),
(1262, 19, 206, NULL, NULL),
(1263, 29, 206, NULL, NULL),
(1264, 41, 206, NULL, NULL),
(1265, 42, 206, NULL, NULL),
(1266, 1, 207, NULL, NULL),
(1267, 19, 207, NULL, NULL),
(1268, 4, 207, NULL, NULL),
(1269, 9, 207, NULL, NULL),
(1270, 41, 207, NULL, NULL),
(1271, 42, 207, NULL, NULL),
(1272, 1, 208, NULL, NULL),
(1273, 19, 208, NULL, NULL),
(1274, 29, 208, NULL, NULL),
(1275, 1, 209, NULL, NULL),
(1276, 19, 209, NULL, NULL),
(1277, 4, 209, NULL, NULL),
(1278, 5, 209, NULL, NULL),
(1279, 7, 209, NULL, NULL),
(1280, 9, 209, NULL, NULL),
(1281, 10, 209, NULL, NULL),
(1282, 11, 209, NULL, NULL),
(1283, 21, 209, NULL, NULL),
(1284, 23, 209, NULL, NULL),
(1285, 29, 209, NULL, NULL),
(1286, 30, 209, NULL, NULL),
(1287, 37, 209, NULL, NULL),
(1288, 41, 209, NULL, NULL),
(1289, 1, 210, NULL, NULL),
(1290, 19, 210, NULL, NULL),
(1291, 4, 210, NULL, NULL),
(1292, 41, 210, NULL, NULL),
(1293, 42, 210, NULL, NULL),
(1294, 1, 211, NULL, NULL),
(1295, 19, 211, NULL, NULL),
(1296, 4, 211, NULL, NULL),
(1297, 9, 211, NULL, NULL),
(1298, 41, 211, NULL, NULL),
(1299, 42, 211, NULL, NULL),
(1300, 1, 212, NULL, NULL),
(1301, 19, 212, NULL, NULL),
(1302, 4, 212, NULL, NULL),
(1303, 9, 212, NULL, NULL),
(1304, 10, 212, NULL, NULL),
(1305, 11, 212, NULL, NULL),
(1306, 41, 212, NULL, NULL),
(1307, 42, 212, NULL, NULL),
(1308, 1, 213, NULL, NULL),
(1309, 19, 213, NULL, NULL),
(1310, 4, 213, NULL, NULL),
(1311, 9, 213, NULL, NULL),
(1312, 41, 213, NULL, NULL),
(1313, 42, 213, NULL, NULL),
(1314, 1, 214, NULL, NULL),
(1315, 19, 214, NULL, NULL),
(1316, 4, 214, NULL, NULL),
(1317, 5, 214, NULL, NULL),
(1318, 7, 214, NULL, NULL),
(1319, 9, 214, NULL, NULL),
(1320, 10, 214, NULL, NULL),
(1321, 11, 214, NULL, NULL),
(1322, 21, 214, NULL, NULL),
(1323, 23, 214, NULL, NULL),
(1324, 29, 214, NULL, NULL),
(1325, 30, 214, NULL, NULL),
(1326, 1, 215, NULL, NULL),
(1327, 19, 215, NULL, NULL),
(1328, 4, 215, NULL, NULL),
(1329, 9, 215, NULL, NULL),
(1330, 11, 215, NULL, NULL),
(1331, 41, 215, NULL, NULL),
(1332, 42, 215, NULL, NULL),
(1333, 1, 216, NULL, NULL),
(1334, 19, 216, NULL, NULL),
(1335, 4, 216, NULL, NULL),
(1336, 29, 216, NULL, NULL),
(1337, 41, 216, NULL, NULL),
(1338, 42, 216, NULL, NULL),
(1339, 1, 217, NULL, NULL),
(1340, 19, 217, NULL, NULL),
(1341, 4, 217, NULL, NULL),
(1342, 5, 217, NULL, NULL),
(1343, 11, 217, NULL, NULL),
(1344, 41, 217, NULL, NULL),
(1345, 42, 217, NULL, NULL),
(1346, 1, 218, NULL, NULL),
(1347, 19, 218, NULL, NULL),
(1348, 4, 218, NULL, NULL),
(1349, 11, 218, NULL, NULL),
(1350, 41, 218, NULL, NULL),
(1351, 42, 218, NULL, NULL),
(1352, 1, 219, NULL, NULL),
(1353, 19, 219, NULL, NULL),
(1354, 4, 219, NULL, NULL),
(1355, 5, 219, NULL, NULL),
(1356, 10, 219, NULL, NULL),
(1357, 11, 219, NULL, NULL),
(1358, 29, 219, NULL, NULL),
(1359, 41, 219, NULL, NULL),
(1360, 42, 219, NULL, NULL),
(1361, 1, 220, NULL, NULL),
(1362, 19, 220, NULL, NULL),
(1363, 4, 220, NULL, NULL),
(1364, 5, 220, NULL, NULL),
(1365, 10, 220, NULL, NULL),
(1366, 11, 220, NULL, NULL),
(1367, 29, 220, NULL, NULL),
(1368, 41, 220, NULL, NULL),
(1369, 42, 220, NULL, NULL),
(1370, 1, 221, NULL, NULL),
(1371, 19, 221, NULL, NULL),
(1372, 4, 221, NULL, NULL),
(1373, 7, 221, NULL, NULL),
(1374, 9, 221, NULL, NULL),
(1375, 11, 221, NULL, NULL),
(1376, 41, 221, NULL, NULL),
(1377, 42, 221, NULL, NULL),
(1378, 1, 222, NULL, NULL),
(1379, 20, 222, NULL, NULL),
(1380, 4, 222, NULL, NULL),
(1381, 5, 222, NULL, NULL),
(1382, 41, 222, NULL, NULL),
(1383, 42, 222, NULL, NULL),
(1384, 1, 223, NULL, NULL),
(1385, 19, 223, NULL, NULL),
(1386, 5, 223, NULL, NULL),
(1387, 11, 223, NULL, NULL),
(1388, 21, 223, NULL, NULL),
(1389, 23, 223, NULL, NULL),
(1390, 41, 223, NULL, NULL),
(1391, 42, 223, NULL, NULL),
(1392, 1, 224, NULL, NULL),
(1393, 19, 224, NULL, NULL),
(1394, 4, 224, NULL, NULL),
(1395, 11, 224, NULL, NULL),
(1396, 41, 224, NULL, NULL),
(1397, 42, 224, NULL, NULL),
(1398, 1, 225, NULL, NULL),
(1399, 19, 225, NULL, NULL),
(1400, 4, 225, NULL, NULL),
(1401, 29, 225, NULL, NULL),
(1402, 41, 225, NULL, NULL),
(1403, 42, 225, NULL, NULL),
(1404, 1, 226, NULL, NULL),
(1405, 19, 226, NULL, NULL),
(1406, 4, 226, NULL, NULL),
(1407, 11, 226, NULL, NULL),
(1408, 41, 226, NULL, NULL),
(1409, 42, 226, NULL, NULL),
(1410, 1, 227, NULL, NULL),
(1411, 19, 227, NULL, NULL),
(1412, 4, 227, NULL, NULL),
(1413, 11, 227, NULL, NULL),
(1414, 41, 227, NULL, NULL),
(1415, 42, 227, NULL, NULL),
(1416, 1, 228, NULL, NULL),
(1417, 19, 228, NULL, NULL),
(1418, 4, 228, NULL, NULL),
(1419, 1, 229, NULL, NULL),
(1420, 20, 229, NULL, NULL),
(1421, 1, 230, NULL, NULL),
(1422, 19, 230, NULL, NULL),
(1423, 4, 230, NULL, NULL),
(1424, 56, 231, NULL, NULL),
(1425, 19, 1, NULL, NULL),
(1426, 20, 1, NULL, NULL),
(1427, 4, 1, NULL, NULL),
(1428, 5, 1, NULL, NULL),
(1429, 7, 1, NULL, NULL),
(1430, 9, 1, NULL, NULL),
(1431, 10, 1, NULL, NULL),
(1432, 11, 1, NULL, NULL),
(1433, 21, 1, NULL, NULL),
(1434, 23, 1, NULL, NULL),
(1435, 29, 1, NULL, NULL),
(1436, 30, 1, NULL, NULL),
(1437, 37, 1, NULL, NULL),
(1438, 41, 1, NULL, NULL),
(1439, 42, 1, NULL, NULL),
(1440, 56, 1, NULL, NULL),
(1441, 23, 2, NULL, NULL),
(1442, 29, 2, NULL, NULL),
(1443, 30, 2, NULL, NULL),
(1444, 41, 2, NULL, NULL),
(1445, 42, 2, NULL, NULL),
(1446, 56, 2, NULL, NULL),
(1447, 23, 3, NULL, NULL),
(1448, 29, 3, NULL, NULL),
(1449, 30, 3, NULL, NULL),
(1450, 41, 3, NULL, NULL),
(1451, 42, 3, NULL, NULL),
(1452, 56, 3, NULL, NULL),
(1453, 23, 4, NULL, NULL),
(1454, 29, 4, NULL, NULL),
(1455, 30, 4, NULL, NULL),
(1456, 41, 4, NULL, NULL),
(1457, 42, 4, NULL, NULL),
(1458, 56, 4, NULL, NULL),
(1459, 23, 5, NULL, NULL),
(1460, 29, 5, NULL, NULL),
(1461, 30, 5, NULL, NULL),
(1462, 41, 5, NULL, NULL),
(1463, 42, 5, NULL, NULL),
(1464, 56, 5, NULL, NULL),
(1465, 1, 6, NULL, NULL),
(1466, 19, 6, NULL, NULL),
(1467, 20, 6, NULL, NULL),
(1468, 4, 6, NULL, NULL),
(1469, 5, 6, NULL, NULL),
(1470, 7, 6, NULL, NULL),
(1471, 9, 6, NULL, NULL),
(1472, 10, 6, NULL, NULL),
(1473, 11, 6, NULL, NULL),
(1474, 23, 6, NULL, NULL),
(1475, 29, 6, NULL, NULL),
(1476, 30, 6, NULL, NULL),
(1477, 41, 6, NULL, NULL),
(1478, 42, 6, NULL, NULL),
(1479, 56, 6, NULL, NULL),
(1480, 19, 7, NULL, NULL),
(1481, 20, 7, NULL, NULL),
(1482, 4, 7, NULL, NULL),
(1483, 5, 7, NULL, NULL),
(1484, 7, 7, NULL, NULL),
(1485, 9, 7, NULL, NULL),
(1486, 10, 7, NULL, NULL),
(1487, 11, 7, NULL, NULL),
(1488, 21, 7, NULL, NULL),
(1489, 23, 7, NULL, NULL),
(1490, 29, 7, NULL, NULL),
(1491, 30, 7, NULL, NULL),
(1492, 29, 8, NULL, NULL),
(1493, 30, 8, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `post_images`
--

CREATE TABLE `post_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caption_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `post_images`
--

INSERT INTO `post_images` (`id`, `title`, `alt_text`, `caption_text`, `created_at`, `updated_at`) VALUES
(1, 'content/upload/post_image/5f3498a495e44_pulljpgbgq0cgcc5.jpg', 'a', 'a', '2021-08-03 10:41:32', '2021-08-03 10:41:32'),
(2, 'content/upload/post_image/post_image3mdfnsfjq.jpeg', 'abc', 'Pradip', '2021-08-03 11:41:06', '2021-08-16 01:58:58'),
(3, 'content/upload/post_image/post_imageqz3xmwhmz.jpeg', NULL, NULL, '2021-08-03 11:46:04', '2021-08-03 11:46:04'),
(4, 'content/upload/post_image/post_imagel78ehfhqd.jpeg', NULL, NULL, '2021-08-03 12:10:44', '2021-08-03 12:10:44'),
(5, 'content/upload/post_image/post_imagebrkpcehmx.jpeg', NULL, NULL, '2021-08-03 12:13:01', '2021-08-03 12:13:01'),
(6, 'content/upload/post_image/hp-post_imagefurpq5drz.jpg', NULL, NULL, '2021-08-06 02:06:00', '2021-08-06 02:06:00'),
(7, 'content/upload/post_image/hp-post_imagey7loxhgju.gif', NULL, NULL, '2021-08-06 02:06:31', '2021-08-06 02:06:31'),
(8, 'content/upload/post_image/hp-post_image1fdmzzc5z.jpeg', NULL, NULL, '2021-08-06 06:59:57', '2021-08-06 06:59:57'),
(9, 'content/upload/post_image/hp-post_imagetlivhiffb.gif', NULL, NULL, '2021-08-12 11:05:26', '2021-08-12 11:05:26'),
(10, 'content/upload/post_image/hp-post_image2mzbsb6kb.png', 'abc', 'Pradip', '2021-08-16 01:59:47', '2021-08-16 02:00:02'),
(11, 'content/upload/post_image/hp-post_imagesd7jbjj5q.webp', NULL, NULL, '2021-09-03 02:34:37', '2021-09-03 02:34:37'),
(12, 'content/upload/post_image/hp-post_imagefjrhatk7l.webp', NULL, NULL, '2021-09-03 03:15:45', '2021-09-03 03:15:45'),
(13, 'content/upload/post_image/hp-post_imageg8sodefzd.gif', NULL, NULL, '2021-09-03 03:48:20', '2021-09-03 03:48:20'),
(14, 'content/upload/post_image/hp-post_imageunodwrpyq.gif', NULL, NULL, '2021-09-03 04:12:45', '2021-09-03 04:12:45'),
(15, 'content/upload/post_image/hp-post_imagembfgfq61f.gif', NULL, NULL, '2021-09-03 04:14:41', '2021-09-03 04:14:41'),
(16, 'content/upload/post_image/hp-post_imageshfhwj2tu.gif', NULL, NULL, '2021-09-03 04:16:17', '2021-09-03 04:16:17'),
(17, 'content/upload/post_image/hp-post_imagel4rbahwo8.gif', NULL, NULL, '2021-09-03 04:16:52', '2021-09-03 04:16:52'),
(18, 'content/upload/post_image/post_imagecvw0ysgza.gif', NULL, NULL, '2021-09-03 04:27:17', '2021-09-03 04:27:17'),
(19, 'content/upload/post_image/post_imageprk2jansw.gif', NULL, NULL, '2021-09-03 04:27:17', '2021-09-03 04:27:17'),
(20, 'content/upload/post_image/post_image8wtg12h6v.gif', NULL, NULL, '2021-09-03 05:39:19', '2021-09-03 05:39:19'),
(21, 'content/upload/post_image/post_imageyrv9kja01.gif', NULL, NULL, '2021-09-04 00:29:16', '2021-09-04 00:29:16'),
(22, 'content/upload/post_image/post_imageuyzsd7teb.gif', NULL, NULL, '2021-09-04 00:32:12', '2021-09-04 00:32:12'),
(23, 'content/upload/post_image/post_imageipofalljz.gif', NULL, NULL, '2021-09-04 00:32:28', '2021-09-04 00:32:28'),
(24, 'content/upload/post_image/post_imagexxqsinru7.gif', NULL, NULL, '2021-09-04 00:35:02', '2021-09-04 00:35:02'),
(25, 'content/upload/post_image/post_imaged5874wbtz.gif', NULL, NULL, '2021-09-04 00:35:17', '2021-09-04 00:35:17'),
(26, 'content/upload/post_image/post_imagemf3y46syk.gif', NULL, NULL, '2021-09-04 00:35:50', '2021-09-04 00:35:50'),
(27, 'content/upload/post_image/post_imagevjyeimezo.gif', NULL, NULL, '2021-09-04 00:36:08', '2021-09-04 00:36:08'),
(28, 'content/upload/post_image/post_imagew8lm4kwug.gif', NULL, NULL, '2021-09-04 00:37:27', '2021-09-04 00:37:27'),
(29, 'content/upload/post_image/post_imagevfahougek.gif', NULL, NULL, '2021-09-04 00:37:56', '2021-09-04 00:37:56'),
(30, 'content/upload/post_image/post_image2oa6ndyme.gif', NULL, NULL, '2021-09-04 00:38:17', '2021-09-04 00:38:17'),
(31, 'content/upload/post_image/post_imageftpkatwev.gif', NULL, NULL, '2021-09-04 00:38:36', '2021-09-04 00:38:36'),
(32, 'content/upload/post_image/post_imagepbxqrafij.gif', NULL, NULL, '2021-09-04 00:38:51', '2021-09-04 00:38:51'),
(33, 'content/upload/post_image/post_imageidi7dwvca.gif', NULL, NULL, '2021-09-04 00:39:13', '2021-09-04 00:39:13'),
(34, 'content/upload/post_image/post_imagefnxuewcdl.gif', NULL, NULL, '2021-09-04 00:39:45', '2021-09-04 00:39:45'),
(35, 'content/upload/post_image/post_imagezjrgoikep.gif', NULL, NULL, '2021-09-04 00:41:30', '2021-09-04 00:41:30'),
(36, 'content/upload/post_image/post_image79xgrhmor.jpg', NULL, NULL, '2021-09-04 00:41:52', '2021-09-04 00:41:52'),
(37, 'content/upload/post_image/post_image2hrutdmcv.gif', NULL, NULL, '2021-09-04 00:42:13', '2021-09-04 00:42:13'),
(38, 'content/upload/post_image/post_imagegmk4em4dg.gif', NULL, NULL, '2021-09-04 00:42:45', '2021-09-04 00:42:45'),
(39, 'content/upload/post_image/post_imagevgnunmvbu.jpg', NULL, NULL, '2021-09-04 00:43:04', '2021-09-04 00:43:04'),
(40, 'content/upload/post_image/hp-post_imagezxdno5qvr.webp', NULL, NULL, '2021-09-04 23:30:01', '2021-09-04 23:30:01'),
(41, 'content/upload/post_image/hp-post_imageouy59rpvo.webp', NULL, NULL, '2021-09-05 00:09:24', '2021-09-05 00:09:24'),
(42, 'content/upload/post_image/hp-post_imageqgyzgkd9q.webp', NULL, NULL, '2021-09-05 00:10:14', '2021-09-05 00:10:14'),
(43, 'content/upload/post_image/hp-post_imagepkcq3qx5z.webp', NULL, NULL, '2021-09-05 00:10:49', '2021-09-05 00:10:49'),
(44, 'content/upload/post_image/hp-post_imagelolenoaem.webp', NULL, NULL, '2021-09-05 00:11:54', '2021-09-05 00:11:54'),
(45, 'content/upload/post_image/hp-post_imagee8a4axkem.webp', NULL, NULL, '2021-09-05 00:13:44', '2021-09-05 00:13:44'),
(46, 'content/upload/post_image/hp-post_imagehqg9hbtkn.webp', NULL, NULL, '2021-09-05 00:14:37', '2021-09-05 00:14:37'),
(47, 'content/upload/post_image/hp-post_imageux7ahzsj2.webp', NULL, NULL, '2021-09-05 00:14:55', '2021-09-05 00:14:55'),
(48, 'content/upload/post_image/hp-post_imageq1hsdqqul.webp', NULL, NULL, '2021-09-05 00:18:41', '2021-09-05 00:18:41'),
(49, 'content/upload/post_image/hp-post_imagepbpujfrvx.webp', NULL, NULL, '2021-09-05 01:11:08', '2021-09-05 01:11:08'),
(50, 'content/upload/post_image/hp-post_imagexrnpp2hmo.webp', NULL, NULL, '2021-09-05 01:13:28', '2021-09-05 01:13:28'),
(51, 'content/upload/post_image/hp-post_imagefnkrblixj.webp', NULL, NULL, '2021-09-05 01:21:01', '2021-09-05 01:21:01'),
(52, 'content/upload/post_image/hp-post_imageru0xm2jgn.webp', 'Elon musk', NULL, '2021-09-06 03:32:47', '2021-09-06 03:32:57'),
(53, 'content/upload/post_image/hp-post_imagehed5arrku.webp', NULL, NULL, '2021-09-07 02:19:41', '2021-09-07 02:19:41'),
(54, 'content/upload/post_image/hp-post_imageapjumjyma.webp', NULL, NULL, '2021-09-07 02:19:51', '2021-09-07 02:19:51'),
(55, 'content/upload/post_image/hp-post_imagerpk0qn74t.webp', NULL, NULL, '2021-09-07 02:20:29', '2021-09-07 02:20:29'),
(56, 'content/upload/post_image/hp-post_imagewwkr3fodc.webp', NULL, NULL, '2021-09-07 02:21:38', '2021-09-07 02:21:38'),
(57, 'content/upload/post_image/hp-post_imagedopp78tvn.webp', NULL, NULL, '2021-09-07 02:22:31', '2021-09-07 02:22:31'),
(58, 'content/upload/post_image/hp-post_imaged5fqappcu.webp', NULL, NULL, '2021-09-07 05:37:19', '2021-09-07 05:37:19'),
(59, 'content/upload/post_image/hp-post_imagerg6i9ueye.webp', NULL, NULL, '2021-09-07 06:23:44', '2021-09-07 06:23:44'),
(60, 'content/upload/post_image/hp-post_imagetyqubakvc.webp', NULL, NULL, '2021-09-08 02:05:31', '2021-09-08 02:05:31'),
(61, 'content/upload/post_image/hp-post_imagef9phuchbs.webp', NULL, NULL, '2021-09-08 03:16:02', '2021-09-08 03:16:02'),
(62, 'content/upload/post_image/hp-post_image7oxhc8pdz.webp', NULL, NULL, '2021-09-08 05:51:10', '2021-09-08 05:51:10'),
(63, 'content/upload/post_image/hp-post_imagenmdg4nrtz.webp', NULL, NULL, '2021-09-08 11:28:51', '2021-09-08 11:28:51'),
(64, 'content/upload/post_image/hp-post_imagekg0ga0jrs.webp', NULL, NULL, '2021-09-09 09:54:29', '2021-09-09 09:54:29'),
(65, 'content/upload/post_image/hp-post_imagefjqhro26k.webp', NULL, NULL, '2021-09-09 11:24:39', '2021-09-09 11:24:39'),
(66, 'content/upload/post_image/hp-post_image4hjgiatzi.webp', NULL, NULL, '2021-09-09 12:19:30', '2021-09-09 12:19:30'),
(67, 'content/upload/post_image/hp-post_imagezbgbwktsp.webp', NULL, NULL, '2021-09-10 01:07:48', '2021-09-10 01:07:48'),
(68, 'content/upload/post_image/hp-post_image9dcsrmz5k.webp', NULL, NULL, '2021-09-10 01:22:26', '2021-09-10 01:22:26'),
(69, 'content/upload/post_image/hp-post_imagerhfvbosxi.webp', NULL, NULL, '2021-09-10 02:03:34', '2021-09-10 02:03:34'),
(70, 'content/upload/post_image/hp-post_imagejt62sgqbf.webp', NULL, NULL, '2021-09-10 02:29:17', '2021-09-10 02:29:17'),
(71, 'content/upload/post_image/hp-post_imagefamg71oxd.webp', NULL, NULL, '2021-09-10 02:43:15', '2021-09-10 02:43:15'),
(72, 'content/upload/post_image/hp-post_imageew3wanoso.webp', NULL, NULL, '2021-09-10 12:03:36', '2021-09-10 12:03:36'),
(73, 'content/upload/post_image/hp-post_imagetmwq7noia.webp', NULL, NULL, '2021-09-10 12:42:28', '2021-09-10 12:42:28'),
(74, 'content/upload/post_image/hp-post_imagen3gxnltje.webp', NULL, NULL, '2021-09-11 01:49:21', '2021-09-11 01:49:21'),
(75, 'content/upload/post_image/hp-post_imageeogmn3cwl.webp', NULL, NULL, '2021-09-11 02:47:53', '2021-09-11 02:47:53'),
(76, 'content/upload/post_image/hp-post_imageh88xogdoq.webp', NULL, NULL, '2021-09-11 06:45:19', '2021-09-11 06:45:19'),
(77, 'content/upload/post_image/hp-post_imageickmi8quq.webp', NULL, NULL, '2021-09-11 08:21:53', '2021-09-11 08:21:53'),
(78, 'content/upload/post_image/hp-post_imagewyy1l5idt.webp', NULL, NULL, '2021-09-11 08:48:05', '2021-09-11 08:48:05'),
(79, 'content/upload/post_image/hp-post_image6ih54tw5m.webp', NULL, NULL, '2021-09-11 15:19:03', '2021-09-11 15:19:03'),
(80, 'content/upload/post_image/hp-post_image0zild6com.webp', NULL, NULL, '2021-09-11 15:35:45', '2021-09-11 15:35:45'),
(81, 'content/upload/post_image/hp-post_imageabeo51ni8.webp', NULL, NULL, '2021-09-11 16:43:38', '2021-09-11 16:43:38'),
(82, 'content/upload/post_image/hp-post_imageoebs5ezrw.webp', NULL, NULL, '2021-09-11 17:24:25', '2021-09-11 17:24:25'),
(83, 'content/upload/post_image/hp-post_imageqarbv2hsf.webp', NULL, NULL, '2021-09-12 03:09:12', '2021-09-12 03:09:12'),
(84, 'content/upload/post_image/hp-post_imagexzmm7lnwb.webp', NULL, NULL, '2021-09-12 03:27:50', '2021-09-12 03:27:50'),
(85, 'content/upload/post_image/hp-post_imagepflzd9qis.webp', NULL, NULL, '2021-09-12 13:09:10', '2021-09-12 13:09:10'),
(86, 'content/upload/post_image/hp-post_image59tvguagn.webp', NULL, NULL, '2021-09-12 15:42:06', '2021-09-12 15:42:06'),
(87, 'content/upload/post_image/hp-post_imagejfxkltiza.webp', NULL, NULL, '2021-09-12 17:28:07', '2021-09-12 17:28:07'),
(88, 'content/upload/post_image/hp-post_imageidvqatxdu.webp', NULL, NULL, '2021-09-13 02:10:08', '2021-09-13 02:10:08'),
(89, 'content/upload/post_image/hp-post_imageaubgg9bus.webp', NULL, NULL, '2021-09-13 12:51:01', '2021-09-13 12:51:01'),
(90, 'content/upload/post_image/hp-post_imagew3kcqylci.webp', NULL, NULL, '2021-09-13 12:53:37', '2021-09-13 12:53:37'),
(91, 'content/upload/post_image/hp-post_imageug8wo9fkr.webp', NULL, NULL, '2021-09-14 02:42:53', '2021-09-14 02:42:53'),
(92, 'content/upload/post_image/hp-post_imageyw8ktj9et.webp', NULL, NULL, '2021-09-14 03:57:41', '2021-09-14 03:57:41'),
(93, 'content/upload/post_image/hp-post_imagebxvtlmroo.webp', NULL, NULL, '2021-09-14 14:13:10', '2021-09-14 14:13:10'),
(94, 'content/upload/post_image/hp-post_imager0endpeo4.webp', NULL, NULL, '2021-09-14 15:46:16', '2021-09-14 15:46:16'),
(95, 'content/upload/post_image/hp-post_imageumac0fu3o.webp', NULL, NULL, '2021-09-14 17:24:34', '2021-09-14 17:24:34'),
(96, 'content/upload/post_image/hp-post_imagegxrgybnc4.webp', NULL, NULL, '2021-09-15 12:22:55', '2021-09-15 12:22:55'),
(97, 'content/upload/post_image/hp-post_imagelegdxsdk1.webp', NULL, NULL, '2021-09-15 12:22:57', '2021-09-15 12:22:57'),
(98, 'content/upload/post_image/hp-post_imagefuc3embgz.webp', NULL, NULL, '2021-09-15 12:28:33', '2021-09-15 12:28:33'),
(99, 'content/upload/post_image/hp-post_imageuolwmu7v3.webp', NULL, NULL, '2021-09-15 13:33:36', '2021-09-15 13:33:36'),
(100, 'content/upload/post_image/hp-post_imagerctond5ty.webp', NULL, NULL, '2021-09-15 14:24:26', '2021-09-15 14:24:26'),
(101, 'content/upload/post_image/hp-post_imageytilofxvu.webp', NULL, NULL, '2021-09-20 17:29:27', '2021-09-20 17:29:27'),
(102, 'content/upload/post_image/hp-post_imagesp3ffdqyi.webp', NULL, NULL, '2021-09-20 17:29:53', '2021-09-20 17:29:53'),
(103, 'content/upload/post_image/hp-post_imagegqkyv1n5f.webp', NULL, NULL, '2021-09-22 03:31:11', '2021-09-22 03:31:11'),
(104, 'content/upload/post_image/hp-post_imagemt7bzenhq.webp', NULL, NULL, '2021-09-22 03:32:32', '2021-09-22 03:32:32'),
(105, 'content/upload/post_image/post_imagemr3sud0hj.png', NULL, NULL, '2021-09-22 03:47:54', '2021-09-22 03:47:54'),
(106, 'content/upload/post_image/hp-post_imageeak7tzdue.webp', NULL, NULL, '2021-09-22 03:49:15', '2021-09-22 03:49:15'),
(107, 'content/upload/post_image/hp-post_imagerleu0mwbt.webp', NULL, NULL, '2021-09-22 03:49:26', '2021-09-22 03:49:26'),
(108, 'content/upload/post_image/hp-post_imagexxfpesgrj.webp', NULL, NULL, '2021-09-22 03:50:30', '2021-09-22 03:50:30'),
(109, 'content/upload/post_image/hp-post_imageprmg2jk8g.webp', NULL, NULL, '2021-09-22 04:02:48', '2021-09-22 04:02:48'),
(110, 'content/upload/post_image/hp-post_image2ysnyfzzo.webp', NULL, NULL, '2021-09-22 04:03:11', '2021-09-22 04:03:11'),
(111, 'content/upload/post_image/hp-post_imageic0iiszls.webp', NULL, NULL, '2021-09-22 04:03:21', '2021-09-22 04:03:21'),
(112, 'content/upload/post_image/hp-post_imagevxtxcdvuv.webp', NULL, NULL, '2021-09-22 04:05:02', '2021-09-22 04:05:02'),
(113, 'content/upload/post_image/hp-post_imagexxvuk6hfp.webp', NULL, NULL, '2021-09-22 04:13:02', '2021-09-22 04:13:02'),
(114, 'content/upload/post_image/hp-post_imagepvb2azojk.webp', NULL, NULL, '2021-09-22 04:13:35', '2021-09-22 04:13:35'),
(115, 'content/upload/post_image/hp-post_imagesgywyjcge.webp', NULL, NULL, '2021-09-22 04:18:37', '2021-09-22 04:18:37'),
(116, 'content/upload/post_image/hp-post_imagecgljny28l.webp', NULL, NULL, '2021-09-22 04:57:20', '2021-09-22 04:57:20'),
(117, 'content/upload/post_image/hp-post_imagew62rjv1kf.webp', NULL, NULL, '2021-09-22 04:57:57', '2021-09-22 04:57:57'),
(118, 'content/upload/post_image/post_image521jpvhel.png', NULL, NULL, '2021-09-22 05:32:00', '2021-09-22 05:32:00'),
(119, 'content/upload/post_image/post_imageeq5ftqvgv.png', NULL, NULL, '2021-09-22 05:32:00', '2021-09-22 05:32:00'),
(120, 'content/upload/post_image/post_imagejhnsekhvy.gif', NULL, NULL, '2021-09-22 05:32:19', '2021-09-22 05:32:19'),
(121, 'content/upload/post_image/post_image6tutctrp0.gif', NULL, NULL, '2021-09-22 05:32:40', '2021-09-22 05:32:40'),
(122, 'content/upload/post_image/post_imagek4iojpprc.gif', NULL, NULL, '2021-09-22 05:34:26', '2021-09-22 05:34:26'),
(123, 'content/upload/post_image/post_imagejstpc78gd.gif', NULL, NULL, '2021-09-22 05:35:35', '2021-09-22 05:35:35'),
(124, 'content/upload/post_image/post_imager6hkhlt7h.gif', NULL, NULL, '2021-09-22 05:36:01', '2021-09-22 05:36:01'),
(125, 'content/upload/post_image/post_imagegdw2fcfk5.gif', NULL, NULL, '2021-09-22 05:36:19', '2021-09-22 05:36:19'),
(126, 'content/upload/post_image/post_image6zibota25.gif', NULL, NULL, '2021-09-22 10:12:02', '2021-09-22 10:12:02'),
(127, 'content/upload/post_image/post_imagem56iahpuk.gif', NULL, NULL, '2021-09-22 10:15:57', '2021-09-22 10:15:57'),
(128, 'content/upload/post_image/post_image5m1nvk63j.gif', NULL, NULL, '2021-09-22 10:16:26', '2021-09-22 10:16:26'),
(129, 'content/upload/post_image/post_image5glhtgxld.jpg', NULL, NULL, '2021-09-22 10:17:06', '2021-09-22 10:17:06'),
(130, 'content/upload/post_image/post_imageynvewauno.gif', NULL, NULL, '2021-09-22 10:19:00', '2021-09-22 10:19:00'),
(131, 'content/upload/post_image/post_imagehvhxu7wyn.gif', NULL, NULL, '2021-09-22 10:19:02', '2021-09-22 10:19:02'),
(132, 'content/upload/post_image/post_imagenlk0onwcc.gif', NULL, NULL, '2021-09-22 10:19:54', '2021-09-22 10:19:54'),
(133, 'content/upload/post_image/post_imagew854xb1ly.gif', NULL, NULL, '2021-09-22 10:20:32', '2021-09-22 10:20:32'),
(134, 'content/upload/post_image/hp-post_image5usr3yjqg.webp', NULL, NULL, '2021-09-22 10:54:52', '2021-09-22 10:54:52'),
(135, 'content/upload/post_image/hp-post_imageu2ggw6qhp.webp', NULL, NULL, '2021-09-22 11:07:49', '2021-09-22 11:07:49'),
(136, 'content/upload/post_image/hp-post_imagepv7nbxbe2.webp', NULL, NULL, '2021-09-23 23:41:38', '2021-09-23 23:41:38'),
(137, 'content/upload/post_image/hp-post_imagekgn4bq0jx.webp', NULL, NULL, '2021-09-27 01:57:53', '2021-09-27 01:57:53'),
(138, 'content/upload/post_image/hp-post_imagembziqkjkw.webp', NULL, NULL, '2021-09-27 01:58:43', '2021-09-27 01:58:43'),
(139, 'content/upload/post_image/hp-post_imageva91r3jwt.webp', NULL, NULL, '2021-09-27 02:02:58', '2021-09-27 02:02:58'),
(140, 'content/upload/post_image/hp-post_imagedw18nwpwk.webp', NULL, NULL, '2021-09-27 02:03:16', '2021-09-27 02:03:16'),
(141, 'content/upload/post_image/hp-post_image3chht3y2s.webp', 'bloodd', NULL, '2021-09-27 02:09:21', '2021-10-02 06:46:08'),
(142, 'content/upload/post_image/hp-post_imagephxmzvytc.webp', NULL, NULL, '2021-09-27 02:11:56', '2021-09-27 02:11:56'),
(143, 'content/upload/post_image/hp-post_imageljv4sqho3.webp', NULL, NULL, '2021-09-27 02:12:08', '2021-09-27 02:12:08'),
(144, 'content/upload/post_image/hp-post_imageabkivsfuz.webp', NULL, NULL, '2021-09-27 02:12:18', '2021-09-27 02:12:18'),
(145, 'content/upload/post_image/hp-post_image5jvbrnzrc.webp', NULL, NULL, '2021-09-27 02:12:47', '2021-09-27 02:12:47'),
(146, 'content/upload/post_image/hp-post_image9shciad29.webp', NULL, NULL, '2021-09-27 02:14:17', '2021-09-27 02:14:17'),
(147, 'content/upload/post_image/post_imagezxelxrnn9.gif', NULL, NULL, '2021-09-29 00:31:56', '2021-09-29 00:31:56'),
(148, 'content/upload/post_image/post_image7ehvzmdc5.gif', NULL, NULL, '2021-09-29 00:32:46', '2021-09-29 00:32:46'),
(149, 'content/upload/post_image/post_image4yhl7johl.gif', NULL, NULL, '2021-09-29 00:38:25', '2021-09-29 00:38:25'),
(150, 'content/upload/post_image/post_imagebb055k0yj.gif', NULL, NULL, '2021-09-29 00:39:47', '2021-09-29 00:39:47'),
(151, 'content/upload/post_image/post_imagelheeoqlid.gif', NULL, NULL, '2021-09-29 00:40:09', '2021-09-29 00:40:09'),
(152, 'content/upload/post_image/post_image3j45ugwkj.gif', NULL, NULL, '2021-09-29 06:54:52', '2021-09-29 06:54:52'),
(153, 'content/upload/post_image/post_image50q0f2ipw.gif', 'NJN', NULL, '2021-09-29 06:55:03', '2021-10-01 11:25:55'),
(154, 'content/upload/post_image/hp-post_imageogii8fs17.webp', NULL, NULL, '2021-10-01 11:26:32', '2021-10-01 11:26:32'),
(155, 'content/upload/post_image/hp-post_image1nr9f6bwy.webp', 'adfa', 'adfa', '2021-10-01 11:26:33', '2021-10-02 06:39:55'),
(156, 'content/upload/post_image/hp-post_imagegbd3esdhz.webp', NULL, NULL, '2021-10-01 11:26:33', '2021-10-01 11:26:33'),
(157, 'content/upload/post_image/hp-post_imagedfytp1mqy.webp', 'blood', NULL, '2021-10-01 11:27:01', '2021-10-02 06:41:34'),
(158, 'content/upload/post_image/hp-1628678673jpgxxrvbzjcq.webp', NULL, NULL, '2021-10-02 06:43:32', '2021-10-02 06:43:32'),
(159, 'content/upload/post_image/ad-13057300-1-1024x92gifdesjxdsotgif', NULL, NULL, '2021-10-02 06:55:28', '2021-10-02 06:55:28'),
(160, 'content/upload/post_image/hp-gorakha-ad-1gifmkhabjrek.webp', NULL, NULL, '2021-10-02 07:48:12', '2021-10-02 07:48:12'),
(161, 'content/upload/post_image/hp-1628678673jpgbb4g7gbl4.webp', NULL, NULL, '2021-10-02 07:52:39', '2021-10-02 07:52:39'),
(162, 'content/upload/post_image/hp-1628678673jpgo4zvmn4d5.webp', NULL, NULL, '2021-10-02 07:52:54', '2021-10-02 07:52:54'),
(163, 'content/upload/post_image/ad-13057300-1-1024x92giftaraxrszcgif', NULL, NULL, '2021-10-02 07:55:08', '2021-10-02 07:55:08'),
(164, 'content/upload/post_image/hp-logopngyz2bmswef.webp', NULL, NULL, '2021-10-18 06:03:58', '2021-10-18 06:03:58'),
(165, 'content/upload/post_image/ad-advancekura-02-1pnghti1fxkhkpng', NULL, NULL, '2021-10-18 15:49:51', '2021-10-18 15:49:51'),
(166, 'content/upload/post_image/hp-3000jpegcutqnbxw4.webp', NULL, NULL, '2021-10-25 06:01:04', '2021-10-25 06:01:04'),
(167, 'content/upload/post_image/hp-a7fb6epnglegxaybuw.webp', NULL, NULL, '2021-10-25 06:01:23', '2021-10-25 06:01:23'),
(168, 'content/upload/post_image/hp-a30ajfiffit0ybep7.webp', NULL, NULL, '2021-10-25 06:01:35', '2021-10-25 06:01:35'),
(169, 'content/upload/post_image/hp-360-f-134945747-64dt5gcatlltiix6ku4qakmmaq85lpkhjpgznmcytt9q.webp', NULL, NULL, '2021-10-25 06:01:43', '2021-10-25 06:01:43'),
(170, 'content/upload/post_image/hp-abcjpgstlrxm7fo.webp', NULL, NULL, '2021-10-25 06:01:54', '2021-10-25 06:01:54'),
(171, 'content/upload/post_image/hp-real-sociedad-vs-mallorcajpgh5eew3oat.webp', NULL, NULL, '2021-10-25 14:19:36', '2021-10-25 14:19:36'),
(172, 'content/upload/post_image/hp-3000jpeg7aaftgiqt.webp', NULL, NULL, '2021-10-25 15:31:14', '2021-10-25 15:31:14'),
(173, 'content/upload/post_image/hp-madhav-kumar-nepal-1jpgmpm1b56vc.webp', NULL, NULL, '2021-10-30 16:50:45', '2021-10-30 16:50:45'),
(174, 'content/upload/post_image/ad-breakingnewsgifitkuqkygggif', NULL, NULL, '2021-11-01 08:16:42', '2021-11-01 08:16:42'),
(175, 'content/upload/post_image/hp-bhim-acharyajpg2wov0azyb.webp', NULL, NULL, '2021-11-01 16:02:11', '2021-11-01 16:02:11'),
(176, 'content/upload/post_image/hp-supreme-courtjpgbpw0h9mtd.webp', NULL, NULL, '2021-11-01 16:06:10', '2021-11-01 16:06:10'),
(177, 'content/upload/post_image/hp-balkrishna-2-1536x1024jpg3xwnxkdvp.webp', NULL, NULL, '2021-11-01 17:13:46', '2021-11-01 17:13:46'),
(178, 'content/upload/post_image/hp-1737199540supreme-court-1536x695jpeggbxclrzyl.webp', NULL, NULL, '2021-11-01 17:26:43', '2021-11-01 17:26:43'),
(179, 'content/upload/post_image/hp-rajendra-rai-26xqq2sjc4pngyf6qa5hvz.webp', NULL, NULL, '2021-11-01 17:35:15', '2021-11-01 17:35:15'),
(180, 'content/upload/post_image/hp-footballjpgbsdfgxjlw.webp', NULL, NULL, '2021-11-01 17:54:44', '2021-11-01 17:54:44'),
(181, 'content/upload/post_image/hp-rajendra-raijpgug4duajxd.webp', NULL, NULL, '2021-11-02 15:02:28', '2021-11-02 15:02:28'),
(182, 'content/upload/post_image/hp-collage-7-scaledjpgjlzfstuqd.webp', NULL, NULL, '2021-11-02 15:11:32', '2021-11-02 15:11:32'),
(183, 'content/upload/post_image/hp-img-9213jpgkqmpng8u2.webp', NULL, NULL, '2021-11-04 12:33:18', '2021-11-04 12:33:18'),
(184, 'content/upload/post_image/hp-img-9213jpgcl1af0lie.webp', NULL, NULL, '2021-11-04 12:33:22', '2021-11-04 12:33:22'),
(185, 'content/upload/post_image/hp-img-9305jpgzl11bypow.webp', NULL, NULL, '2021-11-04 12:42:33', '2021-11-04 12:42:33'),
(186, 'content/upload/post_image/hp-251199185-285138206825151-3696344389188169492-njpg80btxiwrc.webp', NULL, NULL, '2021-11-04 12:48:51', '2021-11-04 12:48:51'),
(187, 'content/upload/post_image/hp-rajendrapandey-20210913193447jpgvg6fd2tvg.webp', NULL, NULL, '2021-11-08 20:18:34', '2021-11-08 20:18:34'),
(188, 'content/upload/post_image/hp-sarwochjpgrchysex96.webp', NULL, NULL, '2021-11-08 20:23:32', '2021-11-08 20:23:32'),
(189, 'content/upload/post_image/hp-deuba-prachanda-upendrajpgmonvzs14r.webp', NULL, NULL, '2021-11-08 20:34:16', '2021-11-08 20:34:16'),
(190, 'content/upload/post_image/hp-chyasal-youth-clubjpgsmz1ecwtg.webp', NULL, NULL, '2021-11-08 20:40:31', '2021-11-08 20:40:31'),
(191, 'content/upload/post_image/hp-cpn-umljpgkvbrp5umr.webp', NULL, NULL, '2021-11-08 20:45:04', '2021-11-08 20:45:04'),
(192, 'content/upload/post_image/hp-cpn-umljpgqzfc8dyrr.webp', NULL, NULL, '2021-11-08 20:45:06', '2021-11-08 20:45:06'),
(193, 'content/upload/post_image/hp-capturejpginxlmlrk2.webp', NULL, NULL, '2021-11-09 08:23:23', '2021-11-09 08:23:23'),
(194, 'content/upload/post_image/hp-kharna1-13jpgrbnxnprcl.webp', NULL, NULL, '2021-11-09 08:24:28', '2021-11-09 08:24:28'),
(195, 'content/upload/post_image/hp-253859392-2654556468174509-4161704161715013772-njpg0lkttigu2.webp', NULL, NULL, '2021-11-09 14:14:31', '2021-11-09 14:14:31'),
(196, 'content/upload/post_image/hp-screenshot-866pngbj9bnf2pv.webp', NULL, NULL, '2021-11-09 18:20:56', '2021-11-09 18:20:56'),
(197, 'content/upload/post_image/hp-screenshot-866pngwsak4oite.webp', NULL, NULL, '2021-11-09 18:21:02', '2021-11-09 18:21:02'),
(198, 'content/upload/post_image/hp-pm-and-rastrapatijpgvbeogualb.webp', NULL, NULL, '2021-11-09 18:26:10', '2021-11-09 18:26:10'),
(199, 'content/upload/post_image/hp-251893470-4701436396616601-3878125665934875236-njpghx396hqsd.webp', NULL, NULL, '2021-11-09 18:32:31', '2021-11-09 18:32:31'),
(200, 'content/upload/post_image/ad-whatsapp-video-2021-08-30-at-113953-amgif0yniumzltgif', NULL, NULL, '2021-11-09 20:44:51', '2021-11-09 20:44:51'),
(201, 'content/upload/post_image/ad-premier-steel-1200x110px-gif-for-purbeli-newsgif5u6klm7eqgif', NULL, NULL, '2021-11-09 20:48:54', '2021-11-09 20:48:54'),
(202, 'content/upload/post_image/ad-10gifec1hqdjqvgif', NULL, NULL, '2021-11-09 20:54:59', '2021-11-09 20:54:59'),
(203, 'content/upload/post_image/ad-10gif1tnjqytxigif', NULL, NULL, '2021-11-09 20:55:00', '2021-11-09 20:55:00'),
(204, 'content/upload/post_image/ad-10gifxo036lblygif', NULL, NULL, '2021-11-09 20:55:04', '2021-11-09 20:55:04'),
(205, 'content/upload/post_image/ad-sunflow-1150x100gifpy1nmvv2fgif', NULL, NULL, '2021-11-09 20:59:55', '2021-11-09 20:59:55'),
(206, 'content/upload/post_image/hp-img-0180jpgzetsmimqn.webp', NULL, NULL, '2021-11-10 14:58:55', '2021-11-10 14:58:55'),
(207, 'content/upload/post_image/hp-15096188991509598672oil-nigam-super-final1-768x497jpg3mo6ebnxd.webp', NULL, NULL, '2021-11-10 21:48:47', '2021-11-10 21:48:47'),
(208, 'content/upload/post_image/hp-nepal-police-headquartersjpgbxgojbqor.webp', NULL, NULL, '2021-11-11 16:47:02', '2021-11-11 16:47:02'),
(209, 'content/upload/post_image/hp-nepal-police-headquartersjpgtkyigt9kx.webp', NULL, NULL, '2021-11-11 16:47:15', '2021-11-11 16:47:15'),
(210, 'content/upload/post_image/hp-corona-image-1-1-3-768x497jpgwibe4cdn5.webp', NULL, NULL, '2021-11-11 17:04:10', '2021-11-11 17:04:10'),
(211, 'content/upload/post_image/hp-corona-image-1-1-3-768x497jpgrqnhlgldl.webp', NULL, NULL, '2021-11-11 17:04:14', '2021-11-11 17:04:14'),
(212, 'content/upload/post_image/hp-pm-janaganana-1536x1024jpg23cf60990.webp', NULL, NULL, '2021-11-11 17:19:43', '2021-11-11 17:19:43'),
(213, 'content/upload/post_image/hp-kutnejpgbpb7l9z2y.webp', NULL, NULL, '2021-11-11 18:02:48', '2021-11-11 18:02:48'),
(214, 'content/upload/post_image/hp-sssssssssssssjpghkcpny2a9.webp', NULL, NULL, '2021-11-11 18:04:31', '2021-11-11 18:04:31'),
(215, 'content/upload/post_image/hp-sssssssssssssjpg6thu1bhvz.webp', NULL, NULL, '2021-11-11 18:23:15', '2021-11-11 18:23:15'),
(216, 'content/upload/post_image/hp-jayramjpgegwnkp3ev.webp', NULL, NULL, '2021-11-11 19:48:25', '2021-11-11 19:48:25'),
(217, 'content/upload/post_image/hp-national-examination-boardjpgvkzbxc62l.webp', NULL, NULL, '2021-11-12 15:02:40', '2021-11-12 15:02:40'),
(218, 'content/upload/post_image/ad-ad-sunflow-1150x100gifpy1nmvv2fgif9mukl2gdp', NULL, NULL, '2021-11-12 15:29:28', '2021-11-12 15:29:28'),
(219, 'content/upload/post_image/hp-chandeshworjpgdgf0cqnzk.webp', NULL, NULL, '2021-11-12 17:12:17', '2021-11-12 17:12:17'),
(220, 'content/upload/post_image/hp-uml-logojpgnjwknopqf.webp', NULL, NULL, '2021-11-12 17:16:38', '2021-11-12 17:16:38'),
(221, 'content/upload/post_image/hp-khopjpg4ti2arvb8.webp', NULL, NULL, '2021-11-12 17:26:56', '2021-11-12 17:26:56'),
(222, 'content/upload/post_image/hp-birodh-khatiwada-2jpgld6v4j51c.webp', NULL, NULL, '2021-11-12 17:30:10', '2021-11-12 17:30:10'),
(223, 'content/upload/post_image/hp-prades-1jpgxtafwmkco.webp', NULL, NULL, '2021-11-14 18:20:52', '2021-11-14 18:20:52'),
(224, 'content/upload/post_image/hp-256222852-1017792588952775-3224896604160467137-njpgtv36835hi.webp', NULL, NULL, '2021-11-14 20:19:22', '2021-11-14 20:19:22'),
(225, 'content/upload/post_image/hp-245336534-4611180938927188-140708669730490250-njpgxbp1wua9y.webp', NULL, NULL, '2021-11-14 22:13:18', '2021-11-14 22:13:18'),
(226, 'content/upload/post_image/hp-255456692-4808287065883254-4861651510366103834-njpg51vjiy4zs.webp', NULL, NULL, '2021-11-14 22:47:50', '2021-11-14 22:47:50'),
(227, 'content/upload/post_image/hp-257366587-642662490438464-4080001607798959148-njpgcxo0oz7ar.webp', NULL, NULL, '2021-11-14 23:10:04', '2021-11-14 23:10:04'),
(228, 'content/upload/post_image/hp-ghsdfghsfghjpge1htiafv8.webp', NULL, NULL, '2021-11-14 23:31:58', '2021-11-14 23:31:58'),
(229, 'content/upload/post_image/hp-255449639-2693389710970230-6287787457452153370-njpguzmjg1ouk.webp', NULL, NULL, '2021-11-15 21:50:06', '2021-11-15 21:50:06'),
(230, 'content/upload/post_image/hp-255449639-2693389710970230-6287787457452153370-njpgdf7iquapv.webp', NULL, NULL, '2021-11-15 21:58:44', '2021-11-15 21:58:44'),
(231, 'content/upload/post_image/hp-rajandra-mahatojpgmlnfrbhgd.webp', NULL, NULL, '2021-11-16 15:33:19', '2021-11-16 15:33:19'),
(232, 'content/upload/post_image/hp-deubajpgfhwx8zqy1.webp', NULL, NULL, '2021-11-16 15:38:32', '2021-11-16 15:38:32'),
(233, 'content/upload/post_image/hp-ramnaresh-ray-scaledjpegvdxtwfjfw.webp', NULL, NULL, '2021-11-16 15:45:22', '2021-11-16 15:45:22'),
(234, 'content/upload/post_image/hp-pradesh1jpg5h8c6f06x.webp', NULL, NULL, '2021-11-16 15:54:29', '2021-11-16 15:54:29'),
(235, 'content/upload/post_image/hp-supreme-court-of-nepal-1-e1609762107901jpgcv3nr7rou.webp', NULL, NULL, '2021-11-16 17:53:32', '2021-11-16 17:53:32'),
(236, 'content/upload/post_image/hp-umljpge51jpjbr6.webp', NULL, NULL, '2021-11-16 21:59:53', '2021-11-16 21:59:53'),
(237, 'content/upload/post_image/hp-satalightjpgsqllhnfkf.webp', NULL, NULL, '2021-11-16 23:00:47', '2021-11-16 23:00:47'),
(238, 'content/upload/post_image/hp-khelkudjpgvjjzpai6z.webp', NULL, NULL, '2021-11-16 23:41:12', '2021-11-16 23:41:12'),
(239, 'content/upload/post_image/hp-upendra-yadavjpgynsqh1dtc.webp', NULL, NULL, '2021-11-16 23:49:30', '2021-11-16 23:49:30'),
(240, 'content/upload/post_image/hp-women-cricket-1-768x354jpgcz5cc61u4.webp', NULL, NULL, '2021-11-17 14:30:10', '2021-11-17 14:30:10'),
(241, 'content/upload/post_image/hp-women-cricket-1-768x354jpgtfbn4pc2j.webp', NULL, NULL, '2021-11-17 14:30:14', '2021-11-17 14:30:14'),
(242, 'content/upload/post_image/hp-ppmojpgzlz8gi0vx.webp', NULL, NULL, '2021-11-17 14:39:50', '2021-11-17 14:39:50'),
(243, 'content/upload/post_image/hp-rajendra-1jpgfc4zsl4qw.webp', NULL, NULL, '2021-11-17 14:51:24', '2021-11-17 14:51:24'),
(244, 'content/upload/post_image/hp-viral-fiver-jaro-jpgzdt8aquem.webp', NULL, NULL, '2021-11-17 14:55:42', '2021-11-17 14:55:42'),
(245, 'content/upload/post_image/hp-corona-image-1-1jpgexzbj26jg.webp', NULL, NULL, '2021-11-17 15:07:49', '2021-11-17 15:07:49'),
(246, 'content/upload/post_image/hp-corona-image-1-1jpgkr0l3eu0c.webp', NULL, NULL, '2021-11-17 15:07:53', '2021-11-17 15:07:53'),
(247, 'content/upload/post_image/hp-1608717282-shamabha-thapajpg9b3mjefmr.webp', NULL, NULL, '2021-11-17 16:36:20', '2021-11-17 16:36:20'),
(248, 'content/upload/post_image/hp-nepal-barjpgfwsbd0npc.webp', NULL, NULL, '2021-11-18 14:33:39', '2021-11-18 14:33:39'),
(249, 'content/upload/post_image/hp-kanunpngknknhywwi.webp', NULL, NULL, '2021-11-18 14:38:23', '2021-11-18 14:38:23'),
(250, 'content/upload/post_image/hp-cabinetjpg42qzfklkw.webp', NULL, NULL, '2021-11-18 14:46:25', '2021-11-18 14:46:25'),
(251, 'content/upload/post_image/hp-chiyapngdpk7ut7qo.webp', NULL, NULL, '2021-11-18 14:51:47', '2021-11-18 14:51:47'),
(252, 'content/upload/post_image/hp-okil-baartjpg1rgnhtydy.webp', NULL, NULL, '2021-11-18 15:04:10', '2021-11-18 15:04:10'),
(253, 'content/upload/post_image/hp-bar-press-meetjpghwkmm4lq7.webp', NULL, NULL, '2021-11-18 16:05:22', '2021-11-18 16:05:22'),
(254, 'content/upload/post_image/hp-health-ministry-300x158jpgrfounfblc.webp', NULL, NULL, '2021-11-18 16:25:47', '2021-11-18 16:25:47'),
(255, 'content/upload/post_image/hp-prachandajpgrblzqhabp.webp', NULL, NULL, '2021-11-20 19:03:51', '2021-11-20 19:03:51'),
(256, 'content/upload/post_image/hp-shiva-kumar-mandaljpgu6s0mzdhw.webp', NULL, NULL, '2021-11-20 19:06:45', '2021-11-20 19:06:45'),
(257, 'content/upload/post_image/hp-nepal-bar-police-supreme-courtjpg7zueu3kbc.webp', NULL, NULL, '2021-11-21 15:01:56', '2021-11-21 15:01:56'),
(258, 'content/upload/post_image/hp-madhv-nepaljpgyslwvir22.webp', NULL, NULL, '2021-11-21 15:08:23', '2021-11-21 15:08:23'),
(259, 'content/upload/post_image/hp-chndesharjpg3edy9ecvh.webp', NULL, NULL, '2021-11-21 15:12:09', '2021-11-21 15:12:09'),
(260, 'content/upload/post_image/hp-chndesharjpglbrvednoe.webp', NULL, NULL, '2021-11-21 15:12:33', '2021-11-21 15:12:33'),
(261, 'content/upload/post_image/hp-pradesh2jpgfha2rmg2t.webp', NULL, NULL, '2021-11-21 15:17:24', '2021-11-21 15:17:24'),
(262, 'content/upload/post_image/hp-downloadjfifufnpddoxr.webp', NULL, NULL, '2021-11-21 15:47:28', '2021-11-21 15:47:28'),
(263, 'content/upload/post_image/hp-corona-image-1-1-768x497jpgmfugc6qxr.webp', NULL, NULL, '2021-11-21 17:21:22', '2021-11-21 17:21:22'),
(264, 'content/upload/post_image/hp-uml-standing-commiteejpgcwseqllsd.webp', NULL, NULL, '2021-11-22 15:58:47', '2021-11-22 15:58:47'),
(265, 'content/upload/post_image/hp-pokhara-congress-adhibesan1jpgqwtndso8c.webp', NULL, NULL, '2021-11-22 17:18:37', '2021-11-22 17:18:37'),
(266, 'content/upload/post_image/hp-pokhara-congress-adhibesan1jpgllxfpf0z7.webp', NULL, NULL, '2021-11-22 17:18:52', '2021-11-22 17:18:52'),
(267, 'content/upload/post_image/hp-pokhara-congress-adhibesan1jpg7zfdqu5dd.webp', NULL, NULL, '2021-11-22 17:18:54', '2021-11-22 17:18:54'),
(268, 'content/upload/post_image/hp-pokhara-congress-adhibesan1jpg3kdcrkmrb.webp', NULL, NULL, '2021-11-22 17:18:55', '2021-11-22 17:18:55'),
(269, 'content/upload/post_image/hp-259344383-229765839175588-993310027589469304-njpg1orzekb9l.webp', NULL, NULL, '2021-11-22 17:23:58', '2021-11-22 17:23:58'),
(270, 'content/upload/post_image/hp-259344383-229765839175588-993310027589469304-njpgweeom65qc.webp', NULL, NULL, '2021-11-22 17:23:59', '2021-11-22 17:23:59'),
(271, 'content/upload/post_image/hp-bhim-rawall-1jpgm3pp1ctdg.webp', NULL, NULL, '2021-11-22 17:29:20', '2021-11-22 17:29:20'),
(272, 'content/upload/post_image/hp-bhim-rawall-1jpggmo0rpkew.webp', NULL, NULL, '2021-11-22 17:29:21', '2021-11-22 17:29:21'),
(273, 'content/upload/post_image/hp-259344383-229765839175588-993310027589469304-njpgh08rgykrx.webp', NULL, NULL, '2021-11-22 17:32:49', '2021-11-22 17:32:49'),
(274, 'content/upload/post_image/hp-img-20211122-104401-scaledjpgjvutgql2f.webp', NULL, NULL, '2021-11-23 09:03:50', '2021-11-23 09:03:50'),
(275, 'content/upload/post_image/hp-rastriya-janagadana-censusjpgbuox8tao8.webp', NULL, NULL, '2021-11-23 10:55:01', '2021-11-23 10:55:01'),
(276, 'content/upload/post_image/hp-chandeshworjpgm7jwvke3m.webp', NULL, NULL, '2021-11-23 14:40:21', '2021-11-23 14:40:21'),
(277, 'content/upload/post_image/hp-madhav-nepal-c0dscofxjtjfifzxtihdhbc.webp', NULL, NULL, '2021-11-23 16:39:13', '2021-11-23 16:39:13'),
(278, 'content/upload/post_image/hp-sarbocha-adalatjpgia34qwdat.webp', NULL, NULL, '2021-11-24 16:28:34', '2021-11-24 16:28:34'),
(279, 'content/upload/post_image/hp-sitaulajpgqwtnv3foi.webp', NULL, NULL, '2021-11-24 16:43:45', '2021-11-24 16:43:45'),
(280, 'content/upload/post_image/hp-20211459726-parshurambasnetjpgyoeaybin1.webp', NULL, NULL, '2021-11-24 23:29:17', '2021-11-24 23:29:17'),
(281, 'content/upload/post_image/hp-corona-photo-768x497jpgb0lkk5avl.webp', NULL, NULL, '2021-11-25 16:53:54', '2021-11-25 16:53:54'),
(282, 'content/upload/post_image/hp-uml-logojpgvzpdmosky.webp', NULL, NULL, '2021-11-26 09:39:20', '2021-11-26 09:39:20'),
(283, 'content/upload/post_image/hp-deuba-9jpghvksxynt8.webp', NULL, NULL, '2021-11-26 09:43:18', '2021-11-26 09:43:18'),
(284, 'content/upload/post_image/hp-uml-2jpgwpkjjefbv.webp', NULL, NULL, '2021-11-26 09:45:12', '2021-11-26 09:45:12'),
(285, 'content/upload/post_image/hp-adhibeshanjpgyalsblm02.webp', NULL, NULL, '2021-11-26 11:28:23', '2021-11-26 11:28:23'),
(286, 'content/upload/post_image/hp-chitawan-1jpgu1y5cb4cp.webp', NULL, NULL, '2021-11-26 18:38:51', '2021-11-26 18:38:51'),
(287, 'content/upload/post_image/hp-chitawan-1jpgssszo5jw6.webp', NULL, NULL, '2021-11-26 18:38:57', '2021-11-26 18:38:57'),
(288, 'content/upload/post_image/hp-chitawan-1jpgx6clgi7km.webp', NULL, NULL, '2021-11-26 18:55:28', '2021-11-26 18:55:28'),
(289, 'content/upload/post_image/hp-chitawan-1jpgdorcskp3s.webp', NULL, NULL, '2021-11-26 19:01:01', '2021-11-26 19:01:01'),
(290, 'content/upload/post_image/hp-autai-mancha-ra-5-netajpg62eaqiorm.webp', NULL, NULL, '2021-11-26 19:16:33', '2021-11-26 19:16:33'),
(291, 'content/upload/post_image/hp-koiralajpgtbatzewwq.webp', NULL, NULL, '2021-11-26 19:16:48', '2021-11-26 19:16:48'),
(292, 'content/upload/post_image/hp-254901637-681962139445636-331471152467773215-njpg7kmaflzax.webp', NULL, NULL, '2021-11-28 08:22:37', '2021-11-28 08:22:37'),
(293, 'content/upload/post_image/hp-uml-logo-768x367jpgbjj99fpj6.webp', NULL, NULL, '2021-11-29 15:09:35', '2021-11-29 15:09:35'),
(294, 'content/upload/post_image/hp-uml-logo-768x367jpgpandqe6gj.webp', NULL, NULL, '2021-11-29 15:09:40', '2021-11-29 15:09:40'),
(295, 'content/upload/post_image/hp-badrijpgej3qwaghw.webp', NULL, NULL, '2021-11-29 15:33:55', '2021-11-29 15:33:55'),
(296, 'content/upload/post_image/hp-kp-rawal-copy-scaledjpghubgfd5l7.webp', NULL, NULL, '2021-11-29 15:45:25', '2021-11-29 15:45:25'),
(297, 'content/upload/post_image/hp-kp-rawal-copy-scaledjpg6jgsnujx1.webp', NULL, NULL, '2021-11-29 15:50:11', '2021-11-29 15:50:11'),
(298, 'content/upload/post_image/hp-bhim-bahadur-rawal-kp-sharma-oli1jpgn0xxp8xeb.webp', NULL, NULL, '2021-11-30 14:25:35', '2021-11-30 14:25:35'),
(299, 'content/upload/post_image/hp-download-1jfifxeixpavrn.webp', NULL, NULL, '2021-11-30 16:03:08', '2021-11-30 16:03:08'),
(300, 'content/upload/post_image/hp-oli-7jpgr6gqjyjvv.webp', NULL, NULL, '2021-11-30 16:08:56', '2021-11-30 16:08:56'),
(301, 'content/upload/post_image/hp-ghanashyam-bhusaljpgw0gkogdfv.webp', NULL, NULL, '2021-11-30 16:20:14', '2021-11-30 16:20:14'),
(302, 'content/upload/post_image/hp-gokarna-bistajpglyqp1l6bq.webp', NULL, NULL, '2021-11-30 16:59:07', '2021-11-30 16:59:07'),
(303, 'content/upload/post_image/hp-cpn-uml-1jpgvssxoy5qq.webp', NULL, NULL, '2021-11-30 17:14:01', '2021-11-30 17:14:01'),
(304, 'content/upload/post_image/hp-gyanedra-karki-1jpglp6jcni6c.webp', NULL, NULL, '2021-11-30 17:29:33', '2021-11-30 17:29:33'),
(305, 'content/upload/post_image/hp-prachandajpg5azulu7tv.webp', NULL, NULL, '2021-12-01 15:10:20', '2021-12-01 15:10:20'),
(306, 'content/upload/post_image/hp-madhav-nepaljpg28ldmfycb.webp', NULL, NULL, '2021-12-01 15:22:04', '2021-12-01 15:22:04'),
(307, 'content/upload/post_image/hp-kamal-thapajpg0bhw6fqdn.webp', NULL, NULL, '2021-12-01 15:43:59', '2021-12-01 15:43:59'),
(308, 'content/upload/post_image/hp-kamal-thapa-1jpglmf7xstqn.webp', NULL, NULL, '2021-12-01 15:56:27', '2021-12-01 15:56:27'),
(309, 'content/upload/post_image/hp-k-thapajpglsotd25xh.webp', NULL, NULL, '2021-12-02 14:55:13', '2021-12-02 14:55:13'),
(310, 'content/upload/post_image/hp-gandaki-cabinetjpgtxjb8wenl.webp', NULL, NULL, '2021-12-02 15:03:56', '2021-12-02 15:03:56'),
(311, 'content/upload/post_image/hp-gandakijpgkdqb8broq.webp', NULL, NULL, '2021-12-02 15:06:25', '2021-12-02 15:06:25'),
(312, 'content/upload/post_image/hp-k-thapajpggk2pvgqbd.webp', NULL, NULL, '2021-12-02 15:18:15', '2021-12-02 15:18:15'),
(313, 'content/upload/post_image/hp-bir-bdrpnglf8xqlb0h.webp', NULL, NULL, '2021-12-05 14:27:44', '2021-12-05 14:27:44'),
(314, 'content/upload/post_image/hp-263514093-442426750932184-8721852521021060346-njpgrjziwyzeu.webp', NULL, NULL, '2021-12-05 15:39:44', '2021-12-05 15:39:44'),
(315, 'content/upload/post_image/hp-guru-ghimire-nepali-congress-z4v45nqx5ljpeg5e1xkhg7e.webp', NULL, NULL, '2021-12-05 18:32:20', '2021-12-05 18:32:20'),
(316, 'content/upload/post_image/ad-ezgifcom-gif-makermp4bjabinuuqmp4', NULL, NULL, '2021-12-05 19:14:30', '2021-12-05 19:14:30'),
(317, 'content/upload/post_image/ad-sequence-01142gifmni7bdhcqgif', NULL, NULL, '2021-12-05 19:15:29', '2021-12-05 19:15:29'),
(318, 'content/upload/post_image/ad-congress-updatemp448ahm65htmp4', NULL, NULL, '2021-12-05 19:16:31', '2021-12-05 19:16:31'),
(319, 'content/upload/post_image/ad-congress-updatemp46dvvgmvotmp4', NULL, NULL, '2021-12-05 19:18:20', '2021-12-05 19:18:20'),
(320, 'content/upload/post_image/ad-ezgifcom-gif-makergiffidkvtvkzgif', NULL, NULL, '2021-12-05 19:18:29', '2021-12-05 19:18:29'),
(321, 'content/upload/post_image/hp-matganana-bagmati-noig9r1nqpjpgdx1j5xahl.webp', NULL, NULL, '2021-12-05 19:21:26', '2021-12-05 19:21:26'),
(322, 'content/upload/post_image/hp-thapajpgnggf049xb.webp', NULL, NULL, '2021-12-06 06:34:47', '2021-12-06 06:34:47'),
(323, 'content/upload/post_image/hp-deuba-3jpgfefnql58v.webp', NULL, NULL, '2021-12-06 13:35:41', '2021-12-06 13:35:41'),
(324, 'content/upload/post_image/hp-healthjpgvwgqc4tkm.webp', NULL, NULL, '2021-12-06 13:48:10', '2021-12-06 13:48:10'),
(325, 'content/upload/post_image/hp-congress-pradesh2jpgsdkc8jfoz.webp', NULL, NULL, '2021-12-06 14:30:52', '2021-12-06 14:30:52'),
(326, 'content/upload/post_image/hp-corona-image-768x497jpghyn9go4mt.webp', NULL, NULL, '2021-12-06 16:31:19', '2021-12-06 16:31:19'),
(327, 'content/upload/post_image/hp-hanan-godar-israil-1536x736jpg2omgvzkzf.webp', NULL, NULL, '2021-12-06 16:36:40', '2021-12-06 16:36:40'),
(328, 'content/upload/post_image/hp-health-30-sec-768x409jpgmqq9x7gk6.webp', NULL, NULL, '2021-12-06 16:50:04', '2021-12-06 16:50:04'),
(329, 'content/upload/post_image/hp-shekhar-koiralajpgh3eoswd1y.webp', NULL, NULL, '2021-12-06 17:26:58', '2021-12-06 17:26:58'),
(330, 'content/upload/post_image/hp-chandeshwor-1jpgowgdihecj.webp', NULL, NULL, '2021-12-07 14:53:48', '2021-12-07 14:53:48'),
(331, 'content/upload/post_image/hp-oli-balkotjpgbbx3w0dfq.webp', NULL, NULL, '2021-12-07 16:08:48', '2021-12-07 16:08:48'),
(332, 'content/upload/post_image/hp-samanya-manttalaya-e1611404038301jpg8or1zjfcl.webp', NULL, NULL, '2021-12-07 16:34:24', '2021-12-07 16:34:24'),
(333, 'content/upload/post_image/hp-bidhyadevi-bhandari-2jpgloqzhl6um.webp', NULL, NULL, '2021-12-08 14:51:23', '2021-12-08 14:51:23'),
(334, 'content/upload/post_image/hp-bidai-6bvzfplen9jpgg161nxnk7.webp', NULL, NULL, '2021-12-08 19:36:47', '2021-12-08 19:36:47'),
(335, 'content/upload/post_image/hp-congress-karyalayajpgas4na6q8j.webp', NULL, NULL, '2021-12-09 14:36:27', '2021-12-09 14:36:27'),
(336, 'content/upload/post_image/hp-corona-image-768x497-1jpgjchff21di.webp', NULL, NULL, '2021-12-09 16:28:50', '2021-12-09 16:28:50'),
(337, 'content/upload/post_image/hp-minbahadurjfifdyl2hmflh.webp', NULL, NULL, '2021-12-12 12:08:00', '2021-12-12 12:08:00'),
(338, 'content/upload/post_image/hp-umedwari-firtajpghwv9nfnis.webp', NULL, NULL, '2021-12-12 12:08:12', '2021-12-12 12:08:12'),
(339, 'content/upload/post_image/hp-ncp-maoist-centerjpggbowkwb7c.webp', NULL, NULL, '2021-12-12 12:17:45', '2021-12-12 12:17:45'),
(340, 'content/upload/post_image/hp-imagesjfifsstjp3jys.webp', NULL, NULL, '2021-12-12 12:25:39', '2021-12-12 12:25:39'),
(341, 'content/upload/post_image/hp-download-2jfiffye0jydva.webp', NULL, NULL, '2021-12-12 12:33:13', '2021-12-12 12:33:13'),
(342, 'content/upload/post_image/hp-honour-naravane-inspecting-staff-general-manoj-mukund-061b3ff0-2d9f-11ea-96cb-8d9426408fe0webpncmiqgixu.webp', NULL, NULL, '2021-12-12 12:41:07', '2021-12-12 12:41:07'),
(343, 'content/upload/post_image/hp-images-1jfifncnok2svl.webp', NULL, NULL, '2021-12-12 12:50:00', '2021-12-12 12:50:00'),
(344, 'content/upload/post_image/hp-nepali-congress-2jpgmmpsnr5xc.webp', NULL, NULL, '2021-12-12 15:07:25', '2021-12-12 15:07:25'),
(345, 'content/upload/post_image/hp-corona-virusjpgitut6lzni.webp', NULL, NULL, '2021-12-12 15:42:43', '2021-12-12 15:42:43'),
(346, 'content/upload/post_image/hp-deuba-shekhar-prakashpngd9pkbzlbe.webp', NULL, NULL, '2021-12-13 14:35:30', '2021-12-13 14:35:30'),
(347, 'content/upload/post_image/hp-nepali-congress-flag-1jpggadj9g98m.webp', NULL, NULL, '2021-12-13 14:42:43', '2021-12-13 14:42:43'),
(348, 'content/upload/post_image/ad-raynews-daily-com-gifgifxczj7dv37gif', NULL, NULL, '2021-12-19 12:23:22', '2021-12-19 12:23:22'),
(349, 'content/upload/post_image/hp-bhandari-deubajpgd1sscnge1.webp', NULL, NULL, '2021-12-27 17:06:16', '2021-12-27 17:06:16'),
(350, 'content/upload/post_image/hp-corjpgcjdqsircf.webp', NULL, NULL, '2022-01-06 15:35:32', '2022-01-06 15:35:32'),
(351, 'content/upload/post_image/hp-corjpgxguvimdzo.webp', NULL, NULL, '2022-01-06 15:35:35', '2022-01-06 15:35:35'),
(352, 'content/upload/post_image/hp-prithivi-narayan-shahjpgn1nfdltmf.webp', NULL, NULL, '2022-01-11 12:47:27', '2022-01-11 12:47:27'),
(353, 'content/upload/post_image/hp-buddha-1024x600-1jpg3uxizxd5v.webp', NULL, NULL, '2022-01-11 12:59:47', '2022-01-11 12:59:47'),
(354, 'content/upload/post_image/hp-schooljpgbuafpp04a.webp', NULL, NULL, '2022-01-13 14:34:41', '2022-01-13 14:34:41'),
(355, 'content/upload/post_image/hp-jayram-shrestha-champion-1-90x50jpgxlvnykeev.webp', NULL, NULL, '2022-01-22 13:40:04', '2022-01-22 13:40:04'),
(356, 'content/upload/post_image/hp-gyanendra-bahadur-karki-1jpgvyufps50b.webp', NULL, NULL, '2022-01-22 13:43:48', '2022-01-22 13:43:48'),
(357, 'content/upload/post_image/hp-doctorjpgcfgphuzvp.webp', NULL, NULL, '2022-01-22 13:48:01', '2022-01-22 13:48:01'),
(358, 'content/upload/post_image/hp-doctorjpg7hpi1vxh0.webp', NULL, NULL, '2022-01-22 13:48:02', '2022-01-22 13:48:02'),
(359, 'content/upload/post_image/hp-doctorjpg829hsxbmy.webp', NULL, NULL, '2022-01-22 13:48:02', '2022-01-22 13:48:02'),
(360, 'content/upload/post_image/hp-doctorjpgqs1abz7eq.webp', NULL, NULL, '2022-01-22 13:48:03', '2022-01-22 13:48:03'),
(361, 'content/upload/post_image/hp-doctorjpg4rgtjierz.webp', NULL, NULL, '2022-01-22 13:48:03', '2022-01-22 13:48:03'),
(362, 'content/upload/post_image/hp-doctorjpgkik8cfd7t.webp', NULL, NULL, '2022-01-22 13:48:03', '2022-01-22 13:48:03'),
(363, 'content/upload/post_image/hp-doctorjpg6xqmgqrno.webp', NULL, NULL, '2022-01-22 13:48:04', '2022-01-22 13:48:04'),
(364, 'content/upload/post_image/hp-doctorjpgrqaq96q2y.webp', NULL, NULL, '2022-01-22 13:48:04', '2022-01-22 13:48:04'),
(365, 'content/upload/post_image/hp-doctorjpgibnhzkaty.webp', NULL, NULL, '2022-01-22 13:48:04', '2022-01-22 13:48:04'),
(366, 'content/upload/post_image/hp-61b0645d2f1f5-khelkudagifrgfsaw4bu.webp', NULL, NULL, '2022-01-22 13:53:28', '2022-01-22 13:53:28'),
(367, 'content/upload/post_image/hp-sher-bahadur-deubajpg9fjfs8ioj.webp', NULL, NULL, '2022-01-22 14:00:18', '2022-01-22 14:00:18'),
(368, 'content/upload/post_image/hp-bp-koirala-covid-hospital-dharanjpg3p6l7ef70.webp', NULL, NULL, '2022-01-22 14:14:19', '2022-01-22 14:14:19'),
(369, 'content/upload/post_image/ad-1605338232gifnjhwfepxogif', NULL, NULL, '2022-01-23 09:54:24', '2022-01-23 09:54:24'),
(370, 'content/upload/post_image/ad-1605338414gif2ymu6mqoigif', NULL, NULL, '2022-01-23 09:54:52', '2022-01-23 09:54:52'),
(371, 'content/upload/post_image/ad-flashnews-1pngcpa68jcdopng', NULL, NULL, '2022-01-28 09:14:26', '2022-01-28 09:14:26'),
(372, 'content/upload/post_image/ad-ad-grihasewa-long-adsgiflkwctlw1ugifgifuldnzzu4tgif', NULL, NULL, '2022-01-30 11:37:40', '2022-01-30 11:37:40'),
(373, 'content/upload/post_image/ad', NULL, NULL, '2022-05-29 17:12:35', '2022-05-29 17:12:35'),
(374, 'content/upload/post_image/hp-locationpnglw1gl38lp.png', NULL, NULL, '2022-06-01 04:02:33', '2022-06-01 04:02:33'),
(375, 'content/upload/post_image/hp-locationpnggwwf2srax.png', NULL, NULL, '2022-06-01 04:02:34', '2022-06-01 04:02:34'),
(376, 'content/upload/post_image/ad-onk-1230x100-1gifuye4n8gsxgif', NULL, NULL, '2022-06-01 04:05:03', '2022-06-01 04:05:03'),
(377, 'content/upload/post_image/ad-onk-1230x100-1gifepydujiuogif', NULL, NULL, '2022-06-01 04:07:23', '2022-06-01 04:07:23'),
(378, 'content/upload/post_image/hp-141080166umedwari-1jpegfdg3wmwnujpegyipjxclp1.jpeg', NULL, NULL, '2022-06-01 04:22:06', '2022-06-01 04:22:06'),
(379, 'content/upload/post_image/hp-5f3498a495e44-pulljpgbgq0cgcc5jpgvkm9tnns7.jpg', NULL, NULL, '2022-06-01 04:22:58', '2022-06-01 04:22:58'),
(380, 'content/upload/post_image/hp-7sf7a9do-kp-sharma-oli-650-625x300-29-january-21jpgnf3xscunxjpg2g3trxyiz.jpg', NULL, NULL, '2022-06-01 04:23:30', '2022-06-01 04:23:30'),
(381, 'content/upload/post_image/hp-91d17d24-2623-4b3d-ad03-5525dbbfa74awebpq9xtjwociwebpbsiqjcjni.webp', NULL, NULL, '2022-06-01 04:24:18', '2022-06-01 04:24:18'),
(382, 'content/upload/post_image/hp-6933jpgzyj8k31c2jpg1ajumryqf.jpg', NULL, NULL, '2022-06-01 04:24:53', '2022-06-01 04:24:53'),
(383, 'content/upload/post_image/hp-20220423-215122jpgqgxyk7d6jjpgmsdrgthfm.jpg', NULL, NULL, '2022-06-01 04:25:22', '2022-06-01 04:25:22'),
(384, 'content/upload/post_image/hp-20220423-215122jpgqgxyk7d6jjpgl21c0wujp.jpg', NULL, NULL, '2022-06-01 04:25:25', '2022-06-01 04:25:25'),
(385, 'content/upload/post_image/hp-280375604-746476489858041-983032088692068596-njpggmrkaj3fhjpgnxtdhmkzc.jpg', NULL, NULL, '2022-06-01 04:26:08', '2022-06-01 04:26:08'),
(386, 'content/upload/post_image/hp-280375604-746476489858041-983032088692068596-njpggmrkaj3fhjpgsyfswpf7b.jpg', NULL, NULL, '2022-06-01 04:26:11', '2022-06-01 04:26:11'),
(387, 'content/upload/post_image/hp-270013998-449568406533561-962686722073049111-njpgfid9pyl3hjpghilhctx3b.jpg', NULL, NULL, '2022-06-01 05:14:41', '2022-06-01 05:14:41'),
(388, 'content/upload/post_image/hp-1650796359-balenjpgesbm2oq9tjpglwmddd2fa.jpg', NULL, NULL, '2022-06-01 05:16:07', '2022-06-01 05:16:07'),
(389, 'content/upload/post_image/hp-1646993551jpgdixnlo84hjpgah0gw0swv.jpg', NULL, NULL, '2022-06-01 05:16:26', '2022-06-01 05:16:26'),
(390, 'content/upload/post_image/hp-hp-pal-saha-1-mediumjpegz8affnahejpeg1vy8lfy9b.jpeg', NULL, NULL, '2022-06-01 05:17:16', '2022-06-01 05:17:16'),
(391, 'content/upload/post_image/ad-1-onlinekhabar-300x200-1jpgoytx8tgaejpg', NULL, NULL, '2022-06-01 05:31:10', '2022-06-01 05:31:10'),
(392, 'content/upload/post_image/ad-ezgifcom-gif-maker4-1gifsp9vxsruxgif', NULL, NULL, '2022-06-01 05:31:35', '2022-06-01 05:31:35'),
(393, 'content/upload/post_image/ad-vatikareal-pet300x200px-okgifa3xqrax84gif', NULL, NULL, '2022-06-01 05:31:59', '2022-06-01 05:31:59'),
(394, 'content/upload/post_image/ad-mitsubishi-1230x100-f02gif0gqnfumc5gif', NULL, NULL, '2022-06-01 05:34:09', '2022-06-01 05:34:09'),
(395, 'content/upload/post_image/ad-1230x1006gifpmg98yzkggif', NULL, NULL, '2022-06-01 05:34:37', '2022-06-01 05:34:37');
INSERT INTO `post_images` (`id`, `title`, `alt_text`, `caption_text`, `created_at`, `updated_at`) VALUES
(396, 'content/upload/post_image/ad-xavier-a-level-advt-strip-desktopgifrwoqkehnagif', NULL, NULL, '2022-06-01 05:35:03', '2022-06-01 05:35:03'),
(397, 'content/upload/post_image/ad-1230-x-100-2gifnsggd8fvigif', NULL, NULL, '2022-06-01 05:35:32', '2022-06-01 05:35:32'),
(398, 'content/upload/post_image/ad-ezgifcom-gif-maker3gifzuont8owrgif', NULL, NULL, '2022-06-01 05:36:56', '2022-06-01 05:36:56'),
(399, 'content/upload/post_image/ad-1230-x-100-px1gifoesc1bgblgif', NULL, NULL, '2022-06-01 05:37:16', '2022-06-01 05:37:16'),
(400, 'content/upload/post_image/ad-onk-1230x100-1gifgpmycs2bogif', NULL, NULL, '2022-06-01 05:38:23', '2022-06-01 05:38:23'),
(401, 'content/upload/post_image/ad-facebook-boostingpngyf3cbdvylpng', NULL, NULL, '2022-06-09 09:54:23', '2022-06-09 09:54:23');

-- --------------------------------------------------------

--
-- Table structure for table `privacypolicies`
--

CREATE TABLE `privacypolicies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `privacypolicy` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `privacypolicies`
--

INSERT INTO `privacypolicies` (`id`, `privacypolicy`, `created_at`, `updated_at`) VALUES
(1, '<p class=\"MsoNormal\">1.&nbsp;<b>Introduction</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Welcome to&nbsp;<b>Sudurpaschimsandesh Private Limited</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Sudurpaschimsandesh Private Limited</b>&nbsp;(“us”, “we”,\r\nor “our”) operates&nbsp;<b>www.sudurpaschimsandesh.com</b>&nbsp;(hereinafter\r\nreferred to as&nbsp;<b>“Service”</b>).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Privacy Policy governs your visit to&nbsp;<b>www.sudurpaschimsandesh.com</b>,\r\nand explains how we collect, safeguard and disclose information that results\r\nfrom your use of our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We use your data to provide and improve Service. By using\r\nService, you agree to the collection and use of information in accordance with\r\nthis policy. Unless otherwise defined in this Privacy Policy, the terms used in\r\nthis Privacy Policy have the same meanings as in our Terms and Conditions.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Terms and Conditions (<b>“Terms”</b>) govern all use of\r\nour Service and together with the Privacy Policy constitutes your agreement\r\nwith us (<b>“agreement”</b>).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">2.&nbsp;<b>Definitions</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>SERVICE</b>&nbsp;means the&nbsp;www.sudurpaschimsandesh.com&nbsp;website\r\noperated by&nbsp;Sudurpaschimsandesh Private Limited.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>PERSONAL DATA</b>&nbsp;means data about a living\r\nindividual who can be identified from those data (or from those and other\r\ninformation either in our possession or likely to come into our possession).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>USAGE DATA</b>&nbsp;is data collected automatically\r\neither generated by the use of Service or from Service infrastructure itself\r\n(for example, the duration of a page visit).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>COOKIES</b>&nbsp;are small files stored on your device\r\n(computer or mobile device).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>DATA CONTROLLER</b>&nbsp;means a natural or legal person\r\nwho (either alone or jointly or in common with other persons) determines the\r\npurposes for which and the manner in which any personal data are, or are to be,\r\nprocessed. For the purpose of this Privacy Policy, we are a Data Controller of\r\nyour data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>DATA PROCESSORS (OR SERVICE PROVIDERS)</b>&nbsp;means any\r\nnatural or legal person who processes the data on behalf of the Data\r\nController. We may use the services of various Service Providers in order to\r\nprocess your data more effectively.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>DATA SUBJECT</b>&nbsp;is any living individual who is the\r\nsubject of Personal Data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>THE USER</b>&nbsp;is the individual using our Service.\r\nThe User corresponds to the Data Subject, who is the subject of Personal Data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">3.&nbsp;<b>Information Collection and Use</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We collect several different types of information for\r\nvarious purposes to provide and improve our Service to you.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">4.&nbsp;<b>Types of Data Collected</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Personal Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">While using our Service, we may ask you to provide us with\r\ncertain personally identifiable information that can be used to contact or\r\nidentify you (<b>“Personal Data”</b>). Personally identifiable information may\r\ninclude, but is not limited to:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1. Email address<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2. First name and last name<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3. Phone number<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4. Address, Country, State, Province, ZIP/Postal code,\r\nCity<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.5. Cookies and Usage Data<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use your Personal Data to contact you with\r\nnewsletters, marketing or promotional materials and other information that may\r\nbe of interest to you. You may opt out of receiving any, or all, of these\r\ncommunications from us by following the unsubscribe link.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Usage Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may also collect information that your browser sends\r\nwhenever you visit our Service or when you access Service by or through any\r\ndevice (<b>“Usage Data”</b>).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">This Usage Data may include information such as your\r\ncomputer’s Internet Protocol address (e.g. IP address), browser type, browser\r\nversion, the pages of our Service that you visit, the time and date of your\r\nvisit, the time spent on those pages, unique device identifiers and other\r\ndiagnostic data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">When you access Service with a device, this Usage Data may\r\ninclude information such as the type of device you use, your device unique ID,\r\nthe IP address of your device, your device operating system, the type of\r\nInternet browser you use, unique device identifiers and other diagnostic data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Tracking Cookies Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We use cookies and similar tracking technologies to track\r\nthe activity on our Service and we hold certain information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Cookies are files with a small amount of data which may\r\ninclude an anonymous unique identifier. Cookies are sent to your browser from a\r\nwebsite and stored on your device. Other tracking technologies are also used\r\nsuch as beacons, tags and scripts to collect and track information and to\r\nimprove and analyze our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">You can instruct your browser to refuse all cookies or to\r\nindicate when a cookie is being sent. However, if you do not accept cookies,\r\nyou may not be able to use some portions of our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Examples of Cookies we use:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1.&nbsp;<b>Session Cookies:</b>&nbsp;We use Session\r\nCookies to operate our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2.&nbsp;<b>Preference Cookies:</b>&nbsp;We use Preference\r\nCookies to remember your preferences and various settings.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.&nbsp;<b>Security Cookies:</b>&nbsp;We use Security Cookies\r\nfor security purposes.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4.&nbsp;<b>Advertising Cookies:</b>&nbsp;Advertising\r\nCookies are used to serve you with advertisements that may be relevant to you\r\nand your interests.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Other Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">While using our Service, we may also collect the following\r\ninformation: sex, age, date of birth, place of birth, passport details,\r\ncitizenship, registration at place of residence and actual address, telephone\r\nnumber (work, mobile), details of documents on education, qualification,\r\nprofessional training, employment agreements,&nbsp;<a href=\"https://policymaker.io/non-disclosure-agreement/\">NDA agreements</a>,\r\ninformation on bonuses and compensation, information on marital status, family\r\nmembers, social security (or other taxpayer identification) number, office\r\nlocation and other data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">5.&nbsp;<b>Use of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Sudurpaschimsandesh Private Limited&nbsp;uses the collected\r\ndata for various purposes:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1. to provide and maintain our Service;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2. to notify you about changes to our Service;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3. to allow you to participate in interactive features of\r\nour Service when you choose to do so;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4. to provide customer support;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.5. to gather analysis or valuable information so that we\r\ncan improve our Service;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.6. to monitor the usage of our Service;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.7. to detect, prevent and address technical issues;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.8. to fulfil any other purpose for which you provide it;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.9. to carry out our obligations and enforce our rights\r\narising from any contracts entered into between you and us, including for\r\nbilling and collection;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.10. to provide you with notices about your account and/or\r\nsubscription, including expiration and renewal notices, email-instructions,\r\netc.;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.11. to provide you with news, special offers and general\r\ninformation about other goods, services and events which we offer that are\r\nsimilar to those that you have already purchased or enquired about unless you\r\nhave opted not to receive such information;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.12. in any other way we may describe when you provide the\r\ninformation;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.13. for any other purpose with your consent.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">6.&nbsp;<b>Retention of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We will retain your Personal Data only for as long as is\r\nnecessary for the purposes set out in this Privacy Policy. We will retain and\r\nuse your Personal Data to the extent necessary to comply with our legal\r\nobligations (for example, if we are required to retain your data to comply with\r\napplicable laws), resolve disputes, and enforce our legal agreements and\r\npolicies.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We will also retain Usage Data for internal analysis\r\npurposes. Usage Data is generally retained for a shorter period, except when\r\nthis data is used to strengthen the security or to improve the functionality of\r\nour Service, or we are legally obligated to retain this data for longer time\r\nperiods.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">7.&nbsp;<b>Transfer of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Your information, including Personal Data, may be\r\ntransferred to – and maintained on – computers located outside of your state,\r\nprovince, country or other governmental jurisdiction where the data protection\r\nlaws may differ from those of your jurisdiction.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you are located outside&nbsp;Germany&nbsp;and choose to\r\nprovide information to us, please note that we transfer the data, including\r\nPersonal Data, to&nbsp;Germany&nbsp;and process it there.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Your consent to this Privacy Policy followed by your\r\nsubmission of such information represents your agreement to that transfer.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Sudurpaschimsandesh Private Limited&nbsp;will take all the\r\nsteps reasonably necessary to ensure that your data is treated securely and in\r\naccordance with this Privacy Policy and no transfer of your Personal Data will\r\ntake place to an organisation or a country unless there are adequate controls\r\nin place including the security of your data and other personal information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">8.&nbsp;<b>Disclosure of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may disclose personal information that we collect, or you\r\nprovide:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1.&nbsp;<b>Disclosure for Law Enforcement.</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Under certain circumstances, we may be required to disclose\r\nyour Personal Data if required to do so by law or in response to valid requests\r\nby public authorities.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2.&nbsp;<b>Business Transaction.</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If we or our subsidiaries are involved in a merger,\r\nacquisition or asset sale, your Personal Data may be transferred.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.&nbsp;<b>Other cases. We may disclose your information\r\nalso:</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.1. to our subsidiaries and affiliates;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.2. to contractors, service providers, and other third\r\nparties we use to support our business;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.3. to fulfill the purpose for which you provide it;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.4. for the purpose of including your company’s logo on\r\nour website;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.5. for any other purpose disclosed by us when you\r\nprovide the information;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.6. with your consent in any other cases;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.7. if we believe disclosure is necessary or appropriate\r\nto protect the rights, property, or safety of the Company, our customers, or\r\nothers.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">9.&nbsp;<b>Security of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">The security of your data is important to us but remember\r\nthat no method of transmission over the Internet or method of electronic\r\nstorage is 100% secure. While we strive to use commercially acceptable means to\r\nprotect your Personal Data, we cannot guarantee its absolute security.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">10.&nbsp;<b>Your Data Protection Rights Under General Data\r\nProtection Regulation (GDPR)</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you are a resident of the European Union (EU) and\r\nEuropean Economic Area (EEA), you have certain data protection rights, covered\r\nby GDPR.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We aim to take reasonable steps to allow you to correct,\r\namend, delete, or limit the use of your Personal Data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you wish to be informed what Personal Data we hold about\r\nyou and if you want it to be removed from our systems, please email us at&nbsp;<b>info@sudurpaschimsandesh.com</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">In certain circumstances, you have the following data\r\nprotection rights:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1. the right to access, update or to delete the\r\ninformation we have on you;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2. the right of rectification. You have the right to have\r\nyour information rectified if that information is inaccurate or incomplete;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3. the right to object. You have the right to object to\r\nour processing of your Personal Data;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4. the right of restriction. You have the right to request\r\nthat we restrict the processing of your personal information;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.5. the right to data portability. You have the right to be\r\nprovided with a copy of your Personal Data in a structured, machine-readable\r\nand commonly used format;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.6. the right to withdraw consent. You also have the right\r\nto withdraw your consent at any time where we rely on your consent to process\r\nyour personal information;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Please note that we may ask you to verify your identity\r\nbefore responding to such requests. Please note, we may not able to provide\r\nService without some necessary data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">You have the right to complain to a Data Protection\r\nAuthority about our collection and use of your Personal Data. For more\r\ninformation, please contact your local data protection authority in the\r\nEuropean Economic Area (EEA).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">11.&nbsp;<b>Your Data Protection Rights under the California\r\nPrivacy Protection Act (CalOPPA)</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">CalOPPA is the first state law in the nation to require\r\ncommercial websites and online services to post a privacy policy. The law’s\r\nreach stretches well beyond California to require a person or company in the\r\nUnited States (and conceivable the world) that operates websites collecting\r\npersonally identifiable information from California consumers to post a\r\nconspicuous privacy policy on its website stating exactly the information being\r\ncollected and those individuals with whom it is being shared, and to comply\r\nwith this policy.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">According to CalOPPA we agree to the following:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1. users can visit our site anonymously;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2. our Privacy Policy link includes the word “Privacy”,\r\nand can easily be found on the home page of our website;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3. users will be notified of any privacy policy changes on\r\nour Privacy Policy Page;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4. users are able to change their personal information by\r\nemailing us at&nbsp;<b>info@sudurpaschimsandesh.com</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Policy on “Do Not Track” Signals:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We honor Do Not Track signals and do not track, plant\r\ncookies, or use advertising when a Do Not Track browser mechanism is in place.\r\nDo Not Track is a preference you can set in your web browser to inform websites\r\nthat you do not want to be tracked.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">You can enable or disable Do Not Track by visiting the\r\nPreferences or Settings page of your web browser.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">12.&nbsp;<b>Your Data Protection Rights under the California\r\nConsumer Privacy Act (CCPA)</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you are a California resident, you are entitled to learn\r\nwhat data we collect about you, ask to delete your data and not to sell (share)\r\nit. To exercise your data protection rights, you can make certain requests and\r\nask us:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>0.1. What personal information we have about you. If you\r\nmake this request, we will return to you:</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.1. The categories of personal information we have\r\ncollected about you.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.2. The categories of sources from which we collect your\r\npersonal information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.3. The business or commercial purpose for collecting or\r\nselling your personal information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.4. The categories of third parties with whom we share\r\npersonal information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.5. The specific pieces of personal information we have\r\ncollected about you.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.6. A list of categories of personal information that we\r\nhave sold, along with the category of any other company we sold it to. If we\r\nhave not sold your personal information, we will inform you of that fact.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.7. A list of categories of personal information that we\r\nhave disclosed for a business purpose, along with the category of any other\r\ncompany we shared it with.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Please note, you are entitled to ask us to provide you with\r\nthis information up to two times in a rolling twelve-month period. When you\r\nmake this request, the information provided may be limited to the personal\r\ninformation we collected about you in the previous 12 months.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>0.2. To delete your personal information. If you make\r\nthis request, we will delete the personal information we hold about you as of\r\nthe date of your request from our records and direct any service providers to\r\ndo the same. In some cases, deletion may be accomplished through\r\nde-identification of the information. If you choose to delete your personal\r\ninformation, you may not be able to use certain functions that require your\r\npersonal information to operate.</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>0.3. To stop selling your personal information. We don’t\r\nsell or rent your personal information to any third parties for any purpose. We\r\ndo not sell your personal information for monetary consideration. However,\r\nunder some circumstances, a transfer of personal information to a third party,\r\nor within our family of companies, without monetary consideration may be\r\nconsidered a “sale” under California law. You are the only owner of your\r\nPersonal Data and can request disclosure or deletion at any time.</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you submit a request to stop selling your personal\r\ninformation, we will stop making such transfers.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Please note, if you ask us to delete or stop selling your\r\ndata, it may impact your experience with us, and you may not be able to\r\nparticipate in certain programs or membership services which require the usage\r\nof your personal information to function. But in no circumstances, we will discriminate\r\nagainst you for exercising your rights.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">To exercise your California data protection rights described\r\nabove, please send your request(s) by email:&nbsp;<b>info@sudurpaschimsandesh.com</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Your data protection rights, described above, are covered by\r\nthe CCPA, short for the California Consumer Privacy Act. To find out more,\r\nvisit the official California Legislative Information website. The CCPA took\r\neffect on 01/01/2020.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">13.&nbsp;<b>Service Providers</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may employ third party companies and individuals to\r\nfacilitate our Service (<b>“Service Providers”</b>), provide Service on our\r\nbehalf, perform Service-related services or assist us in analysing how our\r\nService is used.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">These third parties have access to your Personal Data only\r\nto perform these tasks on our behalf and are obligated not to disclose or use\r\nit for any other purpose.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">14.&nbsp;<b>Analytics</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use third-party Service Providers to monitor and\r\nanalyze the use of our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">15.&nbsp;<b>CI/CD tools</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use third-party Service Providers to automate the\r\ndevelopment process of our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">16.&nbsp;<b>Advertising</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use third-party Service Providers to show\r\nadvertisements to you to help support and maintain our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">17.&nbsp;<b>Behavioral Remarketing</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use remarketing services to advertise on third party\r\nwebsites to you after you visited our Service. We and our third-party vendors\r\nuse cookies to inform, optimise and serve ads based on your past visits to our\r\nService.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">18.&nbsp;<b>Links to Other Sites</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Service may contain links to other sites that are not\r\noperated by us. If you click a third party link, you will be directed to that\r\nthird party’s site. We strongly advise you to review the Privacy Policy of\r\nevery site you visit.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We have no control over and assume no responsibility for the\r\ncontent, privacy policies or practices of any third party sites or services.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">For example, the outlined&nbsp;<a href=\"https://policymaker.io/privacy-policy/\">privacy policy</a>&nbsp;has been\r\nmade using&nbsp;<a href=\"https://policymaker.io/\">PolicyMaker.io</a>, a free\r\ntool that helps create high-quality legal documents. PolicyMaker’s&nbsp;<a href=\"https://policymaker.io/privacy-policy/\">privacy policy generator</a>&nbsp;is\r\nan easy-to-use tool for creating a&nbsp;<a href=\"https://policymaker.io/blog-privacy-policy/\">privacy policy for blog</a>,\r\nwebsite, e-commerce store or mobile app.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">19.&nbsp;<b>Children’s Privacy</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Services are not intended for use by children under the\r\nage of 18 (<b>“Child”</b>&nbsp;or&nbsp;<b>“Children”</b>).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We do not knowingly collect personally identifiable\r\ninformation from Children under 18. If you become aware that a Child has\r\nprovided us with Personal Data, please contact us. If we become aware that we\r\nhave collected Personal Data from Children without verification of parental\r\nconsent, we take steps to remove that information from our servers.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">20.&nbsp;<b>Changes to This Privacy Policy</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may update our Privacy Policy from time to time. We will\r\nnotify you of any changes by posting the new Privacy Policy on this page.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We will let you know via email and/or a prominent notice on\r\nour Service, prior to the change becoming effective and update “effective date”\r\nat the top of this Privacy Policy.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">You are advised to review this Privacy Policy periodically\r\nfor any changes. Changes to this Privacy Policy are effective when they are\r\nposted on this page.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">21.&nbsp;<b>Contact Us</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you have any questions about this Privacy Policy, please\r\ncontact us by email:&nbsp;<b>info@sudurpaschimsandesh.com</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><o:p>&nbsp;</o:p></p>\"', '2021-08-07 07:45:38', '2021-12-14 20:59:52');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `footerlogo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logotext` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descriptionfooter` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `favicon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `logo`, `footerlogo`, `logotext`, `descriptionfooter`, `address`, `contact`, `email`, `slag`, `created_at`, `updated_at`, `favicon`) VALUES
(1, 'logo/logoeabiyhbri.png', 'logo/footerlogomd9ejaua8.png', 'Asalkhabar', '<p><br></p>', 'asalkhabar', '9807731752', 'asalkhabar@gmail.com', 'asalkhabarhZGI3AAw', '2021-08-03 11:40:01', '2022-06-01 05:45:42', '');

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `name`, `slag`, `description`, `status`, `created_at`, `updated_at`) VALUES
(2, 'POLITICS', 'politics', NULL, 'active', '2021-08-03 11:44:31', '2021-08-03 11:44:31'),
(3, 'COVID', 'covid', NULL, 'active', '2021-08-03 11:45:22', '2021-08-03 11:45:22'),
(4, 'FASHION', 'fashion', NULL, 'active', '2021-08-03 11:46:07', '2021-08-03 11:46:07'),
(5, 'SPORTS', 'sports', NULL, 'active', '2021-08-03 11:46:59', '2021-08-03 11:46:59'),
(7, 'स्वास्थ', 'स्वास्थ', NULL, 'active', '2021-09-07 06:31:26', '2021-09-07 06:31:26'),
(8, 'NepaliNews', 'nepalinews', NULL, 'active', '2021-09-07 06:32:23', '2021-09-07 06:32:23'),
(9, 'Youth', 'youth', NULL, 'active', '2021-09-07 06:33:30', '2021-09-07 06:33:30');

-- --------------------------------------------------------

--
-- Table structure for table `termsandconditions`
--

CREATE TABLE `termsandconditions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `termsandconditions` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `termsandconditions`
--

INSERT INTO `termsandconditions` (`id`, `termsandconditions`, `created_at`, `updated_at`) VALUES
(1, '<p class=\"MsoNormal\">1.&nbsp;<b>Introduction</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Welcome to&nbsp;<b>Sudurpaschimsandesh Private Limited</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Sudurpaschimsandesh Private Limited</b>&nbsp;(“us”, “we”,\r\nor “our”) operates&nbsp;<b>www.sudurpaschimsandesh.com</b>&nbsp;(hereinafter\r\nreferred to as&nbsp;<b>“Service”</b>).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Privacy Policy governs your visit to&nbsp;<b>www.sudurpaschimsandesh.com</b>,\r\nand explains how we collect, safeguard and disclose information that results\r\nfrom your use of our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We use your data to provide and improve Service. By using\r\nService, you agree to the collection and use of information in accordance with\r\nthis policy. Unless otherwise defined in this Privacy Policy, the terms used in\r\nthis Privacy Policy have the same meanings as in our Terms and Conditions.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Terms and Conditions (<b>“Terms”</b>) govern all use of\r\nour Service and together with the Privacy Policy constitutes your agreement\r\nwith us (<b>“agreement”</b>).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">2.&nbsp;<b>Definitions</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>SERVICE</b>&nbsp;means the&nbsp;www.sudurpaschimsandesh.com&nbsp;website\r\noperated by&nbsp;Sudurpaschimsandesh Private Limited.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>PERSONAL DATA</b>&nbsp;means data about a living\r\nindividual who can be identified from those data (or from those and other\r\ninformation either in our possession or likely to come into our possession).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>USAGE DATA</b>&nbsp;is data collected automatically\r\neither generated by the use of Service or from Service infrastructure itself\r\n(for example, the duration of a page visit).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>COOKIES</b>&nbsp;are small files stored on your device\r\n(computer or mobile device).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>DATA CONTROLLER</b>&nbsp;means a natural or legal person\r\nwho (either alone or jointly or in common with other persons) determines the\r\npurposes for which and the manner in which any personal data are, or are to be,\r\nprocessed. For the purpose of this Privacy Policy, we are a Data Controller of\r\nyour data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>DATA PROCESSORS (OR SERVICE PROVIDERS)</b>&nbsp;means any\r\nnatural or legal person who processes the data on behalf of the Data\r\nController. We may use the services of various Service Providers in order to\r\nprocess your data more effectively.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>DATA SUBJECT</b>&nbsp;is any living individual who is the\r\nsubject of Personal Data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>THE USER</b>&nbsp;is the individual using our Service.\r\nThe User corresponds to the Data Subject, who is the subject of Personal Data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">3.&nbsp;<b>Information Collection and Use</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We collect several different types of information for\r\nvarious purposes to provide and improve our Service to you.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">4.&nbsp;<b>Types of Data Collected</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Personal Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">While using our Service, we may ask you to provide us with\r\ncertain personally identifiable information that can be used to contact or\r\nidentify you (<b>“Personal Data”</b>). Personally identifiable information may\r\ninclude, but is not limited to:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1. Email address<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2. First name and last name<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3. Phone number<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4. Address, Country, State, Province, ZIP/Postal code,\r\nCity<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.5. Cookies and Usage Data<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use your Personal Data to contact you with\r\nnewsletters, marketing or promotional materials and other information that may\r\nbe of interest to you. You may opt out of receiving any, or all, of these\r\ncommunications from us by following the unsubscribe link.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Usage Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may also collect information that your browser sends\r\nwhenever you visit our Service or when you access Service by or through any\r\ndevice (<b>“Usage Data”</b>).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">This Usage Data may include information such as your\r\ncomputer’s Internet Protocol address (e.g. IP address), browser type, browser\r\nversion, the pages of our Service that you visit, the time and date of your\r\nvisit, the time spent on those pages, unique device identifiers and other\r\ndiagnostic data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">When you access Service with a device, this Usage Data may\r\ninclude information such as the type of device you use, your device unique ID,\r\nthe IP address of your device, your device operating system, the type of\r\nInternet browser you use, unique device identifiers and other diagnostic data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Tracking Cookies Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We use cookies and similar tracking technologies to track\r\nthe activity on our Service and we hold certain information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Cookies are files with a small amount of data which may\r\ninclude an anonymous unique identifier. Cookies are sent to your browser from a\r\nwebsite and stored on your device. Other tracking technologies are also used\r\nsuch as beacons, tags and scripts to collect and track information and to\r\nimprove and analyze our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">You can instruct your browser to refuse all cookies or to\r\nindicate when a cookie is being sent. However, if you do not accept cookies,\r\nyou may not be able to use some portions of our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Examples of Cookies we use:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1.&nbsp;<b>Session Cookies:</b>&nbsp;We use Session\r\nCookies to operate our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2.&nbsp;<b>Preference Cookies:</b>&nbsp;We use Preference\r\nCookies to remember your preferences and various settings.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.&nbsp;<b>Security Cookies:</b>&nbsp;We use Security Cookies\r\nfor security purposes.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4.&nbsp;<b>Advertising Cookies:</b>&nbsp;Advertising\r\nCookies are used to serve you with advertisements that may be relevant to you\r\nand your interests.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>Other Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">While using our Service, we may also collect the following\r\ninformation: sex, age, date of birth, place of birth, passport details,\r\ncitizenship, registration at place of residence and actual address, telephone\r\nnumber (work, mobile), details of documents on education, qualification,\r\nprofessional training, employment agreements,&nbsp;<a href=\"https://policymaker.io/non-disclosure-agreement/\">NDA agreements</a>,\r\ninformation on bonuses and compensation, information on marital status, family\r\nmembers, social security (or other taxpayer identification) number, office\r\nlocation and other data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">5.&nbsp;<b>Use of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Sudurpaschimsandesh Private Limited&nbsp;uses the collected\r\ndata for various purposes:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1. to provide and maintain our Service;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2. to notify you about changes to our Service;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3. to allow you to participate in interactive features of\r\nour Service when you choose to do so;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4. to provide customer support;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.5. to gather analysis or valuable information so that we\r\ncan improve our Service;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.6. to monitor the usage of our Service;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.7. to detect, prevent and address technical issues;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.8. to fulfil any other purpose for which you provide it;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.9. to carry out our obligations and enforce our rights\r\narising from any contracts entered into between you and us, including for\r\nbilling and collection;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.10. to provide you with notices about your account and/or\r\nsubscription, including expiration and renewal notices, email-instructions,\r\netc.;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.11. to provide you with news, special offers and general\r\ninformation about other goods, services and events which we offer that are\r\nsimilar to those that you have already purchased or enquired about unless you\r\nhave opted not to receive such information;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.12. in any other way we may describe when you provide the\r\ninformation;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.13. for any other purpose with your consent.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">6.&nbsp;<b>Retention of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We will retain your Personal Data only for as long as is\r\nnecessary for the purposes set out in this Privacy Policy. We will retain and\r\nuse your Personal Data to the extent necessary to comply with our legal\r\nobligations (for example, if we are required to retain your data to comply with\r\napplicable laws), resolve disputes, and enforce our legal agreements and\r\npolicies.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We will also retain Usage Data for internal analysis\r\npurposes. Usage Data is generally retained for a shorter period, except when\r\nthis data is used to strengthen the security or to improve the functionality of\r\nour Service, or we are legally obligated to retain this data for longer time\r\nperiods.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">7.&nbsp;<b>Transfer of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Your information, including Personal Data, may be\r\ntransferred to – and maintained on – computers located outside of your state,\r\nprovince, country or other governmental jurisdiction where the data protection\r\nlaws may differ from those of your jurisdiction.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you are located outside&nbsp;Germany&nbsp;and choose to\r\nprovide information to us, please note that we transfer the data, including\r\nPersonal Data, to&nbsp;Germany&nbsp;and process it there.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Your consent to this Privacy Policy followed by your\r\nsubmission of such information represents your agreement to that transfer.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Sudurpaschimsandesh Private Limited&nbsp;will take all the\r\nsteps reasonably necessary to ensure that your data is treated securely and in\r\naccordance with this Privacy Policy and no transfer of your Personal Data will\r\ntake place to an organisation or a country unless there are adequate controls\r\nin place including the security of your data and other personal information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">8.&nbsp;<b>Disclosure of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may disclose personal information that we collect, or you\r\nprovide:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1.&nbsp;<b>Disclosure for Law Enforcement.</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Under certain circumstances, we may be required to disclose\r\nyour Personal Data if required to do so by law or in response to valid requests\r\nby public authorities.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2.&nbsp;<b>Business Transaction.</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If we or our subsidiaries are involved in a merger,\r\nacquisition or asset sale, your Personal Data may be transferred.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.&nbsp;<b>Other cases. We may disclose your information\r\nalso:</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.1. to our subsidiaries and affiliates;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.2. to contractors, service providers, and other third\r\nparties we use to support our business;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.3. to fulfill the purpose for which you provide it;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.4. for the purpose of including your company’s logo on\r\nour website;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.5. for any other purpose disclosed by us when you\r\nprovide the information;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.6. with your consent in any other cases;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3.7. if we believe disclosure is necessary or appropriate\r\nto protect the rights, property, or safety of the Company, our customers, or\r\nothers.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">9.&nbsp;<b>Security of Data</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">The security of your data is important to us but remember\r\nthat no method of transmission over the Internet or method of electronic\r\nstorage is 100% secure. While we strive to use commercially acceptable means to\r\nprotect your Personal Data, we cannot guarantee its absolute security.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">10.&nbsp;<b>Your Data Protection Rights Under General Data\r\nProtection Regulation (GDPR)</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you are a resident of the European Union (EU) and\r\nEuropean Economic Area (EEA), you have certain data protection rights, covered\r\nby GDPR.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We aim to take reasonable steps to allow you to correct,\r\namend, delete, or limit the use of your Personal Data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you wish to be informed what Personal Data we hold about\r\nyou and if you want it to be removed from our systems, please email us at&nbsp;<b>info@sudurpaschimsandesh.com</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">In certain circumstances, you have the following data\r\nprotection rights:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1. the right to access, update or to delete the\r\ninformation we have on you;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2. the right of rectification. You have the right to have\r\nyour information rectified if that information is inaccurate or incomplete;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3. the right to object. You have the right to object to\r\nour processing of your Personal Data;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4. the right of restriction. You have the right to request\r\nthat we restrict the processing of your personal information;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.5. the right to data portability. You have the right to be\r\nprovided with a copy of your Personal Data in a structured, machine-readable\r\nand commonly used format;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.6. the right to withdraw consent. You also have the right\r\nto withdraw your consent at any time where we rely on your consent to process\r\nyour personal information;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Please note that we may ask you to verify your identity\r\nbefore responding to such requests. Please note, we may not able to provide\r\nService without some necessary data.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">You have the right to complain to a Data Protection\r\nAuthority about our collection and use of your Personal Data. For more\r\ninformation, please contact your local data protection authority in the\r\nEuropean Economic Area (EEA).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">11.&nbsp;<b>Your Data Protection Rights under the California\r\nPrivacy Protection Act (CalOPPA)</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">CalOPPA is the first state law in the nation to require\r\ncommercial websites and online services to post a privacy policy. The law’s\r\nreach stretches well beyond California to require a person or company in the\r\nUnited States (and conceivable the world) that operates websites collecting\r\npersonally identifiable information from California consumers to post a\r\nconspicuous privacy policy on its website stating exactly the information being\r\ncollected and those individuals with whom it is being shared, and to comply\r\nwith this policy.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">According to CalOPPA we agree to the following:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.1. users can visit our site anonymously;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.2. our Privacy Policy link includes the word “Privacy”,\r\nand can easily be found on the home page of our website;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.3. users will be notified of any privacy policy changes on\r\nour Privacy Policy Page;<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.4. users are able to change their personal information by\r\nemailing us at&nbsp;<b>info@sudurpaschimsandesh.com</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Policy on “Do Not Track” Signals:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We honor Do Not Track signals and do not track, plant\r\ncookies, or use advertising when a Do Not Track browser mechanism is in place.\r\nDo Not Track is a preference you can set in your web browser to inform websites\r\nthat you do not want to be tracked.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">You can enable or disable Do Not Track by visiting the\r\nPreferences or Settings page of your web browser.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">12.&nbsp;<b>Your Data Protection Rights under the California\r\nConsumer Privacy Act (CCPA)</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you are a California resident, you are entitled to learn\r\nwhat data we collect about you, ask to delete your data and not to sell (share)\r\nit. To exercise your data protection rights, you can make certain requests and\r\nask us:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>0.1. What personal information we have about you. If you\r\nmake this request, we will return to you:</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.1. The categories of personal information we have\r\ncollected about you.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.2. The categories of sources from which we collect your\r\npersonal information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.3. The business or commercial purpose for collecting or\r\nselling your personal information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.4. The categories of third parties with whom we share\r\npersonal information.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.5. The specific pieces of personal information we have\r\ncollected about you.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.6. A list of categories of personal information that we\r\nhave sold, along with the category of any other company we sold it to. If we\r\nhave not sold your personal information, we will inform you of that fact.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">0.0.7. A list of categories of personal information that we\r\nhave disclosed for a business purpose, along with the category of any other\r\ncompany we shared it with.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Please note, you are entitled to ask us to provide you with\r\nthis information up to two times in a rolling twelve-month period. When you\r\nmake this request, the information provided may be limited to the personal\r\ninformation we collected about you in the previous 12 months.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>0.2. To delete your personal information. If you make\r\nthis request, we will delete the personal information we hold about you as of\r\nthe date of your request from our records and direct any service providers to\r\ndo the same. In some cases, deletion may be accomplished through\r\nde-identification of the information. If you choose to delete your personal\r\ninformation, you may not be able to use certain functions that require your\r\npersonal information to operate.</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><b>0.3. To stop selling your personal information. We don’t\r\nsell or rent your personal information to any third parties for any purpose. We\r\ndo not sell your personal information for monetary consideration. However,\r\nunder some circumstances, a transfer of personal information to a third party,\r\nor within our family of companies, without monetary consideration may be\r\nconsidered a “sale” under California law. You are the only owner of your\r\nPersonal Data and can request disclosure or deletion at any time.</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you submit a request to stop selling your personal\r\ninformation, we will stop making such transfers.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Please note, if you ask us to delete or stop selling your\r\ndata, it may impact your experience with us, and you may not be able to\r\nparticipate in certain programs or membership services which require the usage\r\nof your personal information to function. But in no circumstances, we will discriminate\r\nagainst you for exercising your rights.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">To exercise your California data protection rights described\r\nabove, please send your request(s) by email:&nbsp;<b>info@sudurpaschimsandesh.com</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Your data protection rights, described above, are covered by\r\nthe CCPA, short for the California Consumer Privacy Act. To find out more,\r\nvisit the official California Legislative Information website. The CCPA took\r\neffect on 01/01/2020.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">13.&nbsp;<b>Service Providers</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may employ third party companies and individuals to\r\nfacilitate our Service (<b>“Service Providers”</b>), provide Service on our\r\nbehalf, perform Service-related services or assist us in analysing how our\r\nService is used.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">These third parties have access to your Personal Data only\r\nto perform these tasks on our behalf and are obligated not to disclose or use\r\nit for any other purpose.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">14.&nbsp;<b>Analytics</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use third-party Service Providers to monitor and\r\nanalyze the use of our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">15.&nbsp;<b>CI/CD tools</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use third-party Service Providers to automate the\r\ndevelopment process of our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">16.&nbsp;<b>Advertising</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use third-party Service Providers to show\r\nadvertisements to you to help support and maintain our Service.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">17.&nbsp;<b>Behavioral Remarketing</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may use remarketing services to advertise on third party\r\nwebsites to you after you visited our Service. We and our third-party vendors\r\nuse cookies to inform, optimise and serve ads based on your past visits to our\r\nService.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">18.&nbsp;<b>Links to Other Sites</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Service may contain links to other sites that are not\r\noperated by us. If you click a third party link, you will be directed to that\r\nthird party’s site. We strongly advise you to review the Privacy Policy of\r\nevery site you visit.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We have no control over and assume no responsibility for the\r\ncontent, privacy policies or practices of any third party sites or services.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">For example, the outlined&nbsp;<a href=\"https://policymaker.io/privacy-policy/\">privacy policy</a>&nbsp;has been\r\nmade using&nbsp;<a href=\"https://policymaker.io/\">PolicyMaker.io</a>, a free\r\ntool that helps create high-quality legal documents. PolicyMaker’s&nbsp;<a href=\"https://policymaker.io/privacy-policy/\">privacy policy generator</a>&nbsp;is\r\nan easy-to-use tool for creating a&nbsp;<a href=\"https://policymaker.io/blog-privacy-policy/\">privacy policy for blog</a>,\r\nwebsite, e-commerce store or mobile app.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">19.&nbsp;<b>Children’s Privacy</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Our Services are not intended for use by children under the\r\nage of 18 (<b>“Child”</b>&nbsp;or&nbsp;<b>“Children”</b>).<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We do not knowingly collect personally identifiable\r\ninformation from Children under 18. If you become aware that a Child has\r\nprovided us with Personal Data, please contact us. If we become aware that we\r\nhave collected Personal Data from Children without verification of parental\r\nconsent, we take steps to remove that information from our servers.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">20.&nbsp;<b>Changes to This Privacy Policy</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We may update our Privacy Policy from time to time. We will\r\nnotify you of any changes by posting the new Privacy Policy on this page.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">We will let you know via email and/or a prominent notice on\r\nour Service, prior to the change becoming effective and update “effective date”\r\nat the top of this Privacy Policy.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">You are advised to review this Privacy Policy periodically\r\nfor any changes. Changes to this Privacy Policy are effective when they are\r\nposted on this page.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">21.&nbsp;<b>Contact Us</b><o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">If you have any questions about this Privacy Policy, please\r\ncontact us by email:&nbsp;<b>info@sudurpaschimsandesh.com</b>.<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\"><o:p>&nbsp;</o:p></p>', '2021-08-07 07:45:51', '2021-10-26 12:14:18');

-- --------------------------------------------------------

--
-- Table structure for table `tiktoks`
--

CREATE TABLE `tiktoks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tiktok` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('user','Superadmin','Admin','Author','Editor') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `phone`, `password`, `image`, `role`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES
(10, 'Pradip Kumar Sah', 'pradipks2020@gmail.com', NULL, NULL, '$2y$10$4thSc/TQzFQR9FURmm6TsOe8wkqZCobpG.IDR.3/a192LuXB5z/0.', 'content/users/imagerjp1bl7qo.jfif', 'Superadmin', 'active', 'ZBihZnx70Zhq4p6AvdkJtbo8FPdYHpMs2qpQMfewekPV4vqN6sDDLmxsXHlx', '2021-10-17 03:10:39', '2021-10-27 13:42:12'),
(13, 'Njn Khanal', 'developernjn@gmail.com', NULL, NULL, '$2y$10$KQlba52BCt8VqJ5MNIKtU.Qg0BjeSiVJljp.3gx4uGJ0GwDxblzpS', NULL, 'Superadmin', 'active', NULL, '2021-11-08 11:47:25', '2021-11-08 11:47:25'),
(19, 'admin', 'admin@gmail.com', NULL, NULL, '$2y$10$5qeq9G4TL.XikKDVsPS5g.hpsTIK9.Dw8vaUlPkJKtpQXcqiN9nu2', 'content/upload/probonolawyers/imagejdhh58sp1.png', 'Admin', 'active', NULL, '2022-02-02 06:53:56', '2022-06-01 05:54:03');

-- --------------------------------------------------------

--
-- Table structure for table `videos`
--

CREATE TABLE `videos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `video` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `slag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `videos`
--

INSERT INTO `videos` (`id`, `name`, `video`, `status`, `slag`, `created_at`, `updated_at`) VALUES
(4, 'कोरोनाको नयाँ प्रकार पत्ता लगाउन जिन सिक्वेन्सिङ परीक्षण नेपालमै सुरु', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube-nocookie.com/embed/sCYkeo466Qs\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'inactive', 'what-is-osi-model-in-networking1UtgiB8e', '2021-08-08 08:53:32', '2021-12-26 17:12:36'),
(5, 'जाने होइनत नयाँ बर्ष मनाउन रमणीय इन्द्रसरोवर ताल || MAARKHU || REPORT || RAY TV ||', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/aeUUZrdM_KU\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', 'networking-basics-2020-what-is-a-switch-router-gateway-subnet-gateway-firewall-dmzNWFczTIl', '2021-08-08 08:54:25', '2021-12-26 17:12:15'),
(6, 'कोरोनाको नयाँ प्रकार पत्ता लगाउन जिन सिक्वेन्सिङ परीक्षण नेपालमै सुरु', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/A7xzQYhPUMk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'inactive', 'songrzm3mjK5', '2021-09-22 11:26:01', '2021-12-26 17:12:44'),
(8, 'कोरोनाको नयाँ प्रकार पत्ता लगाउन जिन सिक्वेन्सिङ परीक्षण नेपालमै सुरु', '<iframe width=\"1280\" height=\"720\" src=\"https://www.youtube.com/embed/8_hDioPs410\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'inactive', 'va7LDFNY', '2021-10-01 06:36:45', '2021-12-26 17:12:54'),
(9, 'Tejasswi Prakash, Karan Kundrra से लेकर Shamita Shetty तक, Bigg Boss 15 में होगी इनकी एंट्री!', '<iframe width=\"982\" height=\"518\" src=\"https://www.youtube.com/embed/r8z1jzfzAg0\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'inactive', 'w6jkCNP2', '2021-10-01 06:43:27', '2021-12-26 17:11:27'),
(13, 'नेकपा प्राविधिक रुपमा फुटे पछि मात्र सरकारमा जान्छौ || अर्जुन नरसिंह केसी || Ray Sambad', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/KHvWLTyM6Ec\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', 'bbramali-olka-parashana-chharali-blyatama-kasara-padhauna-bhaKQMZTrMx', '2021-11-12 15:56:32', '2021-12-26 17:04:22'),
(14, 'LIVE: KARNALI LAW CONCLAVE 2021, BIRENDRANAGAR, SURKHET', '<iframe width=\"1268\" height=\"713\" src=\"https://www.youtube.com/embed/j8q34ZnGQD0\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', 'iframe-width424-height238-srchttpswwwyoutubecomembed-ekw9jc-thg-titleyoutube-video-player-frameborder0-allowaccelerometer-autoplay-clipboard-write-encrypted-media-gyroscope-picture-in-picture-allowfullscreeniframetPzuLZEk', '2021-11-12 15:57:58', '2021-12-26 16:55:36'),
(15, 'खुल्ला आँखाले देखेको सपना मात्र पुरा हुन्छ || Dr. Sanduk Ruit || Ep - 02| Ray Swasthya Sarokar', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/KbjTSOXoClo\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', 'oll-bhana-paracanaedal-malii-ganaetanatara-sakaunai5G7jByf', '2021-11-12 15:59:03', '2021-12-26 17:08:55'),
(16, 'प्रधानन्यायाधीशको राजीनामा मागिनु असंवैधानिक छ ,भागबण्डा खोजेको कुनै वस्तुनिष्ठ आधार छैन', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/_Lbvdibtm34\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', 'mal-kataka-chhana-ya-ta-yasa-sara-sallha-garakaecLQ9Vzv', '2021-11-12 16:00:03', '2021-12-26 17:02:03'),
(17, 'डा.भोला रिजालका संघर्ष तथा सफलताका कथा || Dr. Bhola Rijal || Ep - 01|| Ray Swasthya Sarokar', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/DAGpW795xjU\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', 'katrina-kaif-and-vikkys-wedding-date-is-almost-fixed-salman-khan-reactiongT9FlhbZ', '2021-11-12 16:01:03', '2021-12-26 17:03:35'),
(18, 'संघीयता कार्यान्वयनमा एमाले बाधक भयो, कर्मचारीतन्त्रलाई छिट्टै सुधार गर्छौ |', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/UCVbOju6yAw\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', 'jab-ramasha-kharall-rajanatabra-khalra-blNJXkQAde', '2021-11-12 17:44:14', '2021-12-26 17:00:57'),
(19, 'LIVE: KARNALI LAW CONCLAVE 2021, BIRENDRANAGAR, SURKHET', '<iframe width=\"1280\" height=\"720\" src=\"https://www.youtube.com/embed/eREVwOZ5qtA\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', 'paracanaeda-ra-ol-bcaka-caraka-caraka-bhana-tama-janataka-lga-ghataka-ha-iW6PlamnS', '2021-11-12 17:46:09', '2021-12-26 16:58:27'),
(20, NULL, '<iframe width=\"821\" height=\"433\" src=\"https://www.youtube.com/embed/WJYz8aFrPNA\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'active', '2hfulQ73', '2022-01-31 22:57:08', '2022-01-31 22:57:08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aboutuses`
--
ALTER TABLE `aboutuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ads`
--
ALTER TABLE `ads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ads_image_id_foreign` (`image_id`),
  ADD KEY `ads_adsposition_id_foreign` (`adsposition_id`);

--
-- Indexes for table `adspositions`
--
ALTER TABLE `adspositions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slag_unique` (`slag`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `contactuses`
--
ALTER TABLE `contactuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `epapers`
--
ALTER TABLE `epapers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `epapers_slag_unique` (`slag`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `feedback_slag_unique` (`slag`),
  ADD KEY `feedback_post_id_foreign` (`post_id`);

--
-- Indexes for table `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `galleries_slag_unique` (`slag`),
  ADD KEY `galleries_image_id_foreign` (`image_id`);

--
-- Indexes for table `links`
--
ALTER TABLE `links`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `links_slug_unique` (`slug`);

--
-- Indexes for table `lives`
--
ALTER TABLE `lives`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `lives_slag_unique` (`slag`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nepaliprices`
--
ALTER TABLE `nepaliprices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `post_categories`
--
ALTER TABLE `post_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_categories_category_id_foreign` (`category_id`),
  ADD KEY `post_categories_post_id_foreign` (`post_id`);

--
-- Indexes for table `post_images`
--
ALTER TABLE `post_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `privacypolicies`
--
ALTER TABLE `privacypolicies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_slag_unique` (`slag`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `termsandconditions`
--
ALTER TABLE `termsandconditions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tiktoks`
--
ALTER TABLE `tiktoks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tiktoks_slag_unique` (`slag`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `videos`
--
ALTER TABLE `videos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `videos_slag_unique` (`slag`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aboutuses`
--
ALTER TABLE `aboutuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ads`
--
ALTER TABLE `ads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT for table `adspositions`
--
ALTER TABLE `adspositions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `contactuses`
--
ALTER TABLE `contactuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `epapers`
--
ALTER TABLE `epapers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `links`
--
ALTER TABLE `links`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `lives`
--
ALTER TABLE `lives`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `nepaliprices`
--
ALTER TABLE `nepaliprices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `post_categories`
--
ALTER TABLE `post_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1494;

--
-- AUTO_INCREMENT for table `post_images`
--
ALTER TABLE `post_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=402;

--
-- AUTO_INCREMENT for table `privacypolicies`
--
ALTER TABLE `privacypolicies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `termsandconditions`
--
ALTER TABLE `termsandconditions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tiktoks`
--
ALTER TABLE `tiktoks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `videos`
--
ALTER TABLE `videos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ads`
--
ALTER TABLE `ads`
  ADD CONSTRAINT `ads_adsposition_id_foreign` FOREIGN KEY (`adsposition_id`) REFERENCES `adspositions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ads_image_id_foreign` FOREIGN KEY (`image_id`) REFERENCES `post_images` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `galleries`
--
ALTER TABLE `galleries`
  ADD CONSTRAINT `galleries_image_id_foreign` FOREIGN KEY (`image_id`) REFERENCES `post_images` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
