-- phpMyAdmin SQL Dump
-- version 5.0.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 16, 2026 at 01:52 PM
-- Server version: 10.4.14-MariaDB
-- PHP Version: 7.4.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nmc_subsidy`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('super','monitor') DEFAULT 'monitor'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `full_name`, `email`, `role`) VALUES
(3, 'admin', '$2y$10$0iC66CI35mMFwKmkFAa9p.niK1..739YD7JNHkvnfC3ItmD20m/nu', 'System Administrator', 'admin@nmc.co.sz', ''),
(4, 'tempadmin', '$2y$10$Ppqclrk65UnFSkSq2rFePOTxw9z.e8m91jgITsjn5QLnKISxp7lS.', 'Temporary Admin', 'tempadmin@example.com', '');

-- --------------------------------------------------------

--
-- Table structure for table `agro_dealers`
--

CREATE TABLE `agro_dealers` (
  `id` int(11) NOT NULL,
  `dealer_name` varchar(100) NOT NULL,
  `license_number` varchar(50) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `physical_address` text DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `registered_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `agro_dealers`
--

INSERT INTO `agro_dealers` (`id`, `dealer_name`, `license_number`, `phone`, `email`, `physical_address`, `password`, `status`, `registered_at`) VALUES
(1, 'Mbabane Agro Supplies', 'DL00123', '+268 2404 1234', NULL, 'Mbabane Industrial Site', '$2y$10$pxmyn2ee4/DfBRUCuSlt9eXf4JoIRDRLjK0BvRS7rhCxHt7yMauB6', 'active', '2026-04-24 21:15:59'),
(4, 'Mbabane Buildit', 'DL00111', '+26834024290', '', 'Mbabane', '$2y$10$pxmyn2ee4/DfBRUCuSlt9eXf4JoIRDRLjK0BvRS7rhCxHt7yMauB6', 'active', '2026-04-27 18:54:15'),
(5, 'Buycash', 'DL00112', '34021010', '', 'piggs peak', '$2y$10$pxmyn2ee4/DfBRUCuSlt9eXf4JoIRDRLjK0BvRS7rhCxHt7yMauB6', 'active', '2026-04-27 18:55:26'),
(6, 'BuyCash hardware', 'DL00113', '0000000', 'piggspeakbc@gmail.com', 'piggs peak', '$2y$10$pxmyn2ee4/DfBRUCuSlt9eXf4JoIRDRLjK0BvRS7rhCxHt7yMauB6', 'active', '2026-05-04 10:18:03');

-- --------------------------------------------------------

--
-- Table structure for table `applications`
--

CREATE TABLE `applications` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `crop` enum('maize','beans','sorghum') DEFAULT NULL,
  `zone_id` int(11) DEFAULT NULL,
  `input_package_id` int(11) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `rejection_reason` text DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `auto_checked_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `applications`
--

INSERT INTO `applications` (`id`, `farmer_id`, `crop`, `zone_id`, `input_package_id`, `status`, `rejection_reason`, `approved_at`, `auto_checked_at`) VALUES
(1, 1, 'maize', 2, 1, 'approved', NULL, '2024-01-15 10:30:00', '2024-01-15 10:30:00'),
(2, 2, 'maize', 1, 1, 'rejected', 'Monthly income exceeds E12,000', NULL, '2024-01-16 09:15:00'),
(3, 3, 'sorghum', 3, 3, 'approved', NULL, '2024-01-17 14:20:00', '2024-01-17 14:20:00'),
(4, 4, 'maize', NULL, 1, 'rejected', 'Soil test results not uploaded, Selected crop not suitable for your agro-ecological zone', NULL, '2026-04-27 15:40:19'),
(5, 5, 'beans', NULL, 2, 'rejected', 'Soil test results not uploaded, Selected crop not suitable for your agro-ecological zone', NULL, '2026-04-27 18:10:58'),
(6, 6, 'maize', NULL, 1, 'rejected', 'Soil test results not uploaded, Selected crop not suitable for your agro-ecological zone', NULL, '2026-04-27 19:10:22'),
(7, 9, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-05-27 16:09:39'),
(8, 10, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-05-27 16:22:02'),
(9, 11, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-05-28 11:16:36'),
(10, 8, '', 1, NULL, 'rejected', 'Selected crop not suitable for your agro-ecological zone', NULL, '2026-05-28 12:06:25'),
(11, 12, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-05-29 08:49:06'),
(13, 14, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-06-02 09:40:21'),
(14, 15, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-06-02 11:02:51'),
(15, 16, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-06-07 18:13:08'),
(16, 17, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-06-07 18:15:00'),
(17, 18, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-06-07 18:15:55'),
(19, 20, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-06-09 17:24:02'),
(20, 21, 'maize', 1, NULL, 'approved', NULL, NULL, '2026-06-24 11:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Syngenta', 'Global agricultural company', '2026-04-28 12:54:12'),
(2, 'BASF', 'Chemical company', '2026-04-28 12:54:12'),
(3, 'Bayer', 'Agricultural products', '2026-04-28 12:54:12'),
(4, 'Monsanto', 'Seed and chemical company', '2026-04-28 12:54:12'),
(5, 'Yara', 'Fertilizer company', '2026-04-28 12:54:12'),
(6, 'Corteva', 'Agricultural science', '2026-04-28 12:54:12'),
(7, 'FMC', 'Chemical solutions', '2026-04-28 12:54:12'),
(8, 'UPL', 'Agro solutions', '2026-04-28 12:54:12'),
(9, 'Local Brands', 'Eswatini local products', '2026-04-28 12:54:12'),
(10, 'Generic', 'Unbranded products', '2026-04-28 12:54:12'),
(11, 'Famers choice', NULL, '2026-05-22 12:56:11'),
(12, 'Kynoch', NULL, '2026-07-07 19:27:45');

-- --------------------------------------------------------

--
-- Table structure for table `collections`
--

CREATE TABLE `collections` (
  `id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `dealer_id` int(11) DEFAULT NULL,
  `collection_code` varchar(50) DEFAULT NULL,
  `collected_at` timestamp NULL DEFAULT NULL,
  `status` enum('pending','collected') DEFAULT 'pending',
  `verified_by_dealer` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `collections`
--

