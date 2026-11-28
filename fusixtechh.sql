-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2026 at 03:20 PM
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
-- Database: `fusixtechh`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_2`
--

CREATE TABLE `about_2` (
  `id` int(11) NOT NULL,
  `stat_number` varchar(50) NOT NULL,
  `stat_label` varchar(255) NOT NULL,
  `display_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_2`
--

INSERT INTO `about_2` (`id`, `stat_number`, `stat_label`, `display_order`, `created_at`) VALUES
(1, '10+', 'YEARS EXPERIENCE', 1, '2026-10-04 22:08:58'),
(2, '200+', 'HAPPY CLIENTS', 2, '2026-10-04 22:08:58'),
(3, '500+', 'PROJECTS DONE', 3, '2026-10-04 22:08:58'),
(4, '98%', 'CLIENT SATISFACTION', 4, '2026-10-04 22:08:58');

-- --------------------------------------------------------

--
-- Table structure for table `about_3_main`
--

CREATE TABLE `about_3_main` (
  `id` int(11) NOT NULL,
  `section_tag` varchar(100) NOT NULL,
  `heading_white` varchar(255) NOT NULL,
  `heading_yellow` varchar(255) NOT NULL,
  `paragraph_1` text NOT NULL,
  `paragraph_2` text NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `feature_1` varchar(255) NOT NULL,
  `feature_2` varchar(255) NOT NULL,
  `feature_3` varchar(255) NOT NULL,
  `feature_4` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_3_main`
--

INSERT INTO `about_3_main` (`id`, `section_tag`, `heading_white`, `heading_yellow`, `paragraph_1`, `paragraph_2`, `image_path`, `feature_1`, `feature_2`, `feature_3`, `feature_4`) VALUES
(1, 'OUR STORY', 'From A', 'Dream To Reality', 'Fusix Tech started in 2014 with a simple idea: to make enterprise-grade technology accessible to businesses of all sizes. What began as a two-person operation in a small garage has now grown into a global team of 50+ experts serving clients across 20+ countries.', 'Our journey has been defined by passion, innovation, and an unwavering commitment to client success. We\'ve helped startups scale, enterprises transform, and businesses of all sizes achieve their digital goals.', '/storage/uploads/img-1791207989-CQqg39CPhk.JPG', '50+ Expert Team Members', '500+ Successful Projects', '20+ Countries Served', '98% Client Retention');

-- --------------------------------------------------------

--
-- Table structure for table `about_4_principles`
--

CREATE TABLE `about_4_principles` (
  `id` int(11) NOT NULL,
  `section_tag` varchar(100) NOT NULL,
  `main_heading_white` varchar(100) NOT NULL,
  `main_heading_yellow` varchar(100) NOT NULL,
  `icon_class` varchar(100) NOT NULL,
  `card_title` varchar(100) NOT NULL,
  `card_description` text NOT NULL,
  `is_highlighted` tinyint(1) DEFAULT 0,
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_4_principles`
--

INSERT INTO `about_4_principles` (`id`, `section_tag`, `main_heading_white`, `main_heading_yellow`, `icon_class`, `card_title`, `card_description`, `is_highlighted`, `display_order`) VALUES
(1, 'WHAT DRIVES US', 'Our', 'Core Principles', 'fa-bullseye', 'Mission', 'To empower businesses with innovative technology solutions that drive growth, efficiency, and digital transformation.', 0, 1),
(2, 'WHAT DRIVES US', 'Our', 'Core Principles', 'fa-eye', 'Vision', 'To be the most trusted technology partner globally, known for excellence, innovation, and client success.', 1, 2),
(3, 'WHAT DRIVES US', 'Our', 'Core Principles', 'fa-heart', 'Core Values', 'Integrity, innovation, excellence, client-centricity, and continuous learning drive everything we do.', 0, 3);

-- --------------------------------------------------------

--
-- Table structure for table `about_header`
--

CREATE TABLE `about_header` (
  `id` int(11) NOT NULL,
  `top_tagline` varchar(255) NOT NULL,
  `main_heading_white` varchar(255) NOT NULL,
  `main_heading_yellow` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_header`
--

INSERT INTO `about_header` (`id`, `top_tagline`, `main_heading_white`, `main_heading_yellow`, `description`, `created_at`, `updated_at`) VALUES
(1, 'ABOUT FUSIX TECH', 'We\'re on a Mission to', 'Transform Businesses Through Technology', 'Founded in 2014, Fusix Tech has grown from a small team of passionate developers to a global technology partner trusted by 200+ businesses worldwide.', '2026-10-04 22:06:20', '2026-10-05 03:34:57');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT 'pending',
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `full_name`, `email`, `phone`, `appointment_date`, `appointment_time`, `message`, `created_at`, `status`, `updated_at`) VALUES
(2, 'Ahmed Baba', 'ahmedmalik30600@gmail.com', '21212121211', '2026-03-21', '12:12:00', 'asdasasd', '2026-03-20 03:21:14', 'pending', '2026-03-20 03:21:14'),
(3, 'Ahmed Baba', 'ahmedmalik30600@gmail.com', '21212121211', '2026-04-12', '00:12:00', 'sdasdasd', '2026-03-20 03:24:49', 'pending', '2026-03-20 03:24:49'),
(4, 'Ahmed Baba', 'ahmedmalik30600@gmail.com', '21212121211', '2026-04-12', '00:12:00', 'afsdafd', '2026-03-20 03:28:10', 'pending', '2026-03-20 03:28:10'),
(5, 'Ahmed Baba', 'ahmedmalik30600@gmail.com', '21212121211', '2026-04-12', '00:12:00', 'ggcvgh', '2026-03-20 03:31:55', 'pending', '2026-03-20 03:31:55'),
(6, 'Ahmed Ba', 'xahmedmalik30@gmail.com', '32321313221', '2026-04-21', '02:34:00', 'gdfsfasas', '2026-03-20 04:57:15', 'pending', '2026-03-20 04:57:15'),
(7, 'Ahmed Ba', 'xahmedmalik30@gmail.com', 'afsads', '2026-04-23', '02:34:00', 'fdsaf', '2026-03-20 05:00:29', 'pending', '2026-03-20 05:00:29'),
(8, 'Ahmed Ba', 'xahmedmalik30@gmail.com', 'afsads', '2026-04-23', '02:34:00', 'fdsaf', '2026-03-20 10:03:22', 'pending', NULL),
(11, 'asdas', 'xahmedmalik30@gmail.com', '0443323423', '2026-04-25', '11:11:00', 'dasdasdas', '2026-03-25 13:51:17', 'pending', NULL),
(12, 'asdas', 'xahmedmalik30@gmail.com', '0443323423', '2026-04-25', '11:11:00', 'dasdasdas', '2026-03-25 13:51:32', 'pending', NULL),
(13, 'Ahmed Ba', 'xahmedmalik30@gmail.com', '033221321312', '2026-04-25', '14:22:00', 'sadasd', '2026-03-25 13:52:04', 'pending', NULL),
(14, 'Ahmed Ba', 'xahmedmalik30@gmail.com', '0392389479283', '2026-04-04', '14:22:00', 'dasdas', '2026-03-25 13:56:01', 'pending', NULL),
(15, 'Ahmed', 'xahmedmalik30@gmail.com', '03322751363', '2026-04-04', '14:22:00', 'hghfd', '2026-03-25 14:53:24', 'pending', NULL),
(16, 'mujtaba', 'mujtaba@gmail.com', '09876543267', '2026-04-15', '07:23:00', 'asdasda', '2026-04-13 14:20:15', 'pending', NULL),
(17, 'hamza', 'hamza@gmail.com', '03101132039', '2026-04-14', '00:07:00', 'nfdkjfk', '2026-04-13 19:07:49', 'pending', NULL),
(18, 'mujtaba', 'mujtaba30@gmail.com', '09988776543', '2026-04-23', '12:36:00', 'sdaasda', '2026-04-13 19:33:59', 'pending', NULL),
(19, 'Habib', 'hb@gmail.com', '54433216897', '2026-04-23', '02:40:00', 'adssdas', '2026-04-14 18:40:35', 'pending', NULL),
(20, 'fake', 'ahmedmalik30600@gmail.com', '09988765432', '2026-04-15', '23:47:00', 'asdas', '2026-04-14 18:43:53', 'pending', NULL),
(21, 'yasir', 'yasir@gmail.com', '09988765432', '2026-04-24', '08:59:00', 'asdasas', '2026-04-15 15:58:02', 'pending', NULL),
(22, 'Ahmed Ba', 'xahmedmalik30asda@gmail.com', '98834859308', '2026-04-30', '06:01:00', 'zads', '2026-04-18 13:59:51', 'pending', NULL),
(23, 'fg', 'hamza@gmail.com', '03101132036', '2026-04-22', '20:50:00', 'dfdsfdsg', '2026-04-22 15:14:51', 'pending', NULL),
(24, 'abdul', 'abdul@gmail.com', 'asfbsdjbdsjbjds', '2026-04-29', '11:05:00', 'sdfdasdas', '2026-04-23 18:04:04', 'pending', NULL),
(25, 'gtrt', 'xahmedmalfdsk30@gmail.com', '09988987786', '2026-04-29', '11:17:00', 'dfssdf', '2026-04-23 18:15:36', 'pending', NULL),
(26, 'abdul', 'xahmasdasdaedmalik30@gmail.com', '09988098789', '2026-04-30', '01:21:00', 'asdasd', '2026-04-23 18:20:37', 'pending', NULL),
(27, 'Ahme', 'asdfasfassa@gmail.com', '09999090909', '2026-04-29', '11:26:00', 'fdsds', '2026-04-23 18:25:02', 'pending', NULL),
(28, 'Ahmed', 'xahmdsfsdedmalik30@gmail.com', '09999090909', '2026-05-06', '11:33:00', 'dsfdsfds', '2026-04-23 18:32:00', 'pending', NULL),
(29, 'Ahmed Ba', 'xahmedmalasdasik30@gmail.com', '+923312589789354', '2026-05-01', '01:37:00', NULL, '2026-04-23 18:33:17', 'pending', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `text` varchar(255) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `order_number` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `text`, `is_active`, `order_number`, `created_at`, `updated_at`) VALUES
(1, '✦ WORLD NO. 1 TECH SOLUTION COMPANYyy ✦', 1, 1, '2026-03-10 10:05:00', '2026-04-14 08:18:04'),
(2, '✦ 1000+ PROJECTS DELIVERED ✦', 1, 2, '2026-03-10 10:05:00', '2026-03-10 10:05:00'),
(3, '✦ 500+ HAPPY CLIENTS ✦', 1, 3, '2026-03-10 10:05:00', '2026-03-10 10:05:00'),
(4, '✦ 24/7 SUPPORT ✦', 1, 4, '2026-03-10 10:05:00', '2026-03-10 10:05:00'),
(5, '✦ AI-POWERED SOLUTIONS✦', 1, 5, '2026-03-10 10:05:00', '2026-03-10 10:05:00');

