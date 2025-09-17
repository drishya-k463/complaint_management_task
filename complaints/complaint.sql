-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jul 13, 2025 at 02:35 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `complaint`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add login_table', 7, 'add_login_table'),
(26, 'Can change login_table', 7, 'change_login_table'),
(27, 'Can delete login_table', 7, 'delete_login_table'),
(28, 'Can view login_table', 7, 'view_login_table'),
(29, 'Can add registration_table', 8, 'add_registration_table'),
(30, 'Can change registration_table', 8, 'change_registration_table'),
(31, 'Can delete registration_table', 8, 'delete_registration_table'),
(32, 'Can view registration_table', 8, 'view_registration_table'),
(33, 'Can add complaint_table', 9, 'add_complaint_table'),
(34, 'Can change complaint_table', 9, 'change_complaint_table'),
(35, 'Can delete complaint_table', 9, 'delete_complaint_table'),
(36, 'Can view complaint_table', 9, 'view_complaint_table'),
(37, 'Can add hey', 10, 'add_hey'),
(38, 'Can change hey', 10, 'change_hey'),
(39, 'Can delete hey', 10, 'delete_hey'),
(40, 'Can view hey', 10, 'view_hey');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cms_complaint_table`
--

DROP TABLE IF EXISTS `cms_complaint_table`;
CREATE TABLE IF NOT EXISTS `cms_complaint_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(100) NOT NULL,
  `complaint_type` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `assigned_to_id` bigint DEFAULT NULL,
  `created_by_id` bigint NOT NULL,
  `replied_at` datetime(6) DEFAULT NULL,
  `reply` longtext,
  PRIMARY KEY (`id`),
  KEY `cms_complaint_table_assigned_to_id_06445fc4` (`assigned_to_id`),
  KEY `cms_complaint_table_created_by_id_1f4bcf0f` (`created_by_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cms_complaint_table`
--

INSERT INTO `cms_complaint_table` (`id`, `customer_name`, `complaint_type`, `description`, `status`, `created_at`, `assigned_to_id`, `created_by_id`, `replied_at`, `reply`) VALUES
(1, 'arun', 'Other', 'some issues', 'closed', '2025-05-07 07:48:33.306893', 4, 1, NULL, 'fixed'),
(2, 'jaya', 'HR', 'hr related enquiry', 'closed', '2025-05-07 08:50:18.361142', 4, 4, NULL, 'ok'),
(3, 'fathi', 'Other', 'communication', 'closed', '2025-05-07 09:30:03.698864', 4, 1, NULL, '555'),
(6, 'hari', 'Facilities', 'SDFGTHJM', 'pending', '2025-06-04 08:31:47.425030', 5, 1, NULL, NULL),
(4, 'daya', 'Other', 'not ok', 'pending', '2025-05-07 10:30:41.444341', 2, 4, NULL, NULL),
(5, 'yadhu', 'Facilities', 'not ok', 'closed', '2025-05-07 10:31:11.781477', 4, 4, NULL, 'qwejshg');

-- --------------------------------------------------------

--
-- Table structure for table `cms_hey`
--

DROP TABLE IF EXISTS `cms_hey`;
CREATE TABLE IF NOT EXISTS `cms_hey` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `namee` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `namee` (`namee`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cms_login_table`
--

DROP TABLE IF EXISTS `cms_login_table`;
CREATE TABLE IF NOT EXISTS `cms_login_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password` varchar(30) NOT NULL,
  `usertype` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cms_login_table`
--

INSERT INTO `cms_login_table` (`id`, `username`, `password`, `usertype`) VALUES
(1, 'admin@gmail.com', 'admin123', 'admin'),
(2, 'maya@gmail.com', 'maya123', 'user'),
(5, 'jeny@gmail.com', 'jeny1234', 'user'),
(4, 'hari@gmail.com', 'hari1234', 'user'),
(6, 'diniya@gmail.com', 'dini123', 'user'),
(7, 'gouri@gmail.com', 'hari1234', 'user'),
(8, 'john@gmail.com', '12345678', 'user');

-- --------------------------------------------------------

--
-- Table structure for table `cms_registration_table`
--

DROP TABLE IF EXISTS `cms_registration_table`;
CREATE TABLE IF NOT EXISTS `cms_registration_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fname` varchar(100) DEFAULT NULL,
  `lname` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `login_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `login_id` (`login_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cms_registration_table`
--

INSERT INTO `cms_registration_table` (`id`, `fname`, `lname`, `email`, `login_id`) VALUES
(1, 'maya', '', 'maya@gmail.com', 2),
(2, 'hari', 'govind', 'hari@gmail.com', 4),
(3, 'jeny', 'john', 'jeny@gmail.com', 5),
(4, 'jenyw', 'john', 'diniya@gmail.com', 6),
(5, 'gouri', 'john', 'gouri@gmail.com', 7),
(6, 'hari', 'john', 'john@gmail.com', 8);

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'permission'),
(3, 'auth', 'group'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'cms', 'login_table'),
(8, 'cms', 'registration_table'),
(9, 'cms', 'complaint_table'),
(10, 'cms', 'hey');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-05-07 06:43:22.931103'),
(2, 'auth', '0001_initial', '2025-05-07 06:43:23.501758'),
(3, 'admin', '0001_initial', '2025-05-07 06:43:23.707096'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-05-07 06:43:23.715125'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-05-07 06:43:23.719100'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-05-07 06:43:23.788735'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-05-07 06:43:23.826217'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-05-07 06:43:23.875630'),
(9, 'auth', '0004_alter_user_username_opts', '2025-05-07 06:43:23.877390'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-05-07 06:43:23.917100'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-05-07 06:43:23.919111'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-05-07 06:43:23.928843'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-05-07 06:43:23.966621'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-05-07 06:43:24.004076'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-05-07 06:43:24.045816'),
(16, 'auth', '0011_update_proxy_permissions', '2025-05-07 06:43:24.055607'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-05-07 06:43:24.090991'),
(18, 'cms', '0001_initial', '2025-05-07 06:43:24.277405'),
(19, 'sessions', '0001_initial', '2025-05-07 06:43:24.320108'),
(20, 'cms', '0002_complaint_table_replied_at_complaint_table_reply', '2025-05-07 08:36:12.654119'),
(21, 'cms', '0003_hey', '2025-06-04 08:25:33.997977');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('e3k4z9pd7n8ztuh5u0e0jeb2in6y2z9o', 'eyJsaWQiOjR9:1uCc6x:Qz0ypUNBA52qN2vo9QoKu-POaGz7pQQZddF5SZG5-iM', '2025-05-21 10:34:47.412925'),
('kq0bzxp994h83s7obsrftkpqd9mcjku1', 'eyJsaWQiOjR9:1uMjY0:ppxzIvWftKicfIvzDxF7VjmC89ibIIGvrMoFWvgFtFY', '2025-06-18 08:32:32.458276'),
('nuwfgjre9lbo3c7h60o7obm2baq5bzkn', 'eyJsaWQiOjF9:1uaxmN:0CmtShY4lyAPck2zrbq3EkFl1T9bP-sNKjUdIg3a-AE', '2025-07-27 14:34:11.504536');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