INSERT INTO `collections` (`id`, `application_id`, `farmer_id`, `dealer_id`, `collection_code`, `collected_at`, `status`, `verified_by_dealer`, `notes`, `order_id`) VALUES
(6, 6, 7, 1, 'COL-69F20D718B7B5', NULL, 'pending', NULL, NULL, NULL),
(7, 5, 7, 1, 'COL-69F20D775A379', NULL, 'pending', NULL, NULL, NULL),
(8, 4, 7, 1, 'COL-69F20D8AC16DB', NULL, 'pending', NULL, NULL, NULL),
(9, 3, 7, 1, 'COL-69F20D91D7B32', NULL, 'pending', NULL, NULL, NULL),
(10, 2, 7, 1, 'COL-69F20D9765C85', NULL, 'pending', NULL, NULL, NULL),
(11, 1, 7, 1, 'COL-69F20D9BB6D87', NULL, 'pending', NULL, NULL, NULL),
(15, 13, 14, NULL, 'NMC2026000013', NULL, 'pending', NULL, NULL, NULL),
(16, 1, 1, NULL, 'NMC2026000001', NULL, 'pending', NULL, NULL, NULL),
(17, 3, 3, NULL, 'NMC2026000003', NULL, 'pending', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `dealer_assignments`
--

CREATE TABLE `dealer_assignments` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `dealer_id` int(11) NOT NULL,
  `assigned_by` int(11) DEFAULT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dealer_assignments`
--

INSERT INTO `dealer_assignments` (`id`, `farmer_id`, `dealer_id`, `assigned_by`, `assigned_at`) VALUES
(1, 1, 1, 1, '2024-01-21 09:00:00'),
(3, 3, 4, 3, '2026-04-28 11:42:55'),
(5, 7, 1, 3, '2026-04-29 14:15:27');

-- --------------------------------------------------------

--
-- Table structure for table `dealer_color_preferences`
--

CREATE TABLE `dealer_color_preferences` (
  `dealer_id` int(11) NOT NULL,
  `primary_color` varchar(7) NOT NULL DEFAULT '#38a169',
  `accent_color` varchar(7) NOT NULL DEFAULT '#d4a017',
  `background_color` varchar(7) NOT NULL DEFAULT '#f5f5f5'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dealer_color_preferences`
--

INSERT INTO `dealer_color_preferences` (`dealer_id`, `primary_color`, `accent_color`, `background_color`) VALUES
(4, '#012d15', '#323e9a', '#390414');

-- --------------------------------------------------------

--
-- Table structure for table `dealer_inventory`
--

CREATE TABLE `dealer_inventory` (
  `id` int(11) NOT NULL,
  `dealer_id` int(11) NOT NULL,
  `input_package_id` int(11) NOT NULL,
  `quantity_available` int(11) DEFAULT 0,
  `quantity_reserved` int(11) DEFAULT 0,
  `unit_price` decimal(10,2) DEFAULT 0.00,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dealer_inventory`
--

INSERT INTO `dealer_inventory` (`id`, `dealer_id`, `input_package_id`, `quantity_available`, `quantity_reserved`, `unit_price`, `last_updated`) VALUES
(1, 1, 1, 50, 0, '500.00', '2026-05-05 15:45:01'),
(2, 1, 2, 30, 0, '350.00', '2026-05-05 15:45:01'),
(3, 1, 3, 40, 0, '450.00', '2026-05-05 15:45:01'),
(10, 5, 1, 5555, 0, '12000.00', '2026-05-05 15:52:45');

-- --------------------------------------------------------

--
-- Table structure for table `dealer_stock`
--

CREATE TABLE `dealer_stock` (
  `id` int(11) NOT NULL,
  `dealer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity_available` decimal(10,2) NOT NULL DEFAULT 0.00,
  `unit_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `min_stock_level` decimal(10,2) DEFAULT 10.00,
  `last_restocked` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dealer_stock`
--

INSERT INTO `dealer_stock` (`id`, `dealer_id`, `product_id`, `quantity_available`, `unit_price`, `min_stock_level`, `last_restocked`, `created_at`, `updated_at`) VALUES
(1, 5, 19, '1000.00', '600.00', '200.00', '2026-05-04 09:15:10', '2026-05-04 09:15:10', '2026-05-22 13:13:54'),
(4, 5, 92, '900.00', '500.00', '100.00', '2026-05-04 09:22:50', '2026-05-04 09:22:50', '2026-05-04 09:22:50'),
(5, 5, 100, '3400.00', '300.00', '80.00', '2026-05-04 09:23:17', '2026-05-04 09:23:17', '2026-06-11 09:15:35'),
(6, 5, 41, '50.00', '50.00', '10.00', '2026-05-04 12:17:48', '2026-05-04 12:17:48', '2026-05-04 12:17:48'),
(7, 4, 5, '800.00', '300.00', '10.00', '2026-05-22 12:30:03', '2026-05-22 12:30:03', '2026-05-22 12:30:30'),
(8, 4, 6, '70.00', '40.00', '10.00', '2026-05-22 12:31:15', '2026-05-22 12:31:15', '2026-05-22 12:31:15'),
(9, 4, 109, '80.00', '400.00', '10.00', '2026-05-22 12:56:35', '2026-05-22 12:56:35', '2026-05-22 12:56:35'),
(10, 5, 109, '60.00', '500.00', '10.00', '2026-06-06 11:53:54', '2026-06-06 11:53:54', '2026-06-06 11:53:54'),
(11, 5, 51, '50.00', '300.00', '10.00', '2026-06-06 11:56:57', '2026-06-06 11:56:57', '2026-06-06 11:56:57'),
(12, 4, 46, '68.00', '80.00', '10.00', '2026-06-09 10:33:14', '2026-06-09 10:33:14', '2026-06-09 10:33:14'),
(13, 4, 15, '56.00', '500.00', '10.00', '2026-06-09 10:34:25', '2026-06-09 10:34:25', '2026-06-09 10:34:25'),
(14, 6, 109, '80.00', '400.00', '10.00', '2026-06-10 20:26:34', '2026-06-10 20:26:34', '2026-06-10 20:26:34'),
(15, 6, 6, '80.00', '300.00', '10.00', '2026-06-10 20:27:01', '2026-06-10 20:27:01', '2026-06-10 20:27:01'),
(16, 6, 15, '80.00', '250.00', '10.00', '2026-06-10 20:27:39', '2026-06-10 20:27:39', '2026-06-10 20:27:39'),
(17, 6, 92, '80.00', '400.00', '10.00', '2026-06-10 20:28:34', '2026-06-10 20:28:34', '2026-06-10 20:28:34'),
(18, 1, 109, '80.00', '500.00', '10.00', '2026-06-10 20:33:37', '2026-06-10 20:33:37', '2026-06-10 20:33:37'),
(19, 1, 98, '80.00', '300.00', '10.00', '2026-06-10 20:34:02', '2026-06-10 20:34:02', '2026-06-10 20:34:02'),
(20, 1, 15, '80.00', '300.00', '10.00', '2026-06-10 20:34:29', '2026-06-10 20:34:29', '2026-06-10 20:34:29'),
(21, 1, 24, '89.00', '300.00', '10.00', '2026-06-10 21:00:11', '2026-06-10 21:00:11', '2026-06-10 21:00:11'),
(22, 4, 26, '70.00', '300.00', '10.00', '2026-06-10 21:01:52', '2026-06-10 21:01:52', '2026-06-10 21:01:52'),
(23, 5, 30, '50.00', '300.00', '10.00', '2026-06-11 07:53:36', '2026-06-11 07:53:36', '2026-06-11 07:53:36'),
(24, 5, 110, '56.00', '400.00', '10.00', '2026-07-07 19:26:01', '2026-07-07 19:26:01', '2026-07-07 19:27:45'),
(25, 5, 111, '70.00', '600.00', '10.00', '2026-07-07 19:37:19', '2026-07-07 19:37:19', '2026-07-07 20:01:37'),
(26, 6, 112, '70.00', '600.00', '10.00', '2026-07-07 20:26:28', '2026-07-07 20:26:28', '2026-07-07 20:26:28'),
(27, 6, 110, '70.00', '500.00', '10.00', '2026-07-07 20:27:23', '2026-07-07 20:27:23', '2026-07-07 20:27:23');

-- --------------------------------------------------------

--
-- Table structure for table `eligibility_requirements`
--

CREATE TABLE `eligibility_requirements` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `rule_type` varchar(50) NOT NULL,
  `threshold_value` decimal(10,2) DEFAULT NULL,
  `comparison_operator` varchar(10) NOT NULL,
  `error_message` text NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `eligibility_requirements`
--

INSERT INTO `eligibility_requirements` (`id`, `name`, `description`, `rule_type`, `threshold_value`, `comparison_operator`, `error_message`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Maximum Land Size', 'Farmers must not have more than 1 hectare of land', 'land_size', '1.00', '>', '0', 1, '2026-04-27 19:15:59', '2026-04-27 19:15:59'),
(2, 'Maximum Monthly Income', 'Monthly income must be less than E12,000', 'income', '12000.00', '>=', '0', 1, '2026-04-27 19:15:59', '2026-04-27 19:15:59'),
(3, 'Maximum Years in Program', 'Farmers can participate for maximum 3 years', 'years_in_program', '3.00', '>=', '0', 1, '2026-04-27 19:15:59', '2026-04-27 19:15:59'),
(6, 'Family Member Duplicate', 'No family member should already be registered', 'family_duplicate', NULL, 'required', '0', 1, '2026-04-27 19:15:59', '2026-04-27 19:15:59'),
(7, 'Other Government Programs', 'Should not be benefiting from other government programs', 'government_program', NULL, 'required', '0', 1, '2026-04-27 19:15:59', '2026-04-27 19:15:59');

-- --------------------------------------------------------

--
-- Table structure for table `farmers`
--

CREATE TABLE `farmers` (
  `id` int(11) NOT NULL,
  `national_id` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `password` varchar(255) NOT NULL,
  `land_size` decimal(5,2) DEFAULT NULL,
  `monthly_income` decimal(10,2) DEFAULT NULL,
  `soil_test_path` varchar(255) DEFAULT NULL,
  `family_id` varchar(50) DEFAULT NULL,
  `years_in_program` int(11) DEFAULT 0,
  `zone_id` int(11) DEFAULT NULL,
  `registered_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `region` varchar(50) NOT NULL,
  `inkhandla` varchar(100) NOT NULL,
  `chiefdom` varchar(100) NOT NULL,
  `rda` varchar(100) DEFAULT NULL,
  `location` text NOT NULL,
  `subsidy_package` varchar(200) NOT NULL,
  `soil_test_available` tinyint(1) NOT NULL DEFAULT 0,
  `income_status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `farmers`
--

INSERT INTO `farmers` (`id`, `national_id`, `name`, `phone`, `password`, `land_size`, `monthly_income`, `soil_test_path`, `family_id`, `years_in_program`, `zone_id`, `registered_at`, `region`, `inkhandla`, `chiefdom`, `rda`, `location`, `subsidy_package`, `soil_test_available`, `income_status`) VALUES
(1, '85041561001785', 'John Dlamini', '+268 7600 1234', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.75', '5000.00', NULL, 'FAM001', 0, 2, '2026-04-24 21:15:59', '', '', '', NULL, '', 'maize,beans', 0, ''),
(2, '9001011234567', 'Mary Mabuza', '+26876115678', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '1.20', '15000.00', 'sample_soil_test2.pdf', 'FAM002', 0, 1, '2026-04-24 21:16:39', '', '', '', NULL, '', 'sorghum', 0, ''),
(3, '8805152233445', 'Sipho Nkosi', '+26876229876', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', '3000.00', 'sample_soil_test3.pdf', 'FAM003', 2, 3, '2026-04-24 21:16:39', '', '', '', NULL, '', 'maize,beans,sorghum', 0, ''),
(4, '0011097100488', 'lungelo', '78266780', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', NULL, '', '', 0, NULL, '2026-04-27 15:39:05', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', '0', 'maize', 1, 'unemployed'),
(5, '0111097100488', 'Sizwe Sgudla', '79738182', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '1.00', NULL, '', NULL, 0, NULL, '2026-04-27 18:10:20', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', '0', '0', 1, 'unemployed'),
(6, '0211097100488', 'phatho', '24021010', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', NULL, '', NULL, 0, NULL, '2026-04-27 19:09:50', 'Lubombo', 'Siteki', 'siteki', 'siteki', '0', '0', 1, 'employed'),
(7, '0311097100488', 'Ayanda', '1011123', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', NULL, '', NULL, 0, NULL, '2026-04-28 09:54:24', 'Manzini', 'Ntondozi', 'Ntondozi', 'Malkerns', '0', 'maize,beans,sorghum', 1, 'unemployed'),
(8, '0611097100488', 'KHUMZA', '4444', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '1.00', NULL, '', '', 0, NULL, '2026-05-05 14:30:45', 'Shiselweni', 'hlatsi', 'hlatsi', 'hlatsi', '0', 'maize', 1, 'employed'),
(9, '9911097100488', 'Takhona', '79021336', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', NULL, '', '', 0, NULL, '2026-05-08 10:48:42', 'Lubombo', 'Simunye', 'Simunye', 'Simunye', '0', 'maize', 1, 'unemployed'),
(10, '5511097100488', 'phathokuhle', '78266780', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', '0.00', '', '', 0, NULL, '2026-05-27 16:22:02', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', '0', 'maize', 1, 'unemployed'),
(11, '8811097100488', 'Sibonisi', '77777777', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', '0.00', '', '', 0, NULL, '2026-05-28 11:16:36', 'Manzini', 'Manzini', 'Mbadlane', 'mbadlane', '0', 'maize', 1, 'unemployed'),
(12, '5613370001212', 'Msimisi Dlamini', '78266780', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '1.00', '0.00', '', NULL, 0, NULL, '2026-05-29 08:49:05', 'Hhohho', 'Pigg\\\'s peak', 'piggs peak', 'piggspeak', '0', '0', 1, 'unemployed'),
(14, '0611097100489', 'Shibas', '11122', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', '0.00', '', NULL, 0, NULL, '2026-06-02 09:40:21', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', '0', '0', 1, 'unemployed'),
(15, '00110971004889', 'Nkambule', '78987', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '0.50', '0.00', '', '', 0, NULL, '2026-06-02 11:02:50', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', '0', 'maize', 1, 'employed'),
(16, '0011097100481', 'Sphamandla Dlamini', '78266780', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '1.00', '0.00', '', NULL, 0, NULL, '2026-06-07 18:13:08', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', 'Nkomazi', 'maize', 1, 'unemployed'),
(17, '0011097100482', 'Musa Dlamini', '78266780', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '1.00', '0.00', '', NULL, 0, NULL, '2026-06-07 18:15:00', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', 'Nkomazi', 'maize', 1, 'unemployed'),
(18, '0011097100483', 'Fana Lushaba', '78266780', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '1.00', '0.00', '', NULL, 0, NULL, '2026-06-07 18:15:55', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', 'Nkomazi', 'maize', 1, 'unemployed'),
(20, '0011097100484', 'Mphumelelo Mnisi', '78266780', '$2y$10$to4veXxMAcR5NQvRc6.WdOjaW8BA4N3ZslLwCgvm0kTMNqM.dEyEG', '1.00', '0.00', '', NULL, 0, NULL, '2026-06-09 17:24:02', 'Lubombo', 'siteki', 'siteki', 'siteki', 'siteki', 'maize', 1, 'unemployed'),
(21, '0511097100488', 'Scelo', '78266780', '$2y$10$B9xtLB10BIkb2.bJIQtosOy8EAi8jwnYnHC94gz7Pv7N0xqw0EG8W', '1.00', '0.00', '', NULL, 0, NULL, '2026-06-24 11:09:31', 'Hhohho', 'Nkhaba', 'Ekuvinjelweni', 'piggspeak', 'Nkomazi', 'maize', 1, 'unemployed');

-- --------------------------------------------------------

--
-- Table structure for table `farmer_cart`
--

CREATE TABLE `farmer_cart` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `dealer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `farmer_claims`
--

CREATE TABLE `farmer_claims` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `farmer_package_id` int(11) NOT NULL,
  `dealer_id` int(11) NOT NULL,
  `fertilizer_37_qty` int(11) DEFAULT 0,
  `lan_qty` int(11) DEFAULT 0,
  `seeds_qty` int(11) DEFAULT 0,
  `herbicide_selected` varchar(100) DEFAULT NULL,
  `pesticide_selected` varchar(100) DEFAULT NULL,
  `status` enum('pending','claimed','verified') DEFAULT 'pending',
  `claimed_at` timestamp NULL DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `verification_code` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `farmer_claims`
--

INSERT INTO `farmer_claims` (`id`, `farmer_id`, `farmer_package_id`, `dealer_id`, `fertilizer_37_qty`, `lan_qty`, `seeds_qty`, `herbicide_selected`, `pesticide_selected`, `status`, `claimed_at`, `verified_at`, `verification_code`, `created_at`) VALUES
(1, 14, 11, 4, 6, 4, 25, 'Paraquat', 'Chlorpyrifos', 'verified', '2026-06-02 10:40:55', '2026-06-07 17:59:19', 'CLM-20260602124055-A0448F', '2026-06-02 10:40:55'),
(2, 20, 19, 1, 3, 2, 13, 'Paraquat', 'Cypermethrin', 'verified', '2026-06-10 17:43:48', '2026-06-10 20:33:04', 'CLM-20260610194348-6722BA', '2026-06-10 17:43:48'),
(3, 18, 15, 5, 3, 2, 13, 'Glyphosate', 'Chlorpyrifos', 'verified', '2026-06-11 11:04:21', '2026-06-11 11:06:30', 'CLM-20260611130421-472C6F', '2026-06-11 11:04:21');

-- --------------------------------------------------------

--
-- Table structure for table `farmer_orders`
--

CREATE TABLE `farmer_orders` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `dealer_id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `order_number` varchar(50) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending_payment','paid','claimed','completed') DEFAULT 'pending_payment',
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_reference` varchar(100) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `claimed_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `farmer_packages`
--

CREATE TABLE `farmer_packages` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `crop` enum('maize','beans','sorghum') NOT NULL,
  `input_package_id` int(11) NOT NULL,
  `application_id` int(11) DEFAULT NULL,
  `fertilizer_37_entitled` varchar(50) DEFAULT NULL,
  `lan_entitled` varchar(50) DEFAULT NULL,
  `seeds_entitled` varchar(50) DEFAULT NULL,
  `herbicide_choice_entitled` varchar(100) DEFAULT NULL,
  `pesticide_choice_entitled` varchar(100) DEFAULT NULL,
  `fertilizer_37_claimed` varchar(50) DEFAULT '0 x 0kg',
  `lan_claimed` varchar(50) DEFAULT '0 x 0kg',
  `seeds_claimed` varchar(50) DEFAULT '0 x 0kg',
  `herbicide_claimed` varchar(100) DEFAULT 'None',
  `pesticide_claimed` varchar(100) DEFAULT 'None',
  `status` enum('not_started','payment_pending','payment_verified','in_progress','completed') DEFAULT 'not_started',
  `payment_verified_at` timestamp NULL DEFAULT NULL,
  `fully_claimed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `farmer_committed_amount` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `farmer_packages`
--

INSERT INTO `farmer_packages` (`id`, `farmer_id`, `crop`, `input_package_id`, `application_id`, `fertilizer_37_entitled`, `lan_entitled`, `seeds_entitled`, `herbicide_choice_entitled`, `pesticide_choice_entitled`, `fertilizer_37_claimed`, `lan_claimed`, `seeds_claimed`, `herbicide_claimed`, `pesticide_claimed`, `status`, `payment_verified_at`, `fully_claimed_at`, `created_at`, `updated_at`, `farmer_committed_amount`) VALUES
(1, 9, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-05-20 14:46:35', '2026-05-20 14:46:35', '0.00'),
(2, 9, 'beans', 2, NULL, '3 x 50kg', '2 x 50kg', '70kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-05-20 14:46:52', '2026-05-20 14:46:52', '0.00'),
(3, 9, 'sorghum', 3, NULL, '2 x 50kg', '2 x 50kg', '10kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-05-20 14:47:15', '2026-05-20 14:47:15', '0.00'),
(4, 4, 'maize', 1, NULL, '3 x 50kg', '2 x 50kg', '13', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-05-20 17:29:59', '2026-06-10 14:31:37', '3000.00'),
(5, 4, 'sorghum', 3, NULL, '2 x 50kg', '2 x 50kg', '10kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-05-20 17:30:41', '2026-05-20 17:30:41', '0.00'),
(6, 10, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-05-27 16:22:02', '2026-05-27 16:22:02', '0.00'),
(7, 11, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-05-28 11:16:36', '2026-05-28 11:16:36', '0.00'),
(8, 12, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-05-29 08:49:05', '2026-05-29 08:49:05', '0.00'),
(9, 8, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-06-02 09:31:36', '2026-06-02 09:31:36', '0.00'),
(11, 14, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '6 x 50kg', '4 x 50kg', '25kg', 'Paraquat', 'Chlorpyrifos', 'completed', NULL, '2026-06-02 10:40:55', '2026-06-02 09:40:21', '2026-06-02 10:40:55', '0.00'),
(12, 15, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-06-02 11:02:50', '2026-06-02 11:02:50', '0.00'),
(13, 16, 'maize', 1, NULL, '3 x 50kg', '2 x 50kg', '13', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-06-07 18:13:08', '2026-06-09 12:09:55', '3000.00'),
(14, 17, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-06-07 18:15:00', '2026-06-07 18:15:00', '0.00'),
(15, 18, 'maize', 1, NULL, '3 x 50kg', '2 x 50kg', '13', 'Any choice', 'Any choice', '3 x 50kg', '2 x 50kg', '13kg', 'Glyphosate', 'Chlorpyrifos', 'not_started', NULL, '2026-06-11 11:04:21', '2026-06-07 18:15:55', '2026-06-11 11:04:39', '3000.00'),
(19, 20, 'maize', 1, NULL, '3 x 50kg', '2 x 50kg', '13', 'Any choice', 'Any choice', '3 x 50kg', '2 x 50kg', '13kg', 'Paraquat', 'Cypermethrin', 'not_started', NULL, '2026-06-10 17:43:48', '2026-06-09 17:24:02', '2026-06-10 17:45:45', '3000.00'),
(20, 1, 'maize', 1, NULL, '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-06-10 20:04:38', '2026-06-10 20:04:38', '0.00'),
(21, 21, 'maize', 1, NULL, '3 x 50kg', '2 x 50kg', '13', 'Any choice', 'Any choice', '0 x 0kg', '0 x 0kg', '0 x 0kg', 'None', 'None', 'not_started', NULL, NULL, '2026-06-24 11:09:31', '2026-06-24 11:48:37', '3000.00');

-- --------------------------------------------------------

--
-- Table structure for table `farmer_payments`
--

CREATE TABLE `farmer_payments` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `package_ids` text NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `payment_proof_path` varchar(255) NOT NULL,
  `status` enum('pending','verified','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `farmer_payments`
--

INSERT INTO `farmer_payments` (`id`, `farmer_id`, `package_ids`, `total_price`, `payment_proof_path`, `status`, `created_at`, `updated_at`) VALUES
(1, 7, '1', '1500.00', '../uploads/payments/1777373738_Picture2.png', 'verified', '2026-04-28 10:55:38', '2026-04-29 13:54:35'),
(2, 7, '1', '1500.00', '../uploads/payments/1777374032_Picture2.png', 'verified', '2026-04-28 11:00:32', '2026-04-29 13:54:31'),
(3, 7, '1', '1500.00', '../uploads/payments/1777374836_Picture2.png', 'verified', '2026-04-28 11:13:56', '2026-04-29 13:54:25'),
(4, 7, '1', '1500.00', '../uploads/payments/1777375066_Picture2.png', 'verified', '2026-04-28 11:17:46', '2026-04-29 13:54:18'),
(5, 7, '1', '1500.00', '../uploads/payments/1777375078_Picture2.png', 'verified', '2026-04-28 11:17:58', '2026-04-29 13:53:59'),
(6, 7, '1', '1500.00', '../uploads/payments/1777375197_Picture2.png', 'verified', '2026-04-28 11:19:57', '2026-04-29 13:53:53'),
(7, 7, '1', '12000.00', '../uploads/payments/1777375260_Picture2.png', 'verified', '2026-04-28 11:21:00', '2026-04-29 13:53:47'),
(8, 7, '1', '12000.00', '../uploads/payments/1777375481_Picture2.png', 'verified', '2026-04-28 11:24:41', '2026-04-29 13:53:38'),
(9, 7, '1', '12000.00', '../uploads/payments/1777376119_Picture2.png', 'verified', '2026-04-28 11:35:19', '2026-04-29 13:53:28'),
(10, 9, '3', '12000.00', '../uploads/payments/1779288512_Picture1.png', 'verified', '2026-05-20 14:48:32', '2026-05-27 09:42:34'),
(11, 4, '3', '12000.00', '../uploads/payments/1779298331_Figure_1.png', 'verified', '2026-05-20 17:32:11', '2026-05-20 17:34:31'),
(12, 9, '2', '12000.00', '../uploads/payments/1779704821_Lungelo.png', 'pending', '2026-05-25 10:27:01', '2026-05-25 10:27:01'),
(13, 9, '2', '12000.00', '../uploads/payments/1779806315_ChatGPT Image May 26, 2026, 12_13_37 PM.png', 'verified', '2026-05-26 14:38:35', '2026-05-27 09:42:47'),
(14, 9, '2', '12000.00', '../uploads/payments/1779875068_Lungelo.png', 'pending', '2026-05-27 09:44:28', '2026-05-27 09:44:28'),
(15, 1, '1', '3000.00', '../uploads/payments/1783456332_admission letter.pdf', 'pending', '2026-07-07 20:32:12', '2026-07-07 20:32:12');

-- --------------------------------------------------------

--
-- Table structure for table `farmer_payment_amounts`
--

CREATE TABLE `farmer_payment_amounts` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `committed_amount` decimal(10,2) NOT NULL,
  `package_cost` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `farmer_payment_amounts`
--

INSERT INTO `farmer_payment_amounts` (`id`, `farmer_id`, `application_id`, `committed_amount`, `package_cost`, `created_at`, `updated_at`) VALUES
(2, 14, 13, '2000.00', '7600.00', '2026-06-02 09:56:44', '2026-06-02 09:56:44'),
(3, 15, 14, '6000.00', '7600.00', '2026-06-02 11:09:35', '2026-06-02 11:09:35'),
(4, 16, 15, '3000.00', '7600.00', '2026-06-07 18:13:28', '2026-06-07 18:13:28'),
(6, 20, 19, '3000.00', '7600.00', '2026-06-09 17:24:15', '2026-06-09 17:24:15'),
(7, 4, 4, '3000.00', '7600.00', '2026-06-10 14:31:37', '2026-06-10 14:31:37'),
(8, 18, 17, '3000.00', '7600.00', '2026-06-11 11:01:49', '2026-06-11 11:01:49'),
(9, 21, 20, '3000.00', '7600.00', '2026-06-24 11:48:37', '2026-06-24 11:48:37'),
(10, 1, 1, '6000.00', '0.00', '2026-07-07 20:30:58', '2026-07-07 20:30:58');

-- --------------------------------------------------------

--
-- Table structure for table `input_packages`
--

CREATE TABLE `input_packages` (
  `id` int(11) NOT NULL,
  `crop` enum('maize','beans','sorghum') NOT NULL,
  `fertilizer_37` varchar(50) DEFAULT NULL,
  `lan` varchar(50) DEFAULT NULL,
  `seeds` varchar(50) DEFAULT NULL,
  `herbicide_choice` varchar(100) DEFAULT NULL,
  `pesticide_choice` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `input_packages`
--

INSERT INTO `input_packages` (`id`, `crop`, `fertilizer_37`, `lan`, `seeds`, `herbicide_choice`, `pesticide_choice`, `price`) VALUES
(1, 'maize', '6 x 50kg', '4 x 50kg', '25kg', 'Any choice', 'Any choice', '12000.00'),
(2, 'beans', '3 x 50kg', '2 x 50kg', '70kg', 'Any choice', 'Any choice', '12000.00'),
(3, 'sorghum', '2 x 50kg', '2 x 50kg', '10kg', 'Any choice', 'Any choice', '12000.00');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `input_package_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) DEFAULT NULL,
  `application_id` int(11) NOT NULL,
  `payment_method` enum('bank','momo','eft') NOT NULL,
  `reference_number` varchar(100) DEFAULT NULL,
  `uploaded_at` timestamp NULL DEFAULT NULL,
  `proof_image` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `cash` decimal(10,2) DEFAULT NULL,
  `verified_by_admin` int(11) DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `status` enum('pending','verified','rejected') DEFAULT 'pending',
  `is_shortfall_payment` tinyint(1) DEFAULT 0,
  `quotation_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `farmer_id`, `application_id`, `payment_method`, `reference_number`, `uploaded_at`, `proof_image`, `amount`, `cash`, `verified_by_admin`, `verified_at`, `status`, `is_shortfall_payment`, `quotation_id`) VALUES
(1, NULL, 1, 'momo', '85041561001785 - Maize', NULL, 'payment_proof1.jpg', '500.00', NULL, 1, '2024-01-20 11:00:00', 'verified', 0, NULL),
(2, NULL, 3, 'bank', '8805152233445 - Sorghum', NULL, 'payment_proof2.jpg', '450.00', NULL, 3, '2026-04-27 15:46:32', 'verified', 0, NULL),
(11, 14, 13, 'bank', '', NULL, '1780396427_6a1eb18b5d6f9.png', '2000.00', NULL, NULL, '2026-06-02 10:33:47', 'verified', 0, NULL),
(12, 20, 19, 'bank', '', NULL, '1781113020_6a29a0bc10953.png', '3000.00', NULL, NULL, '2026-06-10 17:37:00', 'verified', 0, NULL),
(13, 18, 17, 'bank', '', NULL, '1781175815_6a2a960797fad.png', '3000.00', NULL, NULL, '2026-06-11 11:03:35', 'verified', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payment_quotations`
--

CREATE TABLE `payment_quotations` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `amount_paid` decimal(10,2) NOT NULL,
  `amount_required` decimal(10,2) NOT NULL,
  `shortfall_amount` decimal(10,2) NOT NULL,
  `quotation_status` enum('pending','accepted','rejected','paid') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `unit` varchar(50) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category_id`, `brand_id`, `description`, `unit`, `image`, `created_at`) VALUES
(1, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:11:47'),
(2, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:11:47'),
(3, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:11:47'),
(4, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:11:47'),
(5, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:11:47'),
(6, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:11:47'),
(7, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:11:53'),
(8, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:11:53'),
(9, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:11:53'),
(10, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:11:53'),
(11, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:11:53'),
(12, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:11:53'),
(13, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:00'),
(14, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:00'),
(15, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:00'),
(16, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:00'),
(17, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:00'),
(18, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:00'),
(19, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:06'),
(20, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:06'),
(21, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:06'),
(22, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:06'),
(23, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:06'),
(24, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:06'),
(25, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:13'),
(26, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:13'),
(27, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:13'),
(28, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:13'),
(29, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:13'),
(30, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:13'),
(31, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:24'),
(32, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:24'),
(33, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:24'),
(34, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:24'),
(35, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:24'),
(36, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:24'),
(37, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:30'),
(38, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:30'),
(39, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:30'),
(40, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:30'),
(41, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:30'),
(42, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:30'),
(43, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:36'),
(44, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:36'),
(45, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:36'),
(46, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:36'),
(47, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:36'),
(48, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:36'),
(49, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:42'),
(50, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:42'),
(51, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:42'),
(52, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:42'),
(53, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:42'),
(54, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:42'),
(55, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:48'),
(56, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:48'),
(57, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:48'),
(58, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:48'),
(59, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:48'),
(60, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:48'),
(61, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:12:54'),
(62, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:12:54'),
(63, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:12:54'),
(64, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:12:54'),
(65, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:12:54'),
(66, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:12:54'),
(67, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:13:00'),
(68, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:13:00'),
(69, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:13:00'),
(70, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:13:00'),
(71, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:13:00'),
(72, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:13:00'),
(73, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:13:37'),
(74, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:13:37'),
(75, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:13:37'),
(76, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:13:37'),
(77, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:13:37'),
(78, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:13:37'),
(79, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:13:48'),
(80, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:13:48'),
(81, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:13:48'),
(82, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:13:48'),
(83, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:13:48'),
(84, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:13:48'),
(85, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:14:09'),
(86, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:14:09'),
(87, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:14:09'),
(88, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:14:09'),
(89, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:14:09'),
(90, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:14:09'),
(91, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:14:16'),
(92, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:14:16'),
(93, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:14:16'),
(94, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:14:16'),
(95, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:14:16'),
(96, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:14:16'),
(97, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:14:22'),
(98, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:14:22'),
(99, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:14:22'),
(100, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:14:22'),
(101, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:14:22'),
(102, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:14:22'),
(103, 'NPK 15-15-15 Fertilizer', 2, 5, 'Balanced NPK fertilizer for general use', '50kg bag', NULL, '2026-04-28 13:14:42'),
(104, 'Roundup Ready Herbicide', 4, 1, 'Broad-spectrum herbicide for weed control', '1L bottle', NULL, '2026-04-28 13:14:42'),
(105, 'Maize Hybrid Seeds', 1, 3, 'High-yield hybrid maize variety', '5kg bag', NULL, '2026-04-28 13:14:42'),
(106, 'Bean Seeds', 1, 9, 'Improved bean variety for better yields', '2kg bag', NULL, '2026-04-28 13:14:42'),
(107, 'Fungicide Spray', 5, 2, 'Protects crops from fungal diseases', '500ml bottle', NULL, '2026-04-28 13:14:42'),
(108, 'Insecticide Dust', 3, 4, 'Controls harmful insects on crops', '1kg bag', NULL, '2026-04-28 13:14:42'),
(109, '2.3.2(22)', 2, 11, '', 'bags', NULL, '2026-05-22 12:56:11'),
(110, 'L.A.N', 2, NULL, '', 'Kg', NULL, '2026-07-07 19:26:01'),
(111, '2,3,2(37)', 2, 12, '', 'bags', NULL, '2026-07-07 19:37:19'),
(112, '2.3.2(37)', 2, 12, '', '50 kg bags', NULL, '2026-07-07 20:26:28');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `report_type` varchar(50) DEFAULT NULL,
  `report_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`report_data`)),
  `total_applications` int(11) DEFAULT NULL,
  `total_approved` int(11) DEFAULT NULL,
  `total_rejected` int(11) DEFAULT NULL,
  `total_collections` int(11) DEFAULT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `stock_categories`
--

CREATE TABLE `stock_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `stock_categories`
--

INSERT INTO `stock_categories` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Seeds', 'Agricultural seeds for planting', '2026-04-28 12:54:12'),
(2, 'Fertilizers', 'Chemical and organic fertilizers', '2026-04-28 12:54:12'),
(3, 'Pesticides', 'Chemical pest control products', '2026-04-28 12:54:12'),
(4, 'Herbicides', 'Weed control chemicals', '2026-04-28 12:54:12'),
(5, 'Fungicides', 'Fungal disease control', '2026-04-28 12:54:12'),
(6, 'Insecticides', 'Insect control chemicals', '2026-04-28 12:54:12'),
(7, 'Equipment', 'Farming tools and equipment', '2026-04-28 12:54:12');

-- --------------------------------------------------------

--
-- Table structure for table `stock_transactions`
--

CREATE TABLE `stock_transactions` (
  `id` int(11) NOT NULL,
  `dealer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `transaction_type` enum('stock_in','stock_out','sale') NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `stock_transactions`
--

INSERT INTO `stock_transactions` (`id`, `dealer_id`, `product_id`, `transaction_type`, `quantity`, `unit_price`, `reference_id`, `notes`, `created_at`) VALUES
(1, 5, 19, 'stock_in', '0.00', '600.00', NULL, 'Initial stock', '2026-05-04 09:15:10'),
(2, 5, 94, 'stock_in', '0.00', '300.00', NULL, 'Initial stock', '2026-05-04 09:15:31'),
(3, 5, 106, 'stock_in', '0.00', '300.00', NULL, 'Initial stock', '2026-05-04 09:16:17'),
(4, 5, 92, 'stock_in', '900.00', '500.00', NULL, 'Initial stock', '2026-05-04 09:22:50'),
(5, 5, 100, 'stock_in', '700.00', '1507.00', NULL, 'Initial stock', '2026-05-04 09:23:17'),
(6, 5, 41, 'stock_in', '50.00', '50.00', NULL, 'Initial stock', '2026-05-04 12:17:48'),
(7, 4, 109, 'stock_in', '80.00', '400.00', NULL, 'Initial stock', '2026-05-22 12:56:35');

-- --------------------------------------------------------

--
-- Table structure for table `zones`
--

CREATE TABLE `zones` (
  `id` int(11) NOT NULL,
  `zone_name` varchar(50) NOT NULL,
  `suitable_crops` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zones`
--

INSERT INTO `zones` (`id`, `zone_name`, `suitable_crops`) VALUES
(1, 'Highveld', 'maize,sorghum'),
(2, 'Middleveld', 'maize,beans,sorghum'),
(3, 'Lowveld', 'sorghum,beans');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `agro_dealers`
--
ALTER TABLE `agro_dealers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `license_number` (`license_number`);

--
-- Indexes for table `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `farmer_id` (`farmer_id`),
  ADD KEY `input_package_id` (`input_package_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `collection_code` (`collection_code`),
  ADD KEY `application_id` (`application_id`),
  ADD KEY `farmer_id` (`farmer_id`),
  ADD KEY `dealer_id` (`dealer_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `dealer_assignments`
--
ALTER TABLE `dealer_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `farmer_id` (`farmer_id`),
  ADD KEY `dealer_id` (`dealer_id`);

--
-- Indexes for table `dealer_color_preferences`
--
ALTER TABLE `dealer_color_preferences`
  ADD PRIMARY KEY (`dealer_id`);

--
-- Indexes for table `dealer_inventory`
--
ALTER TABLE `dealer_inventory`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_dealer_package` (`dealer_id`,`input_package_id`),
  ADD KEY `input_package_id` (`input_package_id`);

--
-- Indexes for table `dealer_stock`
--
ALTER TABLE `dealer_stock`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dealer_id` (`dealer_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `eligibility_requirements`
--
ALTER TABLE `eligibility_requirements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `farmers`
--
ALTER TABLE `farmers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `national_id` (`national_id`),
  ADD KEY `zone_id` (`zone_id`);

--
-- Indexes for table `farmer_cart`
--
ALTER TABLE `farmer_cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `farmer_id` (`farmer_id`),
  ADD KEY `dealer_id` (`dealer_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `farmer_claims`
--
ALTER TABLE `farmer_claims`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `verification_code` (`verification_code`),
  ADD KEY `farmer_package_id` (`farmer_package_id`),
  ADD KEY `dealer_id` (`dealer_id`),
  ADD KEY `idx_farmer_claims_farmer_id` (`farmer_id`),
  ADD KEY `idx_farmer_claims_verification` (`verification_code`);

--
-- Indexes for table `farmer_orders`
--
ALTER TABLE `farmer_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `farmer_id` (`farmer_id`),
  ADD KEY `dealer_id` (`dealer_id`),
  ADD KEY `application_id` (`application_id`);

--
-- Indexes for table `farmer_packages`
--
ALTER TABLE `farmer_packages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_farmer_crop` (`farmer_id`,`crop`),
  ADD KEY `input_package_id` (`input_package_id`),
  ADD KEY `application_id` (`application_id`),
  ADD KEY `idx_farmer_packages_farmer_id` (`farmer_id`),
  ADD KEY `idx_farmer_packages_status` (`status`);

--
-- Indexes for table `farmer_payments`
--
ALTER TABLE `farmer_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `farmer_id` (`farmer_id`);

--
-- Indexes for table `farmer_payment_amounts`
--
ALTER TABLE `farmer_payment_amounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `farmer_id` (`farmer_id`),
  ADD KEY `application_id` (`application_id`),
  ADD KEY `idx_farmer_payment_amounts` (`farmer_id`);

--
-- Indexes for table `input_packages`
--
ALTER TABLE `input_packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `input_package_id` (`input_package_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `application_id` (`application_id`),
  ADD KEY `idx_payments_farmer_id` (`farmer_id`),
  ADD KEY `fk_quotation` (`quotation_id`);

--
-- Indexes for table `payment_quotations`
--
ALTER TABLE `payment_quotations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `application_id` (`application_id`),
  ADD KEY `payment_id` (`payment_id`),
  ADD KEY `idx_payment_quotations` (`farmer_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `generated_by` (`generated_by`);

--
-- Indexes for table `stock_categories`
--
ALTER TABLE `stock_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dealer_id` (`dealer_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `zones`
--
ALTER TABLE `zones`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `agro_dealers`
--
ALTER TABLE `agro_dealers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `applications`
--
ALTER TABLE `applications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `collections`
--
ALTER TABLE `collections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `dealer_assignments`
--
ALTER TABLE `dealer_assignments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `dealer_inventory`
--
ALTER TABLE `dealer_inventory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `dealer_stock`
--
ALTER TABLE `dealer_stock`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `eligibility_requirements`
--
ALTER TABLE `eligibility_requirements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `farmers`
--
ALTER TABLE `farmers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `farmer_cart`
--
ALTER TABLE `farmer_cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `farmer_claims`
--
ALTER TABLE `farmer_claims`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `farmer_orders`
--
ALTER TABLE `farmer_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `farmer_packages`
--
ALTER TABLE `farmer_packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `farmer_payments`
--
ALTER TABLE `farmer_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `farmer_payment_amounts`
--
ALTER TABLE `farmer_payment_amounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `input_packages`
--
ALTER TABLE `input_packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `payment_quotations`
--
ALTER TABLE `payment_quotations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stock_categories`
--
ALTER TABLE `stock_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `zones`
--
ALTER TABLE `zones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `applications`
--
ALTER TABLE `applications`
  ADD CONSTRAINT `applications_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `applications_ibfk_2` FOREIGN KEY (`input_package_id`) REFERENCES `input_packages` (`id`);

--
-- Constraints for table `collections`
--
ALTER TABLE `collections`
  ADD CONSTRAINT `collections_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`),
  ADD CONSTRAINT `collections_ibfk_2` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `collections_ibfk_3` FOREIGN KEY (`dealer_id`) REFERENCES `agro_dealers` (`id`),
  ADD CONSTRAINT `collections_ibfk_4` FOREIGN KEY (`order_id`) REFERENCES `farmer_orders` (`id`);

--
-- Constraints for table `dealer_assignments`
--
ALTER TABLE `dealer_assignments`
  ADD CONSTRAINT `dealer_assignments_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `dealer_assignments_ibfk_2` FOREIGN KEY (`dealer_id`) REFERENCES `agro_dealers` (`id`);

--
-- Constraints for table `dealer_inventory`
--
ALTER TABLE `dealer_inventory`
  ADD CONSTRAINT `dealer_inventory_ibfk_1` FOREIGN KEY (`dealer_id`) REFERENCES `agro_dealers` (`id`),
  ADD CONSTRAINT `dealer_inventory_ibfk_2` FOREIGN KEY (`input_package_id`) REFERENCES `input_packages` (`id`);

--
-- Constraints for table `dealer_stock`
--
ALTER TABLE `dealer_stock`
  ADD CONSTRAINT `dealer_stock_ibfk_1` FOREIGN KEY (`dealer_id`) REFERENCES `agro_dealers` (`id`),
  ADD CONSTRAINT `dealer_stock_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `farmers`
--
ALTER TABLE `farmers`
  ADD CONSTRAINT `farmers_ibfk_1` FOREIGN KEY (`zone_id`) REFERENCES `zones` (`id`);

--
-- Constraints for table `farmer_cart`
--
ALTER TABLE `farmer_cart`
  ADD CONSTRAINT `farmer_cart_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `farmer_cart_ibfk_2` FOREIGN KEY (`dealer_id`) REFERENCES `agro_dealers` (`id`),
  ADD CONSTRAINT `farmer_cart_ibfk_3` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `farmer_claims`
--
ALTER TABLE `farmer_claims`
  ADD CONSTRAINT `farmer_claims_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `farmer_claims_ibfk_2` FOREIGN KEY (`farmer_package_id`) REFERENCES `farmer_packages` (`id`),
  ADD CONSTRAINT `farmer_claims_ibfk_3` FOREIGN KEY (`dealer_id`) REFERENCES `agro_dealers` (`id`);

--
-- Constraints for table `farmer_orders`
--
ALTER TABLE `farmer_orders`
  ADD CONSTRAINT `farmer_orders_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `farmer_orders_ibfk_2` FOREIGN KEY (`dealer_id`) REFERENCES `agro_dealers` (`id`),
  ADD CONSTRAINT `farmer_orders_ibfk_3` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`);

--
-- Constraints for table `farmer_packages`
--
ALTER TABLE `farmer_packages`
  ADD CONSTRAINT `farmer_packages_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `farmer_packages_ibfk_2` FOREIGN KEY (`input_package_id`) REFERENCES `input_packages` (`id`),
  ADD CONSTRAINT `farmer_packages_ibfk_3` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`);

--
-- Constraints for table `farmer_payments`
--
ALTER TABLE `farmer_payments`
  ADD CONSTRAINT `farmer_payments_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`);

--
-- Constraints for table `farmer_payment_amounts`
--
ALTER TABLE `farmer_payment_amounts`
  ADD CONSTRAINT `farmer_payment_amounts_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `farmer_payment_amounts_ibfk_2` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `farmer_orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`input_package_id`) REFERENCES `input_packages` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_quotation` FOREIGN KEY (`quotation_id`) REFERENCES `payment_quotations` (`id`),
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`),
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`);

--
-- Constraints for table `payment_quotations`
--
ALTER TABLE `payment_quotations`
  ADD CONSTRAINT `payment_quotations_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`),
  ADD CONSTRAINT `payment_quotations_ibfk_2` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`),
  ADD CONSTRAINT `payment_quotations_ibfk_3` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `stock_categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`);

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`generated_by`) REFERENCES `admins` (`id`);

--
-- Constraints for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  ADD CONSTRAINT `stock_transactions_ibfk_1` FOREIGN KEY (`dealer_id`) REFERENCES `agro_dealers` (`id`),
  ADD CONSTRAINT `stock_transactions_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