-- --------------------------------------------------------

--
-- Table structure for table `blog_features`
--

CREATE TABLE `blog_features` (
  `id` int(11) NOT NULL,
  `section_icon` varchar(50) NOT NULL,
  `heading_white` varchar(100) NOT NULL,
  `heading_yellow` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `image` varchar(255) NOT NULL,
  `post_date` varchar(100) NOT NULL,
  `read_time` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `author_name` varchar(100) NOT NULL,
  `author_role` varchar(100) NOT NULL,
  `author_initial` varchar(10) NOT NULL,
  `display_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blog_features`
--

INSERT INTO `blog_features` (`id`, `section_icon`, `heading_white`, `heading_yellow`, `category`, `image`, `post_date`, `read_time`, `title`, `description`, `author_name`, `author_role`, `author_initial`, `display_order`, `created_at`, `updated_at`) VALUES
(1, 'bookmark', 'Featured', 'Posts', 'WEB DEVELOPMENT', '/storage/uploads/img-1791211126-xdFPUCNlLE.jpg', 'Feb 10, 2024', '6 min read', 'Building Scalable APIs with Node.js', 'Learn how to design and build high-performance APIs that can handle millions of requests.', 'Michael Chen', 'Senior Developer', 'MC', 1, '2026-10-05 14:00:52', '2026-10-05 14:38:47'),
(2, 'bookmark', 'Featured', 'Posts', 'MOBILE APPS', '/storage/uploads/img-1791211133-kF8UkanCyk.jpg', 'Feb 5, 2024', '7 min read', 'The Complete Guide to Flutter Development', 'Everything you need to know about building beautiful cross-platform apps with Flutter.', 'Lisa Wang', 'Mobile Developer', 'LW', 2, '2026-10-05 14:00:52', '2026-10-05 14:38:54'),
(3, 'bookmark', 'Featured', 'Posts', 'CLOUD COMPUTING', '/storage/uploads/img-1791211146-67aQ4NlpTf.JPG', 'Jan 28, 2024', '6 min read', 'Docker and Kubernetes: A Practical Guide', 'Master containerization and orchestration with Docker and Kubernetes for modern application deployment.', 'James Wilson', 'DevOps Engineer', 'JW', 3, '2026-10-05 14:00:52', '2026-10-05 14:39:07');

-- --------------------------------------------------------

--
-- Table structure for table `blog_header`
--

CREATE TABLE `blog_header` (
  `id` int(11) NOT NULL,
  `top_tagline` varchar(150) NOT NULL,
  `main_heading_white` varchar(100) NOT NULL,
  `main_heading_yellow` varchar(100) NOT NULL,
  `sub_description` varchar(255) NOT NULL,
  `search_placeholder` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blog_header`
--

INSERT INTO `blog_header` (`id`, `top_tagline`, `main_heading_white`, `main_heading_yellow`, `sub_description`, `search_placeholder`, `created_at`, `updated_at`) VALUES
(1, 'OUR BLOG', 'Insights &', 'Innovations', 'Stay updated with the latest trends, tips, and insights from our tech experts', 'Search articles...', '2026-10-05 13:51:56', '2026-10-05 14:33:36');

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

CREATE TABLE `blog_posts` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `excerpt` text DEFAULT NULL,
  `content` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `author` varchar(100) DEFAULT NULL,
  `views` int(11) DEFAULT 0,
  `is_published` tinyint(1) DEFAULT 0,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-otp_xahmedmalik30600@gmail.com', 'i:611299;', 1776194732),
('toptech-solutions-cache-otp_xahmedmalik30600@gmail.com', 'i:232861;', 1777054105);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_info`
--

CREATE TABLE `company_info` (
  `id` int(11) NOT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `business_hours` text DEFAULT NULL,
  `map_embed_url` text DEFAULT NULL,
  `facebook_url` varchar(255) DEFAULT NULL,
  `twitter_url` varchar(255) DEFAULT NULL,
  `instagram_url` varchar(255) DEFAULT NULL,
  `linkedin_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `company_info`
--

INSERT INTO `company_info` (`id`, `address`, `phone`, `email`, `business_hours`, `map_embed_url`, `facebook_url`, `twitter_url`, `instagram_url`, `linkedin_url`, `created_at`, `updated_at`) VALUES
(1, '123 Tech Street, Silicon Valley, CA 94025', '+1 (555) 123-4567', 'info@Fusixsdatech.com', 'Monday - Friday: 9:00 AM - 6:00 PM\nSaturday: 10:00 AM - 4:00 PM\nSunday: Closed', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3168.636256472517!2d-122.088654484685!3d37.422408979825!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x808fba5b3c4c0f0d%3A0x8c3c5f5f5f5f5f5f!2sGoogleplex!5e0!3m2!1sen!2sus!4v1620000000000!5m2!1sen!2sus', '#', '#', '#', '#', '2026-03-10 10:05:13', '2026-04-18 13:55:41');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_header`
--

CREATE TABLE `contact_header` (
  `id` int(11) NOT NULL,
  `top_tagline` varchar(150) NOT NULL,
  `main_heading_white_1` varchar(100) NOT NULL,
  `main_heading_yellow` varchar(100) NOT NULL,
  `main_heading_white_2` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_header`
--

INSERT INTO `contact_header` (`id`, `top_tagline`, `main_heading_white_1`, `main_heading_yellow`, `main_heading_white_2`, `description`, `created_at`, `updated_at`) VALUES
(1, 'GET IN TOUCH', 'Let\'s', 'Connect', '& Create Something Amazing', 'Have a project in mind? We\'d love to hear about it. Our team is ready to help you bring your ideas to life.', '2026-10-05 03:02:42', '2026-10-05 03:34:38');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `is_replied` tinyint(1) DEFAULT 0,
  `replied_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cta_section`
--

CREATE TABLE `cta_section` (
  `id` int(11) NOT NULL,
  `title` varchar(200) DEFAULT 'Ready to Transform Your Business?',
  `description` text DEFAULT NULL,
  `button_text` varchar(50) DEFAULT 'Start Your Project',
  `button_link` varchar(255) DEFAULT '#',
  `background_image` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cta_section`
--

INSERT INTO `cta_section` (`id`, `title`, `description`, `button_text`, `button_link`, `background_image`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Ready to Transform Your Business?', 'Let\'s discuss how we can help you achieve your technology goals', 'Start Your Project', '#', NULL, 1, '2026-03-10 10:05:46', '2026-03-10 10:05:46');

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` int(11) NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `category` varchar(50) DEFAULT 'general',
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `category`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'How long does a tyasasddaspical projeccctt takesdsassss?', 'Projeasdasct timelinedasdass vary based on complexityyyy. A standard website takes 4-6 weeks, while complex applications may take 3-6 months. We\'ll provide a detailed timeline during consultation.', 'general', 1, 1, '2026-03-10 10:04:33', '2026-04-18 13:55:49'),
(2, 'Do you provide ongoing support?', 'Yes! We offer various maintenance and support packages to keep your project running smoothly. From security updates to feature additions, we\'ve got you covered.', 'general', 2, 1, '2026-03-10 10:04:33', '2026-03-10 10:04:33'),
(3, 'What technologies do you specialize in?', 'We specialize in modern technologies including React, Node.js, Python, AI/ML frameworks, and cloud platforms like AWS and Azure. We choose the best tech stack for each project.', 'general', 3, 1, '2026-03-10 10:04:33', '2026-03-10 10:04:33'),
(4, 'How do you handle project pricing?', 'We can offer transparent pricing with fixed-cost projects or hourly rates. After understanding your requirements, we\'ll provide a detailed quote with no hidden costs.', 'general', 4, 1, '2026-03-10 10:04:33', '2026-04-15 10:10:26');

-- --------------------------------------------------------

--
-- Table structure for table `faq_images`
--

CREATE TABLE `faq_images` (
  `id` int(11) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `is_active` tinyint(4) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faq_images`
--

INSERT INTO `faq_images` (`id`, `image_url`, `alt_text`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '/storage/uploads/img-1777321772-WE9E1fFmCZ.jpg', 'FAQ Illustration', 1, '2026-04-15 12:55:53', '2026-04-27 20:29:34');

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `id` int(11) NOT NULL,
  `icon_name` varchar(50) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `stats` varchar(50) DEFAULT NULL,
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `features`
--

INSERT INTO `features` (`id`, `icon_name`, `title`, `description`, `stats`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '/storage/uploads/img-1776439617-GtculBiEnJ.jpg', 'Custom Developmentas', 'Tailosadasred software solutions designed for your unique business needs', '700+ Projects', 1, 1, '2026-03-10 10:02:47', '2026-04-18 13:56:09'),
(2, 'Shield', 'Enterprise Securityyy', 'Bank-level security protocols to protect your valuable data', '99.9% Secure', 2, 1, '2026-03-10 10:02:47', '2026-04-17 07:27:51'),
(3, 'Zap', 'Lightning Fast', 'Optimized performance with cutting-edge technologies', '0.1s Response', 3, 1, '2026-03-10 10:02:47', '2026-03-10 10:02:47'),
(4, 'Users', 'Expert Team', '50+ certified professionals ready to tackle your challenges', '24/7 Available', 4, 1, '2026-03-10 10:02:47', '2026-03-10 10:02:47'),
(5, 'Rocket', 'Scalable Solutions', 'Built to grow with your business, from startup to enterprise', '100% Scalable', 5, 1, '2026-03-10 10:02:47', '2026-03-10 10:02:47'),
(6, 'Clock', '24/7 Support', 'Round-the-clock technical support for your peace of mind', 'Instant Response', 6, 1, '2026-03-10 10:02:47', '2026-04-18 10:39:06');

-- --------------------------------------------------------

--
-- Table structure for table `hero_section`
--

CREATE TABLE `hero_section` (
  `id` int(11) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `title` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `button_text` varchar(100) DEFAULT NULL,
  `button_link` varchar(255) DEFAULT NULL,
  `is_active` tinyint(4) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hero_section`
--

INSERT INTO `hero_section` (`id`, `subtitle`, `title`, `description`, `button_text`, `button_link`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'WELCOME TO fusixxxxxx', 'Innovative IT Solutions<br>For Your Businessss', 'We deliver cutting-edge technology solutions that drive growth, enhance security, and transform your digital presence.', 'Get Started', '/contact', 1, '2026-04-14 13:08:08', '2026-04-17 07:29:01');

-- --------------------------------------------------------

--
-- Table structure for table `main_blog`
--

CREATE TABLE `main_blog` (
  `id` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `image` varchar(255) NOT NULL,
  `post_date` varchar(100) NOT NULL,
  `read_time` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `author_name` varchar(100) NOT NULL,
  `author_initial` varchar(10) NOT NULL,
  `views` int(11) DEFAULT 0,
  `likes` int(11) DEFAULT 0,
  `comments` int(11) DEFAULT 0,
  `tags` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT 0,
  `display_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `main_blog`
--

INSERT INTO `main_blog` (`id`, `category`, `image`, `post_date`, `read_time`, `title`, `description`, `author_name`, `author_initial`, `views`, `likes`, `comments`, `tags`, `is_featured`, `display_order`, `created_at`, `updated_at`) VALUES
(1, 'WEB DEVELOPMENT', '/storage/uploads/img-1791211348-E32uJHFITz.jpg', 'Mar 15, 2024', '5 min read', 'The Future of Web Developments: What to Expect in 2024', 'Explore the latest trends shaping web development, from AI-powered tools to new frameworks and best practices.', 'Alexander Mitchell', 'AM', 1234, 89, 23, 'React,Next.js,Trends', 1, 1, '2026-10-05 14:04:17', '2026-10-05 14:42:29'),
(2, 'WEB DEVELOPMENT', '/storage/uploads/img-1791211362-9IlsgpP3Nj.jpg', 'Mar 10, 2024', '7 min read', 'React vs Vue: Which Framework Should You Choose?', 'A comprehensive comparison between React and Vue to help you make the right choice for your next project.', 'Sarah Johnson', 'SJ', 2345, 156, 34, 'React,Vue,Comparison', 0, 2, '2026-10-05 14:04:17', '2026-10-05 14:42:43'),
(3, 'CLOUD COMPUTING', '/storage/uploads/img-1791211420-OJd5bLgbnu.jpg', 'Mar 5, 2024', '6 min read', 'Cloud Computing Trends in 2024', 'Discover the latest trends and innovations in cloud computing that are shaping the industry.', 'James Wilson', 'JW', 1876, 112, 28, 'Cloud,AWS,DevOps', 0, 3, '2026-10-05 14:04:17', '2026-10-05 14:43:41'),
(4, 'MOBILE APPS', '/storage/uploads/img-1791211382-OokviLpB5h.jpg', 'Feb 28, 2024', '8 min read', 'Building Cross-Platform Mobile Apps in 2024', 'A complete guide to building efficient cross-platform mobile apps using modern frameworks.', 'Lisa Wang', 'LW', 2145, 178, 42, 'Flutter,ReactNative,Mobile', 0, 4, '2026-10-05 14:04:17', '2026-10-05 14:43:03'),
(5, 'WEB DEVELOPMENT', '/storage/uploads/img-1791211355-NTERzVHdc5.jpg', 'Mar 15, 2024', '5 min read', 'The Future of Web Development: What to Expect in 2024', 'Explore the latest trends shaping web development, from AI-powered tools to new frameworks and best practices.', 'Alexander Mitchell', 'AM', 1234, 89, 23, 'React,Next.js,Trends', 1, 1, '2026-10-05 14:08:32', '2026-10-05 14:42:36'),
(6, 'WEB DEVELOPMENT', '/storage/uploads/img-1791211434-5k93K6THaf.jpg', 'Mar 10, 2024', '7 min read', 'React vs Vue: Which Framework Should You Choose?', 'A comprehensive comparison between React and Vue to help you make the right choice for your next project.', 'Sarah Johnson', 'SJ', 2345, 156, 34, 'React,Vue,Comparison', 0, 2, '2026-10-05 14:08:32', '2026-10-05 14:43:55'),
(7, 'CLOUD COMPUTING', '/storage/uploads/img-1791211410-3rwEQb5IyB.jpg', 'Mar 5, 2024', '6 min read', 'Cloud Computing Trends in 2024', 'Discover the latest trends and innovations in cloud computing that are shaping the industry.', 'James Wilson', 'JW', 1876, 112, 28, 'Cloud,AWS,DevOps', 0, 3, '2026-10-05 14:08:32', '2026-10-05 14:43:31'),
(8, 'MOBILE APPS', '/storage/uploads/img-1791211372-OkH6092WJv.jpg', 'Feb 28, 2024', '8 min read', 'Building Cross-Platform Mobile Apps in 2024', 'A complete guide to building efficient cross-platform mobile apps using modern frameworks.', 'Lisa Wang', 'LW', 2145, 178, 42, 'Flutter,ReactNative,Mobile', 0, 4, '2026-10-05 14:08:32', '2026-10-05 14:42:53');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2019_12_14_000001_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `subscribed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `unsubscribed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `newsletter_subscribers`
--

INSERT INTO `newsletter_subscribers` (`id`, `email`, `is_active`, `subscribed_at`, `unsubscribed_at`) VALUES
(1, 'xahmedmalik30@gmail.com', 1, '2026-03-25 09:41:37', NULL),
(2, 'xahmedmalik30600@gmail.com', 1, '2026-03-25 10:47:02', NULL),
(3, 'sufyanmalik@gmail.com', 1, '2026-04-13 14:34:26', NULL),
(4, 'habib@gmail.com', 1, '2026-04-13 16:02:02', NULL),
(5, 'abd@gmail.com', 1, '2026-04-14 07:15:38', NULL),
(6, 'xyz@gmail.com', 1, '2026-04-14 08:46:53', NULL),
(7, 'hb@gmail.com', 1, '2026-04-14 13:39:59', NULL),
(8, 'yasir@gmail.com', 1, '2026-04-15 10:58:31', NULL),
(9, 'fg30@gmail.com', 1, '2026-04-16 10:04:39', NULL),
(10, 'bb@gmail.com', 1, '2026-04-16 15:23:57', NULL),
(11, 'xgh0@gmail.com', 1, '2026-04-16 15:43:06', NULL),
(12, 'xahmedmalik30987@gmail.com', 1, '2026-04-18 08:59:18', NULL),
(13, 'hamza@gmail.com', 1, '2026-04-22 10:16:55', NULL),
(14, 'fusixtsdafasech@gmail.com', 1, '2026-04-22 15:04:24', NULL),
(15, 'xahmedmsdafsdsabalik30@gmail.com', 1, '2026-04-23 13:05:32', NULL),
(16, 'hamza98.dev@gmail.com', 1, '2026-05-12 19:48:05', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `content` longtext DEFAULT NULL,
  `meta_title` varchar(200) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `is_published` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `otp` varchar(6) NOT NULL,
  `expiry` datetime NOT NULL,
  `used` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plan_purchases`
--

CREATE TABLE `plan_purchases` (
  `id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `plan_name` varchar(255) NOT NULL,
  `price` varchar(50) NOT NULL,
  `period` varchar(50) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `customer_email` varchar(255) NOT NULL,
  `customer_phone` varchar(50) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('pending','contacted','completed') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plan_purchases`
--

INSERT INTO `plan_purchases` (`id`, `plan_id`, `plan_name`, `price`, `period`, `customer_name`, `customer_email`, `customer_phone`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'Business', '$2,999', 'project', 'Ahmed', 'ahmedmalik30600@gmail.com', '03322751363', 'i love your work', 'pending', '2026-03-18 03:57:12', '2026-03-18 03:57:12'),
(2, 1, 'Starter', '$999', 'project', 'sufiyan', 'xahmedmalik30@gmail.com', '03322751363', 'sadas', 'pending', '2026-03-18 04:50:06', '2026-03-18 04:50:06'),
(3, 3, 'Enterprise', 'Custom', 'project', 'Ahmiii', 'xahmedmalik30600@gmail.com', '03322751363', 'asdasdsa', 'pending', '2026-03-25 07:35:06', '2026-03-25 07:35:06'),
(4, 3, 'Enterprise', 'Custom', 'project', 'Ahmed Ba', 'xahmedmalik30@gmail.com', '534534', 'asasasd', 'pending', '2026-03-25 08:28:38', '2026-03-25 08:28:38'),
(5, 1, 'Premium Plan', '9999', 'Monthly', 'Ahmed Khan', 'ahmedkhan@gmail.com', '03001234567', 'I am interested in this plan, please contact me.', 'pending', '2026-04-13 13:44:04', '2026-04-13 13:44:04'),
(6, 2, 'Business', '$2,999', 'project', 'Ahmed Badsdsf', 'xahmedmalisdasdask30@gmail.com', '03101132039', 'dsdsd', 'pending', '2026-04-13 14:05:46', '2026-04-13 14:05:46'),
(7, 2, 'Business', '$2,999', 'project', 'Ahmed Badasd', 'xahmedmalikds30@gmail.com', '03101132039', 'df', 'pending', '2026-04-13 14:11:18', '2026-04-13 14:11:18'),
(8, 3, 'Enterprises', 'Customer', 'project', 'dan', 'ahmedmalik30600@gmail.com', '099887654323', 'asasdas', 'pending', '2026-04-17 07:46:58', '2026-04-17 07:46:58');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio`
--

CREATE TABLE `portfolio` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `category` varchar(50) NOT NULL,
  `image` varchar(255) NOT NULL,
  `client_name` varchar(100) DEFAULT NULL,
  `project_year` year(4) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `project_url` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT 0,
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfolio`
--

INSERT INTO `portfolio` (`id`, `title`, `category`, `image`, `client_name`, `project_year`, `description`, `project_url`, `is_featured`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'E-Commerce Platform', 'development', '/storage/uploads/img-1791211758-lkZvEIdQxI.jpg', 'FashionHub', '2024', 'A modern e-commerce platform with advanced features', 'https://www.youtube.com/', 1, 1, 1, '2026-03-11 10:49:42', '2026-10-05 09:49:19'),
(2, 'Banking App UI', 'marketing', '/storage/uploads/img-1791211765-4jja92mkco.jpg', 'SecureBank', '2024', 'Modern banking application interface design', 'https://example.com/project2', 1, 2, 1, '2026-03-11 10:49:42', '2026-10-05 09:49:26'),
(3, 'CRM Dashboard', 'software', '/storage/uploads/img-1776526818-sv4V39gxjQ.jpg', 'SalesMaster', '2023', 'Comprehensive CRM dashboard for sales teams', 'https://example.com/project3', 1, 3, 1, '2026-03-11 10:49:42', '2026-04-18 10:40:19'),
(4, 'AI Chatbot', 'ai', '/storage/uploads/img-1776434357-33vAHTL9tQ.JPG', 'TechSupport AI', '2024', 'Intelligent chatbot for customer support', 'https://example.com/project4', 1, 4, 1, '2026-03-11 10:49:42', '2026-04-17 08:59:19'),
(5, 'Social Media Campaign', 'marketing', '/storage/uploads/img-1776434369-0Pw4zts721.JPG', 'GrowthCo', '2023', 'Viral social media marketing campaign', 'https://example.com/project5', 1, 5, 1, '2026-03-11 10:49:42', '2026-04-17 08:59:30'),
(6, 'Healthcare Portal', 'development', '/storage/uploads/img-1776434379-5SQcNHjzR8.JPG', 'MediCare+', '2024', 'Patient portal for healthcare management', 'https://example.com/project6', 1, 6, 1, '2026-03-11 10:49:42', '2026-04-17 08:59:39'),
(7, 'Food Delivery App', 'development', '/storage/uploads/img-1776535515-iwkoU2pBr4.jpg', 'FoodieExpress', '2024', 'Mobile app for food delivery service', 'https://example.com/project7', 0, 7, 1, '2026-03-11 10:49:42', '2026-04-18 13:05:16'),
(8, 'Brand Identity', 'design', '/storage/uploads/img-1776535523-MCO34S8atn.jpg', 'StartupX', '2023', 'Complete brand identity design', 'https://example.com/project8', 0, 8, 1, '2026-03-11 10:49:42', '2026-04-18 13:05:24');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_projects`
--

CREATE TABLE `portfolio_projects` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `technologies` text DEFAULT NULL COMMENT 'JSON format: ["React", "Laravel"]',
  `image_1` varchar(500) DEFAULT NULL,
  `image_2` varchar(500) DEFAULT NULL,
  `image_3` varchar(500) DEFAULT NULL,
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfolio_projects`
--

INSERT INTO `portfolio_projects` (`id`, `title`, `description`, `technologies`, `image_1`, `image_2`, `image_3`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '3D Ballsds', 'Interactive 3D balls that follow mouse movement', '\"[\\\"React Three Fiber\\\",\\\"GSAP\\\"]\"', 'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=300&h=200&fit=crop', 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=300&h=200&fit=crop', 'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=300&h=200&fit=crop', 1, 1, NULL, '2026-04-24 14:28:05'),
(2, 'Spline 3D', 'Immersive 3D scene with character animation', '\"[\\\"Spline\\\",\\\"React\\\"]\"', 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=600&h=340&fit=crop', '/storage/uploads/img-1778615002-CoPPMJSgYg.webp', 'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=300&h=200&fit=crop', 2, 1, NULL, '2026-05-12 19:43:24'),
(3, 'Modern Portfolio', 'Modern portfolio with scroll animations', '\"[\\\"Spline\\\",\\\"Reality\\\",\\\"Check\\\"]\"', 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=600&h=340&fit=crop', 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=300&h=200&fit=crop', '/storage/uploads/img-1778615043-bDRBOaD0OB.webp', 3, 1, NULL, '2026-05-12 19:44:04');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_settings`
--

CREATE TABLE `portfolio_settings` (
  `id` int(11) NOT NULL,
  `heading` varchar(255) DEFAULT 'Featured Projects',
  `description` text DEFAULT NULL,
  `languages` text DEFAULT NULL COMMENT 'JSON format: ["React", "Laravel", "Node.js"]',
  `image_1` varchar(500) DEFAULT NULL,
  `image_2` varchar(500) DEFAULT NULL,
  `image_3` varchar(500) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfolio_settings`
--

INSERT INTO `portfolio_settings` (`id`, `heading`, `description`, `languages`, `image_1`, `image_2`, `image_3`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Featured Projects', 'Showcasing our best work and innovative solutions', '[\"React\", \"Laravel\", \"Node.js\", \"Tailwind CSS\"]', 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=600&h=340&fit=crop', 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=300&h=200&fit=crop', 'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=300&h=200&fit=crop', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_technologies`
--

CREATE TABLE `portfolio_technologies` (
  `id` int(11) NOT NULL,
  `portfolio_id` int(11) NOT NULL,
  `technology` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfolio_technologies`
--

INSERT INTO `portfolio_technologies` (`id`, `portfolio_id`, `technology`, `created_at`) VALUES
(1, 1, 'React', '2026-03-11 10:50:06'),
(2, 1, 'Node.js', '2026-03-11 10:50:06'),
(3, 1, 'MongoDB', '2026-03-11 10:50:06'),
(4, 2, 'Figma', '2026-03-11 10:50:06'),
(5, 2, 'Adobe XD', '2026-03-11 10:50:06'),
(6, 2, 'Sketch', '2026-03-11 10:50:06'),
(7, 3, 'Vue.js', '2026-03-11 10:50:06'),
(8, 3, 'Laravel', '2026-03-11 10:50:06'),
(9, 3, 'MySQL', '2026-03-11 10:50:06'),
(10, 4, 'Python', '2026-03-11 10:50:06'),
(11, 4, 'TensorFlow', '2026-03-11 10:50:06'),
(12, 4, 'NLP', '2026-03-11 10:50:06'),
(13, 5, 'Social Media', '2026-03-11 10:50:06'),
(14, 5, 'Analytics', '2026-03-11 10:50:06'),
(15, 5, 'Content Strategy', '2026-03-11 10:50:06'),
(16, 6, 'React Native', '2026-03-11 10:50:06'),
(17, 6, 'Firebase', '2026-03-11 10:50:06'),
(18, 6, 'Redux', '2026-03-11 10:50:06'),
(19, 7, 'Flutter', '2026-03-11 10:50:06'),
(20, 7, 'Firebase', '2026-03-11 10:50:06'),
(21, 7, 'Stripe', '2026-03-11 10:50:06'),
(22, 8, 'Illustrator', '2026-03-11 10:50:06'),
(23, 8, 'Photoshop', '2026-03-11 10:50:06'),
(24, 8, 'After Effects', '2026-03-11 10:50:06');

-- --------------------------------------------------------

--
-- Table structure for table `pricing_features`
--

CREATE TABLE `pricing_features` (
  `id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `feature` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pricing_features`
--

INSERT INTO `pricing_features` (`id`, `plan_id`, `feature`, `created_at`) VALUES
(1, 1, 'Custom Designnbfds', '2026-03-10 10:03:40'),
(2, 1, '5 Pages', '2026-03-10 10:03:40'),
(3, 1, 'Basic SEO', '2026-03-10 10:03:40'),
(4, 1, '1 Month Support', '2026-03-10 10:03:40'),
(5, 1, 'Responsive Design', '2026-03-10 10:03:40'),
(6, 2, 'Everything in Starter', '2026-03-10 10:03:40'),
(7, 2, '16 Pagenbh', '2026-03-10 10:03:40'),
(8, 2, 'Advanced SEO', '2026-03-10 10:03:40'),
(9, 2, '3 Months Support', '2026-03-10 10:03:40'),
(10, 2, 'E-commerce Ready', '2026-03-10 10:03:40'),
(11, 2, 'Analytics Setup', '2026-03-10 10:03:40'),
(12, 3, 'Everything in Business', '2026-03-10 10:03:40'),
(13, 3, 'Unlimited Pagekjbh', '2026-03-10 10:03:40'),
(14, 3, 'Priority Support', '2026-03-10 10:03:40'),
(15, 3, 'Custom Features', '2026-03-10 10:03:40'),
(16, 3, 'Dedicated Team', '2026-03-10 10:03:40'),
(17, 3, 'SLA Agreementttt', '2026-03-10 10:03:40');

-- --------------------------------------------------------

--
-- Table structure for table `pricing_plans`
--

CREATE TABLE `pricing_plans` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `price` varchar(50) NOT NULL,
  `period` varchar(20) DEFAULT 'project',
  `is_recommended` tinyint(1) DEFAULT 0,
  `button_text` varchar(50) DEFAULT 'Get Started',
  `button_link` varchar(255) DEFAULT '#',
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pricing_plans`
--

INSERT INTO `pricing_plans` (`id`, `name`, `price`, `period`, `is_recommended`, `button_text`, `button_link`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Starter', '$999', 'project', 0, 'Get Started', '#', 1, 1, '2026-03-10 10:03:23', '2026-04-18 08:39:00'),
(2, 'Business', '$2,99', 'project', 1, 'Get Started', '#', 2, 1, '2026-03-10 10:03:23', '2026-04-18 10:41:00'),
(3, 'Enterprises', 'Customer', 'project', 0, 'Get Started', '#', 3, 1, '2026-03-10 10:03:23', '2026-04-17 07:44:46');

-- --------------------------------------------------------

--
-- Table structure for table `process_steps`
--

CREATE TABLE `process_steps` (
  `id` int(11) NOT NULL,
  `step_number` varchar(10) NOT NULL,
  `title` varchar(100) NOT NULL,
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `process_steps`
--

INSERT INTO `process_steps` (`id`, `step_number`, `title`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '01', 'Discovery', 1, 1, '2026-03-10 10:03:01', '2026-04-18 13:39:11'),
(2, '02', 'Designn', 2, 1, '2026-03-10 10:03:01', '2026-04-18 15:40:49'),
(3, '03', 'Developing', 3, 1, '2026-03-10 10:03:01', '2026-04-09 20:49:56'),
(4, '04', 'Test', 4, 1, '2026-03-10 10:03:01', '2026-04-17 12:45:25'),
(5, '05', 'Deployment', 5, 1, '2026-03-10 10:03:01', '2026-03-10 10:03:01'),
(6, '06', 'Maintain', 6, 1, '2026-04-09 13:13:01', '2026-04-18 14:33:48');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `icon_name` varchar(50) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `category` enum('development','design','software','ai','marketing','other') DEFAULT 'development',
  `image` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `icon_name`, `title`, `description`, `category`, `image`, `link`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Globe', 'Website Developmentt', 'Custom responsive websites that blend stunning design with powerful functionality to convert visitors into customers.', 'development', NULL, NULL, 1, 1, '2026-03-10 10:02:07', '2026-04-18 10:42:33'),
(2, 'Palette', 'Graphic Designinggg', 'Creative visual content that tells your brand story and creates lasting impressions with target audiences.', 'design', NULL, NULL, 2, 1, '2026-03-10 10:02:07', '2026-04-17 09:41:24'),
(3, 'Smartphone', 'App Development', 'Feature-rich mobile applications that deliver seamless experiences across all platforms for your business needs.', 'development', NULL, NULL, 3, 1, '2026-03-10 10:02:07', '2026-03-10 10:02:07'),
(4, 'Database', 'CRM Development', 'Tailored relationship management systems that streamline operations and enhance your customer engagement processes.', 'software', NULL, NULL, 4, 1, '2026-03-10 10:02:07', '2026-03-10 10:02:07'),
(5, 'Code', 'Web-Based Softeeee', 'Scalable software solutions designed to handle complex business logic with intuitive interfaces.', 'software', NULL, NULL, 5, 1, '2026-03-10 10:02:07', '2026-04-17 07:42:11'),
(6, 'PenTool', 'UI/UX Design', 'User-centered interface designs that create intuitive digital experiences and boost user engagement.', 'design', NULL, NULL, 6, 1, '2026-03-10 10:02:07', '2026-03-10 10:02:07'),
(7, 'Cpu', 'AI/ML & Chatbotay', 'Creating intelligent AI/ML solutions and chatbot interfaces that automate and enhance customer interactions.', 'ai', NULL, NULL, 7, 1, '2026-03-10 10:02:07', '2026-04-17 07:41:54'),
(8, 'TrendingUp', 'Digitalll Marketing', 'Data-driven digital marketing strategies that increase visibility, engagement, and conversions.', 'marketing', NULL, NULL, 8, 1, '2026-03-10 10:02:07', '2026-03-11 10:42:47');

-- --------------------------------------------------------

--
-- Table structure for table `service_3`
--

CREATE TABLE `service_3` (
  `id` int(11) NOT NULL,
  `section_tag` varchar(100) NOT NULL,
  `heading_white` varchar(100) NOT NULL,
  `heading_yellow` varchar(100) NOT NULL,
  `sub_description` varchar(255) NOT NULL,
  `step_number` varchar(10) NOT NULL,
  `card_title` varchar(100) NOT NULL,
  `card_description` text NOT NULL,
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_3`
--

INSERT INTO `service_3` (`id`, `section_tag`, `heading_white`, `heading_yellow`, `sub_description`, `step_number`, `card_title`, `card_description`, `display_order`) VALUES
(1, 'HOW WE WORK', 'Our', 'Process', 'A systematic approach to deliver excellence', '01', 'Discovery', 'We analyze your requirements, goals, and target audience to create a detailed project plan.', 1),
(2, 'HOW WE WORK', 'Our', 'Process', 'A systematic approach to deliver excellence', '02', 'Planning', 'We create wireframes, prototypes, and technical specifications for your approval.', 2),
(3, 'HOW WE WORK', 'Our', 'Process', 'A systematic approach to deliver excellence', '03', 'Development', 'Our experts build your solution using agile methodology with regular updates.', 3),
(4, 'HOW WE WORK', 'Our', 'Process', 'A systematic approach to deliver excellence', '04', 'Testing', 'Rigorous quality assurance and performance testing to ensure everything works perfectly.', 4),
(5, 'HOW WE WORK', 'Our', 'Process', 'A systematic approach to deliver excellence', '05', 'Deployment', 'We deploy your solution and ensure smooth launch with zero downtime.', 5),
(6, 'HOW WE WORK', 'Our', 'Process', 'A systematic approach to deliver excellence', '06', 'Support', 'Ongoing maintenance, support, and continuous improvement for your peace of mind.', 6);

-- --------------------------------------------------------

--
-- Table structure for table `service_features`
--

CREATE TABLE `service_features` (
  `id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `feature` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_features`
--

INSERT INTO `service_features` (`id`, `service_id`, `feature`, `created_at`) VALUES
(1, 1, 'Reactt/Next.js', '2026-03-10 10:02:31'),
(2, 1, 'Updated text', '2026-03-10 10:02:31'),
(3, 1, 'CMS Integration', '2026-03-10 10:02:31'),
(4, 1, 'SEO Optimized', '2026-03-10 10:02:31'),
(5, 2, 'Logo Design', '2026-03-10 10:02:31'),
(6, 2, 'Brand Identity', '2026-03-10 10:02:31'),
(7, 2, 'Print Materials', '2026-03-10 10:02:31'),
(8, 2, 'Social Media Graphics', '2026-03-10 10:02:31'),
(9, 3, 'iOS & Android', '2026-03-10 10:02:31'),
(10, 3, 'React Native', '2026-03-10 10:02:31'),
(11, 3, 'Flutter', '2026-03-10 10:02:31'),
(12, 3, 'Native Apps', '2026-03-10 10:02:31'),
(13, 4, 'Sales Force', '2026-03-10 10:02:31'),
(14, 4, 'Customer Portal', '2026-03-10 10:02:31'),
(15, 4, 'Analytics', '2026-03-10 10:02:31'),
(16, 4, 'Automation', '2026-03-10 10:02:31'),
(17, 5, 'SaaS Products', '2026-03-10 10:02:31'),
(18, 5, 'Dashboard', '2026-03-10 10:02:31'),
(19, 5, 'API Integration', '2026-03-10 10:02:31'),
(20, 5, 'Cloud Based', '2026-03-10 10:02:31'),
(21, 6, 'Wireframing', '2026-03-10 10:02:31'),
(22, 6, 'Prototyping', '2026-03-10 10:02:31'),
(23, 6, 'User Research', '2026-03-10 10:02:31'),
(24, 6, 'Usability Testing', '2026-03-10 10:02:31'),
(25, 7, 'Chatbots', '2026-03-10 10:02:31'),
(26, 7, 'Predictive Analytics', '2026-03-10 10:02:31'),
(27, 7, 'NLP', '2026-03-10 10:02:31'),
(28, 7, 'Computer Vision', '2026-03-10 10:02:31'),
(29, 8, 'SEO/SEM', '2026-03-10 10:02:31'),
(30, 8, 'Social Mediaas', '2026-03-10 10:02:31'),
(31, 8, 'Content Marketing', '2026-03-10 10:02:31'),
(32, 8, 'Email Campaigns', '2026-03-10 10:02:31');

-- --------------------------------------------------------

--
-- Table structure for table `service_header`
--

CREATE TABLE `service_header` (
  `id` int(11) NOT NULL,
  `top_tagline` varchar(150) NOT NULL,
  `main_heading_white` varchar(255) NOT NULL,
  `main_heading_yellow` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_header`
--

INSERT INTO `service_header` (`id`, `top_tagline`, `main_heading_white`, `main_heading_yellow`, `description`, `created_at`, `updated_at`) VALUES
(1, 'OUR SERVICES', 'Comprehensive For Your Business', 'IT Solutions', 'We offer a wide range of technology services to help you grow, innovate, and succeed in today\'s digital landscape.', '2026-10-04 23:00:38', '2026-10-05 03:34:48');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('17adzVpmL3bcXurJKd8XOltXv8qG5jJ8lLGyHL8d', NULL, '107.174.127.3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXI2alRqQUpnb3JjdkFYNTFYUzRqcm1mVWxiZmw0MHlBcE82M0l1byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790555092),
('2ny6cX400K466PmQpOQGC1mVHR0cwrA4wQ7Sci9K', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0NQVWhyUmJLZURsTEhzOGNucEdKVjRGOXFiUU51UndiSExiZ0hrUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790231209),
('3h8302V0tieJu8ZdkelPLx3UubBhk2wdZCAVL7SO', NULL, '46.101.97.192', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3o2bXA4cjgwWlBIRER2SDg2cjFLdktWZHdYdld6Y3ZSQmJLa2pUbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790576383),
('5cq1a0hW9jJVVXIXIHF6xDmGIrwqKAx0kYD1G5Et', NULL, '45.32.28.16', 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWVHSjVsdVViQ0ZKb1A3dzBnVHB1VER5T2dGb3B1NVpEMmx4S2dtZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vd3d3LmJhY2tlbmQuZnVzaXh0ZWNoLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790869077),
('9OPfFINWsGgYuI2wXfdRX69TViZ4863PbCGJiM5S', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUtMd3ppdVF0UXJlcjRUN2VPZVdIcmdFVXdLYk44WWx5UHp3MEd6cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790604974),
('9sjdx4SiNNZ6uTfUYvUuYRDq9kGPuwMHWSMxdWlx', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZTZTRHJvRGRyak03dUJONzE5Z2cxRWpQWnZuUmt3bDFkekw3WVBsQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790815910),
('aZB7SaGUTnp3VmjIdFnZmTAMoY2UaiTuGnahz0TZ', NULL, '2a02:4780:41:26af::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEVMRTczVlg0VkFlQXk0YnNIN1ZudkdZc09pbWE5cWVlbU1IOHp5ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790483605),
('CniBbFrqo0aHeWhMYKJfDw7tb1PMVn1rwAo9S09M', NULL, '152.42.130.104', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 ForestEngine/1.0 (+https://forestengine.net/#opt-out)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVlic3Q4NGVZMzl2QzZtOHlUeUptWER1QzR6WlhiT1NqZW54a29hMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790444001),
('CpQeXlxbY6I3IMF8ckDFXpzqMWmYRiW5XtpBsqpz', NULL, '150.251.225.109', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOW5DWjcwem1DSTExVzh6VUxmT2E3Smh1YXI0WWMwUXJoeVBUYzhqbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790937414),
('D5AAoL1TCPJdQd6GRSiFAw3PkrJv941vUeHW6Tzz', NULL, '34.79.109.246', 'Mozilla/5.0 (compatible; CMS-Checker/1.0; +https://example.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUcxRURsMVFISFk1eFQ2cGlMclBhbFNteDZTUXhmUWNVSkFpTEhwdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790430798),
('etWLwxHT9e6qKQGz9uvt3wtF1kljM7cdgkwCTIam', NULL, '161.35.235.212', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXZBZm11V05ncjdMVFNiNzh5T2dKcmFkOHdoYmo3bDFiTXNKTnRlRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vd3d3LmJhY2tlbmQuZnVzaXh0ZWNoLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790213028),
('Gxdl8YkPI3yZTiTO8OiJEGpxAJmGKlWRQdscpS42', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3A5ODNybDhOcTVNRU1acGJnVjVVSURNMlp0WGNReGlxR2dRUW1mdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790517976),
('HYfhBoATJJMOz1xaafMEsuEsOOcRUHHfg4N4hJ5a', NULL, '34.187.33.237', 'Mozilla/5.0 (compatible; CMS-Checker/1.0; +https://example.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2dRZ1d1d3hkRmp0cUFiWmRqdnhkMHZMbUpjQmE4MGhCdTAwdnF6NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vd3d3LmJhY2tlbmQuZnVzaXh0ZWNoLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790438611),
('j1w7iQiLXVKF3BlzVeEKmpw2RRsiAi4gx1zEFShS', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEpCRVJvSHlFTHRBVkhZa3pGd0NOTHNsNHB0N3JIMlc1czZkNWgzYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790302680),
('kYrBkYlJ4Be1S3kCIKcA7sxbRqQFVbO9Wx5TFGxX', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiampMSGVramFQaDZ5anNpekVadFJBQThaOE9PUjdJeUdLSzZSSEJteCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790395359),
('mYDSsCyxZYDrj3WdezGSFBY2gFsVzGBgwAgqkKdD', NULL, '35.208.199.144', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXdkUGFPcmlkNkJBcDJKNEthdmVuU3JTTGFPWnJxdkNvREtjdUZGRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790465988),
('NbfeyGq5CFy7UQnEKk2Is7xnlObDSvc3AnighRt9', NULL, '178.128.175.246', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0psRUdYTjFRY1pFTU5MNllJeGtpOWtISEdnRHNxSnFBZlU0NmwxZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790588352),
('NSjpFnQMga1tMAkeTIWVZzsfKo8nPCDqsENcHKgI', NULL, '46.101.97.192', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2d1eFltT1ZtdmZVWnE2NVY3WGtPQ0hkcGxINFRXa2dUNndwcDhucCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790570385),
('ph8X5A44Ahcz6cOhjiQc7CanEVoGUCMGSHT4a9WQ', NULL, '158.173.67.241', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemQ0ZWk5VjJtVlRNYmV4anlQekVQN0VRSERFRXRSY1pYdTl2a3pGVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790943978),
('QgGnLfq6FITSNl1f3guH41VXqZqaYP9YlKzmEvXi', NULL, '207.148.97.152', 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWW94NUxDUEp4UHNFZE5nTkZlZmRYQXd3RFFsNlFMemk1cTFTWDFaYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790869077),
('QKiBOycCGbKSFZkPaJiwOXLXtCNs8ZUHDNnzCzhd', NULL, '34.226.164.85', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFlkWnNxMlZBRElJYUxkRjFPOHRWcXVxSUtwMzFlOVJhdElVMW1CaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790539518),
('qlllp5Q8Y8gBjzuvHUf9JPiD0Q0er7wDmTHJgp3v', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0NFRTR5R1hKQ0FKajRmckRHT21kOGY3U3E5Wlc5YnAzWDNDelNLbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790676814),
('smsuzqCJYeOpXU1arfDfstzIdKDVnxxw99Jii3nD', NULL, '35.238.198.183', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnpZbHNLR3J5dHlDS0RjTlgxbmoyTHdqQ3pPamRzSTN5RUFYUG02cSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790413438),
('tFVi1j6PtF7OTVRAmCvRidVd51eaecvxwPXqg847', NULL, '216.251.143.109', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVhCaDZxUXJmdFZ5d05MN1VXcEllSFlpaDc3cXdyclZNcjJROEhQcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vd3d3LmJhY2tlbmQuZnVzaXh0ZWNoLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790914507),
('Ujq9j5vxA00e1RztEOR0v0qPj3dGCK9YnWNm8iiI', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTDR6anBta1RweUZvbUI3M1VFTEVoTUVQWVl3MWsyWTlkeVRaUHlkMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790944939),
('v2n787lDPSfXR7LUAj3g6mmUXR5AGFK2LR66QeXy', NULL, '46.17.174.172', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:98.0) Gecko/20100101 Firefox/98.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRm9YellCSE02TGR0T2ZNQ2pVb3RWNDJleFdCemYzeE1GMlNIU2VCVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790826005),
('wjQxIACRvnnmeLnF4vCY4BaWWnB4VgtghnmmX2nO', NULL, '34.76.100.42', 'Mozilla/5.0 (compatible; CMS-Checker/1.0; +https://example.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGtDTVFaQ09kb1h2Q2VrM2dGTk1NUEZ2azRKTzRudG9JN2lET1ZuRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790426305),
('WMTO48TARccDSUE8ihcYS6iYFDNLLB3hkNyH9Xe1', NULL, '16.176.29.110', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzBiTDVZbjNRcnBQcGxDZnhhOHpXZlJqS05QdktoWWVpOENzNUxuQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790644601),
('y4zKW11cq5LBVcCiRIiFPwCEGwsNPKvWrXXbwqSh', NULL, '178.128.243.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 ForestEngine/1.0 (+https://forestengine.net/#opt-out)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2ZHRWNjT0JFVzRTNElsU2ZqcklGV1J5Ym1zU3hxQVV3dVA5RGs3aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vd3d3LmJhY2tlbmQuZnVzaXh0ZWNoLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790426852),
('Y8uDgtSzZXLIEDILK9ybFeEO1ovfyWXuhdDFaard', NULL, '2a02:4780:40:c0de::2a', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHJhTnk0N0luYUVWVTFaZ2tTMXRpeklGRGVETDBOaVdoRUI1bHdMNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmFja2VuZC5mdXNpeHRlY2guY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790730892);

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` int(11) NOT NULL,
  `site_name` varchar(100) DEFAULT 'TopTech Solutions',
  `site_logo` varchar(255) DEFAULT NULL,
  `site_favicon` varchar(255) DEFAULT NULL,
  `meta_title` varchar(200) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` text DEFAULT NULL,
  `footer_text` text DEFAULT NULL,
  `copyright_text` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `site_name`, `site_logo`, `site_favicon`, `meta_title`, `meta_description`, `meta_keywords`, `footer_text`, `copyright_text`, `created_at`, `updated_at`) VALUES
(1, 'TopTech Solutions', NULL, NULL, 'TopTech - Premium IT Solutions Provider', 'We deliver cutting-edge technology solutions that drive growth, enhance security, and transform your digital presence.', NULL, NULL, NULL, '2026-03-10 10:01:01', '2026-03-10 10:01:01');

-- --------------------------------------------------------

--
-- Table structure for table `statistics`
--

CREATE TABLE `statistics` (
  `id` int(11) NOT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `label` varchar(100) NOT NULL,
  `value` int(11) NOT NULL,
  `suffix` varchar(10) DEFAULT '+',
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `statistics`
--

INSERT INTO `statistics` (`id`, `icon`, `label`, `value`, `suffix`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '🎯', 'Years Experience', 10, '+', 1, 1, '2026-03-10 10:01:36', '2026-04-18 08:40:10'),
(2, '🤝', 'Happy Clients', 600, '+', 2, 1, '2026-03-10 10:01:36', '2026-03-10 10:01:36'),
(3, '🚀', 'Projects Done', 100, '+', 3, 1, '2026-03-10 10:01:36', '2026-04-18 10:42:52'),
(4, '⭐', 'Client Satisfaction', 98, '%', 4, 1, '2026-03-10 10:01:36', '2026-03-10 10:01:36'),
(5, '👨‍💻', 'Tech Experts', 50, '+', 5, 1, '2026-03-10 10:01:36', '2026-03-10 10:01:36'),
(6, '🏆', 'Awards Won', 25, '+', 6, 1, '2026-03-10 10:01:36', '2026-03-10 10:01:36');

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

CREATE TABLE `team_members` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` varchar(100) NOT NULL,
  `expertise` varchar(200) DEFAULT NULL,
  `experience` varchar(100) DEFAULT NULL,
  `about` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `social_linkedin` varchar(255) DEFAULT NULL,
  `social_twitter` varchar(255) DEFAULT NULL,
  `social_github` varchar(255) DEFAULT NULL,
  `social_instagram` varchar(255) DEFAULT NULL,
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `team_members`
--

INSERT INTO `team_members` (`id`, `name`, `role`, `expertise`, `experience`, `about`, `image`, `social_linkedin`, `social_twitter`, `social_github`, `social_instagram`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Alex Thompsonnnnn', 'CEO & Founder', 'HR Expert', '12+ years', 'Visionary leader with over a decade of experience in IT consulting and business transformation. Passionate about helping businesses grow through innovative technology solutions.', '/storage/uploads/img-1777321708-Pl8tilcVKo.jpg', 'https://linkedin.com/in/alexthompson', 'https://twitter.com/alexthompson', 'https://github.com/alexthompson', 'https://instagram.com/alexthompson', 1, 1, '2026-03-10 10:03:53', '2026-04-27 20:28:31'),
(2, 'Sarah Chao', 'Lead Developer', 'Full Stack Expert', '8+ years', 'Full-stack development expert specializing in React, Node.js, and cloud architecture. Committed to writing clean, efficient code and mentoring junior developers.', '/storage/uploads/img-1777321733-DwStfGBy8h.jpg', 'https://linkedin.com/in/sarahchen', 'https://twitter.com/sarahchen', 'https://github.com/sarahchen', 'https://instagram.com/sarahchen', 2, 1, '2026-03-10 10:03:53', '2026-04-27 20:28:55'),
(3, 'Michael Rodriguez', 'Creative Director', 'UI/UX Specialist', '10+ years', 'Creative director with a passion for user-centered design. Expert in creating intuitive interfaces that deliver exceptional user experiences across all platforms.', '/storage/uploads/img-1777321745-PC1ru47Tb2.jpg', 'https://linkedin.com/in/michaelrodriguez', 'https://twitter.com/michaelrodriguez', 'https://github.com/michaelrodriguez', 'https://instagram.com/michaelrodriguez', 3, 1, '2026-03-10 10:03:53', '2026-04-27 20:29:07'),
(4, 'Priya Patel', 'AI/ML Engineer', 'Machine Learninggg', '6+ years', 'AI/ML engineer specializing in computer vision and natural language processing. Published researcher with a passion for building intelligent systems that solve real-world problems.', '/storage/uploads/img-1777321757-Nel5Z62485.jpg', 'https://linkedin.com/in/priyapatel', 'https://twitter.com/priyapatel', 'https://github.com/priyapatel', 'https://instagram.com/priyapatel', 4, 1, '2026-03-10 10:03:53', '2026-04-27 20:29:18');

-- --------------------------------------------------------

--
-- Table structure for table `technologies`
--

CREATE TABLE `technologies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `display_order` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `technologies`
--

INSERT INTO `technologies` (`id`, `name`, `icon`, `category`, `display_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'React', '⚛️', 'Frontend', 1, 1, NULL, NULL),
(2, 'Node.js', '🟢', 'Backend', 2, 1, NULL, NULL),
(3, 'Python', '🐍', 'Backend', 3, 1, NULL, NULL),
(4, 'PHP', '🐘', 'Backend', 4, 1, NULL, NULL),
(5, 'Laravel', '⚡', 'Backend', 5, 1, NULL, NULL),
(6, 'MySQL', '🗄️', 'Database', 6, 1, NULL, NULL),
(7, 'MongoDB', '🍃', 'Database', 7, 1, NULL, NULL),
(8, 'AWS', '☁️', 'DevOps', 8, 1, NULL, NULL),
(9, 'Docker', '🐳', 'DevOps', 9, 1, NULL, NULL),
(10, 'Kubernetes', '⎈', 'DevOps', 10, 1, NULL, NULL),
(11, 'GraphQL', '◉', 'API', 11, 1, NULL, NULL),
(12, 'TypeScript', '🔷', 'Frontend', 12, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `client_name` varchar(100) NOT NULL,
  `testimonial_text` text NOT NULL,
  `rating` int(11) DEFAULT 5,
  `order_number` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `is_approved` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `client_name`, `testimonial_text`, `rating`, `order_number`, `is_active`, `is_approved`, `created_at`, `updated_at`) VALUES
(1, 'Sarah Johnson', 'TopTechhhh  transformed our business with their innovative IT solutions. Their team\'s expertise and dedication are unmatched. They delivered beyond our expectations!', 5, 1, 1, 1, '2026-03-10 10:04:14', '2026-04-14 20:29:33'),
(2, 'Michael Chen', 'The best decision we made was partnering with TopTech. Their cloud solutions increased our efficiency by 200%. Highly recommended!', 5, 2, 1, 1, '2026-03-10 10:04:14', '2026-04-15 07:35:09'),
(3, 'Priya Patel', 'Exceptional service! TopTech\'s team understood our requirements perfectly and delivered a robust solution that scaled with our growth.', 5, 3, 1, 1, '2026-03-10 10:04:14', '2026-04-18 08:41:29'),
(4, 'David Williams', 'Their cybersecurity expertise saved us from potential threats. Professional, responsive, and technically brilliant team!', 5, 4, 1, 1, '2026-03-10 10:04:14', '2026-04-15 10:09:09'),
(5, 'ahmed', 'sdaasdasasdasdas', 5, 0, 1, 0, '2026-04-14 15:27:08', '2026-04-18 10:43:29'),
(7, 'vcdf', 'sdasdasdasdfhbvasdhhjasdbhdv fcbhjvdshfjvdsv f', 5, 5, 1, 1, '2026-04-17 07:51:45', '2026-04-18 08:41:46'),
(8, 'vfdasfadas', 'asdghasgdhjgasdhbvgashjdvghasgdyughdvhasvdhjvgashjdvhjasvdhuagsdvasdhjbvhjasbdg', 5, 0, 1, 0, '2026-04-18 09:00:18', '2026-04-18 09:00:18');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','editor') DEFAULT 'editor',
  `avatar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `avatar`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'xahmedmalik30600@gmail.com', '$2y$12$38aH5D3cNuDKPUmyo1fT9uXNEmxQjkH.zeBBl1h1.tHXb3RIc6cUe', 'admin', NULL, '2026-03-10 09:59:28', '2026-04-18 08:44:40');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_2`
--
ALTER TABLE `about_2`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_3_main`
--
ALTER TABLE `about_3_main`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_4_principles`
--
ALTER TABLE `about_4_principles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_header`
--
ALTER TABLE `about_header`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog_features`
--
ALTER TABLE `blog_features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog_header`
--
ALTER TABLE `blog_header`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `company_info`
--
ALTER TABLE `company_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_header`
--
ALTER TABLE `contact_header`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cta_section`
--
ALTER TABLE `cta_section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faq_images`
--
ALTER TABLE `faq_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hero_section`
--
ALTER TABLE `hero_section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_blog`
--
ALTER TABLE `main_blog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_reset` (`user_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `plan_purchases`
--
ALTER TABLE `plan_purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plan_id` (`plan_id`);

--
-- Indexes for table `portfolio`
--
ALTER TABLE `portfolio`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_projects`
--
ALTER TABLE `portfolio_projects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_settings`
--
ALTER TABLE `portfolio_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_technologies`
--
ALTER TABLE `portfolio_technologies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `portfolio_id` (`portfolio_id`);

--
-- Indexes for table `pricing_features`
--
ALTER TABLE `pricing_features`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plan_id` (`plan_id`);

--
-- Indexes for table `pricing_plans`
--
ALTER TABLE `pricing_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `process_steps`
--
ALTER TABLE `process_steps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_3`
--
ALTER TABLE `service_3`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_features`
--
ALTER TABLE `service_features`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `service_header`
--
ALTER TABLE `service_header`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `statistics`
--
ALTER TABLE `statistics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `technologies`
--
ALTER TABLE `technologies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_2`
--
ALTER TABLE `about_2`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `about_3_main`
--
ALTER TABLE `about_3_main`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `about_4_principles`
--
ALTER TABLE `about_4_principles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_header`
--
ALTER TABLE `about_header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `blog_features`
--
ALTER TABLE `blog_features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `blog_header`
--
ALTER TABLE `blog_header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_info`
--
ALTER TABLE `company_info`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_header`
--
ALTER TABLE `contact_header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cta_section`
--
ALTER TABLE `cta_section`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `faq_images`
--
ALTER TABLE `faq_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `features`
--
ALTER TABLE `features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `hero_section`
--
ALTER TABLE `hero_section`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `main_blog`
--
ALTER TABLE `main_blog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plan_purchases`
--
ALTER TABLE `plan_purchases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `portfolio`
--
ALTER TABLE `portfolio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `portfolio_projects`
--
ALTER TABLE `portfolio_projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `portfolio_settings`
--
ALTER TABLE `portfolio_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `portfolio_technologies`
--
ALTER TABLE `portfolio_technologies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `pricing_features`
--
ALTER TABLE `pricing_features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `pricing_plans`
--
ALTER TABLE `pricing_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `process_steps`
--
ALTER TABLE `process_steps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `service_3`
--
ALTER TABLE `service_3`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `service_features`
--
ALTER TABLE `service_features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `service_header`
--
ALTER TABLE `service_header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `statistics`
--
ALTER TABLE `statistics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `team_members`
--
ALTER TABLE `team_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `technologies`
--
ALTER TABLE `technologies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `portfolio_technologies`
--
ALTER TABLE `portfolio_technologies`
  ADD CONSTRAINT `portfolio_technologies_ibfk_1` FOREIGN KEY (`portfolio_id`) REFERENCES `portfolio` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pricing_features`
--
ALTER TABLE `pricing_features`
  ADD CONSTRAINT `pricing_features_ibfk_1` FOREIGN KEY (`plan_id`) REFERENCES `pricing_plans` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `service_features`
--
ALTER TABLE `service_features`
  ADD CONSTRAINT `service_features_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
