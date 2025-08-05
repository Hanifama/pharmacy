-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: mysql
-- Generation Time: Apr 24, 2023 at 09:47 PM
-- Server version: 8.0.30
-- PHP Version: 8.0.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `medix_v4`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity_action` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banks`
--

CREATE TABLE `banks` (
  `id` bigint UNSIGNED NOT NULL,
  `bank` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ending_date` date DEFAULT NULL,
  `balance` decimal(8,2) NOT NULL DEFAULT '0.00',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banks`
--

INSERT INTO `banks` (`id`, `bank`, `branch`, `code`, `title`, `number`, `type`, `ending_date`, `balance`, `status`, `branch_id`, `created_at`, `updated_at`) VALUES
(1, 'SONERI SECOND', 'SUPARCO', '0250', 'Account Title', '02051305322', 'New Account', '2023-04-25', '0.00', 'Active', 1, '2023-04-25 02:09:03', '2023-04-25 02:09:03');

-- --------------------------------------------------------

--
-- Table structure for table `bank_transactions`
--

CREATE TABLE `bank_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_id` int NOT NULL,
  `receipt_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `receipt_date` date NOT NULL,
  `bank_id` int NOT NULL,
  `account_id` int NOT NULL,
  `account_head` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_by` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bank_transaction_payees`
--

CREATE TABLE `bank_transaction_payees` (
  `id` bigint UNSIGNED NOT NULL,
  `bank_transaction_id` int NOT NULL,
  `profile_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `license_no` text COLLATE utf8mb4_unicode_ci,
  `email` text COLLATE utf8mb4_unicode_ci,
  `contact` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `show_1` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_name_1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_value_1` decimal(8,2) NOT NULL,
  `required_optional_1` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link1` int NOT NULL,
  `show_2` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_name_2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_value_2` decimal(8,2) NOT NULL,
  `required_optional_2` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link2` int NOT NULL,
  `show_3` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_name_3` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_value_3` decimal(8,2) NOT NULL,
  `required_optional_3` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link3` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`id`, `name`, `code`, `address`, `description`, `license_no`, `email`, `contact`, `status`, `show_1`, `tax_name_1`, `tax_value_1`, `required_optional_1`, `link1`, `show_2`, `tax_name_2`, `tax_value_2`, `required_optional_2`, `link2`, `show_3`, `tax_name_3`, `tax_value_3`, `required_optional_3`, `link3`, `created_at`, `updated_at`) VALUES
(1, 'Medix The Pharmacy Manager', '0001', '13th Street. 47 W 13th St, New York, NY 10011', '', '123456987', '', '03472394224', 'Active', 'true', 'SGST', '3.00', 'Required', 10, 'true', 'CGST', '3.00', 'Required', 9, 'false', '', '0.00', 'Optional', 5, '2023-04-25 02:00:30', '2023-04-25 02:00:30');

-- --------------------------------------------------------

--
-- Table structure for table `chart_accounts`
--

CREATE TABLE `chart_accounts` (
  `id` bigint UNSIGNED NOT NULL,
  `account_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_nature` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expense_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chart_accounts`
--

INSERT INTO `chart_accounts` (`id`, `account_code`, `account_name`, `account_nature`, `account_type`, `expense_type`, `status`, `created_at`, `updated_at`) VALUES
(1, '001', 'Salary', 'Expense', 'Current', 'Store Expense', 'Active', NULL, NULL),
(2, '002', 'Cash in hand', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(3, '003', 'Inventory', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(4, '004', 'Accounts receivable', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(5, '005', 'Accounts payable', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(6, '0006', 'Telephone Expense', 'Expense', 'Current', 'Store Expense', 'Active', NULL, NULL),
(7, '0007', 'Sales', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(8, '008', 'Cash at bank', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(9, '009', 'CSGT', 'Liability', 'Non-Current', 'None', 'Active', NULL, NULL),
(10, '010', 'SGST', 'Liability', 'Non-Current', 'None', 'Active', NULL, NULL),
(11, '011', 'IGST', 'Liability', 'Non-Current', 'None', 'Active', NULL, NULL),
(12, '0010', 'Long term marketable securities', 'Assets', 'Non-Current', 'None', 'Active', NULL, NULL),
(13, '0011', 'Land & Building', 'Assets', 'Non-Current', 'None', 'Active', NULL, NULL),
(14, '0012', 'Machinery', 'Assets', 'Non-Current', 'None', 'Active', NULL, NULL),
(15, '0013', 'Vehicles', 'Assets', 'Non-Current', 'None', 'Active', NULL, NULL),
(16, '0014', 'Office Equipment', 'Assets', 'Non-Current', 'None', 'Active', NULL, NULL),
(17, '0015', 'Office Equipment', 'Assets', 'Non-Current', 'None', 'Active', NULL, NULL),
(18, '0016', 'Intellectual property', 'Assets', 'Non-Current', 'None', 'Active', NULL, NULL),
(19, '0017', 'Copyrights', 'Assets', 'Non-Current', 'None', 'Active', NULL, NULL),
(20, '0018', 'Other long term assets', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(21, '0019', 'Cash in Transit', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(22, '0020', 'Petty Cash', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(23, '0021', 'Short term marketable securities', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(24, '0022', 'Inventory of Finished Goods', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(25, '0023', 'Inventory of Work in Progress', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(26, '0024', 'Prepaid Expenses', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(27, '0025', 'Other current assets', 'Assets', 'Current', 'None', 'Active', NULL, NULL),
(28, '0026', 'Notes payable', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(29, '0027', 'Wages and Salaries Payable', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(30, '0028', 'Employee Annual leave balance', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(31, '0029', 'Benefits and Entitlement payable', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(32, '0030', 'Dividends payable', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(33, '0031', 'Income Tax payable', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(34, '0032', 'Prepaid Income', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(35, '0033', 'Employee Pension Payable', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(36, '0034', 'Corporate Tax payable', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(37, '0035', 'Other current liabilities', 'Liability', 'Current', 'None', 'Active', NULL, NULL),
(38, '0036', 'Mortgages', 'Liability', 'Non-Current', 'None', 'Active', NULL, NULL),
(39, '0037', 'Bonds', 'Liability', 'Non-Current', 'None', 'Active', NULL, NULL),
(40, '0038', 'Long-term Loans', 'Liability', 'Non-Current', 'None', 'Active', NULL, NULL),
(41, '0039', 'Retained earnings', 'Equity', 'Current', 'None', 'Active', NULL, NULL),
(42, '0040', 'Owners Equity', 'Equity', 'Current', 'None', 'Active', NULL, NULL),
(43, '0041', 'Share Capital', 'Equity', 'Current', 'None', 'Active', NULL, NULL),
(44, '0042', 'Convertibles', 'Equity', 'Current', 'None', 'Active', NULL, NULL),
(45, '0043', 'Preference Shares', 'Equity', 'Current', 'None', 'Active', NULL, NULL),
(46, '0044', 'Sale of Finished Products', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(47, '0045', 'Sale of Work-in-Progress', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(48, '0046', 'Sales Revenue', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(49, '0047', 'Discount Received', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(50, '0048', 'Service Income', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(51, '0049', 'Project Income', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(52, '0050', 'General Income', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(53, '0051', 'Other Incomes', 'Revenue', 'Current', 'None', 'Active', NULL, NULL),
(54, '0052', 'Direct Materials', 'Expense', 'Current', 'Store Expense', 'Active', NULL, NULL),
(55, '0053', 'Direct Labour', 'Expense', 'Current', 'Store Expense', 'Active', NULL, NULL),
(56, '0054', 'Cost of Goods', 'Expense', 'Current', 'None', 'Active', NULL, NULL),
(57, '0055', 'Bank Sms Charges', 'Expense', 'Current', 'Bank Expense', 'Active', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(30, '2014_10_12_000000_create_users_table', 1),
(31, '2014_10_12_100000_create_password_resets_table', 1),
(32, '2019_08_19_000000_create_failed_jobs_table', 1),
(33, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(34, '2021_09_05_175008_create_option_tags_table', 1),
(35, '2021_09_14_215804_create_branches_table', 1),
(36, '2021_09_19_233534_create_banks_table', 1),
(37, '2021_09_25_102803_create_chart_accounts_table', 1),
(38, '2021_09_25_141314_create_sale_services_table', 1),
(39, '2021_09_26_041228_create_printers_table', 1),
(40, '2021_09_26_041241_create_printer_receipts_table', 1),
(41, '2021_09_26_041306_create_requested_items_table', 1),
(42, '2021_09_26_124247_create_profilers_table', 1),
(43, '2021_09_27_101552_create_vouchers_table', 1),
(44, '2021_09_29_230600_create_transactions_table', 1),
(45, '2021_09_29_233124_create_sub_transactions_table', 1),
(46, '2021_10_03_042546_create_bank_transactions_table', 1),
(47, '2021_10_03_042605_create_bank_transaction_payees_table', 1),
(48, '2021_10_07_111903_create_receipts_table', 1),
(49, '2021_10_07_114957_create_sub_receipts_table', 1),
(50, '2021_10_18_043633_create_stocks_table', 1),
(51, '2021_10_21_140547_create_pos_sub_receipts_table', 1),
(52, '2021_10_21_142008_create_pos_receipts_table', 1),
(53, '2021_10_28_053425_create_receipt_payments_table', 1),
(54, '2021_10_29_001219_create_transfer_stores_table', 1),
(55, '2021_11_23_084339_create_payment_methods_table', 1),
(56, '2021_12_27_023136_create_permission_tables', 1),
(57, '2022_04_07_055503_create_sms_setting_table', 1),
(58, '2023_04_25_015646_create_activity_logs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(3, 'App\\Models\\User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `option_tags`
--

CREATE TABLE `option_tags` (
  `id` bigint UNSIGNED NOT NULL,
  `option_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `option_tags`
--

--
-- Dumping data for table `option_tags`
--

INSERT INTO `option_tags` (`id`, `option_name`, `option_type`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Nestle', 'Brands', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(2, 'Uni Liver', 'Brands', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(3, 'Fever', 'Brand Sectors', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(4, 'Tablet', 'Category', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(5, 'Finished Product', 'Products Type', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(6, 'Raw Material', 'Products Type', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(7, 'Liquid', 'Products Type', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(8, 'MG', 'Units', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(9, 'ML', 'Units', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(10, 'KG', 'Units', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(11, 'LTR', 'Units', NULL, 'Active', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(12, 'Pcs', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(13, 'Pak', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(14, 'stick', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(15, 'Botol', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(16, 'Tube', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(17, 'Roll', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(18, 'Pot', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(19, 'Sachet', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(20, 'Dus', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(21, 'Amplop', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(22, 'Ampul', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(23, 'suppo', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(24, 'Box', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(25, 'Tablet', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(26, 'Strip', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30'),
(27, 'ampul', 'Category', NULL, 'Active', '2023-04-24 19:00:30', '2023-04-24 19:00:30');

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
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` bigint UNSIGNED NOT NULL,
  `card_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_charges` decimal(8,2) NOT NULL,
  `bank_id` int NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `charge_customer` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Option Tags', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(2, 'Orders', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(3, 'Purchasing', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(4, 'Transaction Receipt', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(5, 'Settings', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(6, 'Initialization', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(7, 'Branches', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(8, 'Banks', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(9, 'Banking', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(10, 'Dashboard', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(11, 'Sale Services', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(12, 'Stocks', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(13, 'Chart Of Accounts', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(14, 'Payment Methods', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(15, 'Journal Voucher', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(16, 'Other Voucher', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(17, 'Import Stock', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(18, 'User Balance', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(19, 'Open Head', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(20, 'Invoice', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(21, 'Sales/Refund Receipt', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(22, 'Users', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(23, 'Receipt Content', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(24, 'Sms Settings', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(25, 'Printer Setup', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(26, 'Requested Items', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(27, 'Profilers', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(28, 'Privileges', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(29, 'Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(30, 'Sales/Refund Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(31, 'Transfer Stock Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(32, 'Purchasing Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(33, 'Performance Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(34, 'General Journal', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(35, 'Income Statement', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(36, 'Trial Balance', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(37, 'Ledger Statement', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(38, 'Tax Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(39, 'Bank Reconciliation', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(40, 'Account Statement', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(41, 'User Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(42, 'Stock Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(43, 'Stock Alert Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(44, 'Receive/Return Stock Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(45, 'Stock Expiry Report', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'Web', '7e60ebb65816309e19439f56f9cdadf9da08c6986f82d6e5010f981e96e8d1a9', '[\"*\"]', '2023-04-25 02:13:40', '2023-04-25 02:00:47', '2023-04-25 02:13:40');

-- --------------------------------------------------------

--
-- Table structure for table `pos_receipts`
--

CREATE TABLE `pos_receipts` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_id` int NOT NULL,
  `receipt_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` decimal(8,2) NOT NULL,
  `profile_id` int NOT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_gross_amt` decimal(8,2) NOT NULL,
  `total_bill` decimal(8,2) NOT NULL,
  `total_tendered` decimal(8,2) NOT NULL,
  `total_change` decimal(8,2) NOT NULL,
  `total_tax1` decimal(8,2) NOT NULL,
  `total_tax2` decimal(8,2) NOT NULL,
  `total_tax3` decimal(8,2) NOT NULL,
  `total_tax` decimal(8,2) NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doctor_details` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `patient_details` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bill_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int NOT NULL,
  `receipt_date` date NOT NULL,
  `return_receipt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pos_receipts`
--

INSERT INTO `pos_receipts` (`id`, `transaction_id`, `receipt_no`, `discount`, `profile_id`, `payment_method`, `total_gross_amt`, `total_bill`, `total_tendered`, `total_change`, `total_tax1`, `total_tax2`, `total_tax3`, `total_tax`, `description`, `doctor_details`, `patient_details`, `bill_no`, `created_by`, `receipt_date`, `return_receipt`, `type`, `status`, `branch_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'INE-00012300000000', '0.00', 1, 'Cash', '446.43', '500.01', '500.00', '0.00', '26.79', '26.79', '0.00', '53.58', NULL, NULL, NULL, '', 1, '2023-04-25', NULL, 'INE', 'Active', 1, '2023-04-25 02:03:12', '2023-04-25 02:03:12');

-- --------------------------------------------------------

--
-- Table structure for table `pos_sub_receipts`
--

CREATE TABLE `pos_sub_receipts` (
  `id` bigint UNSIGNED NOT NULL,
  `pos_receipt_id` int NOT NULL,
  `mode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock_id` int NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `generic_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` int NOT NULL,
  `total_unit` int NOT NULL,
  `free_unit` int NOT NULL,
  `supplier_bonus` int NOT NULL,
  `batch_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pack_size` int NOT NULL,
  `sheet_size` int NOT NULL,
  `purchase_price` decimal(8,2) NOT NULL,
  `selling_price` decimal(8,2) NOT NULL,
  `mrp` decimal(8,2) NOT NULL,
  `brand_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sector_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiry_date` date NOT NULL,
  `item_disc` decimal(8,2) NOT NULL,
  `purchase_disc` decimal(8,2) NOT NULL,
  `after_disc` decimal(8,2) NOT NULL,
  `tax_1` decimal(8,2) NOT NULL,
  `tax_2` decimal(8,2) NOT NULL,
  `tax_3` decimal(8,2) NOT NULL,
  `sub_total` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pos_sub_receipts`
--

INSERT INTO `pos_sub_receipts` (`id`, `pos_receipt_id`, `mode`, `stock_id`, `item_name`, `generic_name`, `item_description`, `unit`, `total_unit`, `free_unit`, `supplier_bonus`, `batch_no`, `pack_size`, `sheet_size`, `purchase_price`, `selling_price`, `mrp`, `brand_name`, `sector_name`, `category_name`, `product_type`, `expiry_date`, `item_disc`, `purchase_disc`, `after_disc`, `tax_1`, `tax_2`, `tax_3`, `sub_total`, `created_at`, `updated_at`) VALUES
(1, 1, 'Pack', 1, 'PANADOL', 'PARACETAMOL', NULL, 1, 40, 0, 0, 'ABC123', 40, 10, '450.00', '446.43', '500.00', 'Nestle', 'Fever', 'Tablet', 'Finished Product', '2024-01-25', '0.00', '0.00', '0.00', '6.00', '6.00', '0.00', '500.00', '2023-04-25 02:03:12', '2023-04-25 02:03:12');

-- --------------------------------------------------------

--
-- Table structure for table `printers`
--

CREATE TABLE `printers` (
  `id` bigint UNSIGNED NOT NULL,
  `printer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `printer_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `default_printer` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `printer_receipts`
--

CREATE TABLE `printer_receipts` (
  `id` bigint UNSIGNED NOT NULL,
  `receipt_heading` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receipt_content` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receipt_priority` int NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `profilers`
--

CREATE TABLE `profilers` (
  `id` bigint UNSIGNED NOT NULL,
  `account_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `national_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_user` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profilers`
--

INSERT INTO `profilers` (`id`, `account_title`, `email_address`, `contact_no`, `national_id`, `address`, `description`, `account_type`, `status`, `created_user`, `created_at`, `updated_at`) VALUES
(1, 'Walk In', '', '', '', '', '', 'Default Customer', 'Active', 0, '2023-04-25 02:00:30', '2023-04-25 02:00:30');

-- --------------------------------------------------------

--
-- Table structure for table `receipts`
--

CREATE TABLE `receipts` (
  `id` bigint UNSIGNED NOT NULL,
  `receipt_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_id` int NOT NULL,
  `receipt_date` date NOT NULL,
  `receipt_due_date` date NOT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profile_id` int NOT NULL,
  `total_discount` decimal(8,2) NOT NULL,
  `gross_total` decimal(8,2) NOT NULL,
  `total_tax1` decimal(8,2) NOT NULL,
  `total_tax2` decimal(8,2) NOT NULL,
  `total_tax3` decimal(8,2) NOT NULL,
  `total_tax` decimal(8,2) NOT NULL,
  `total_bill` decimal(8,2) NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `receipt_payments`
--

CREATE TABLE `receipt_payments` (
  `id` bigint UNSIGNED NOT NULL,
  `receipt_id` int NOT NULL,
  `transaction_id` int NOT NULL,
  `account_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `card_balance` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `change` decimal(8,2) NOT NULL,
  `entry_mode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gift_card_ref` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `host_response` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `round_off` decimal(8,2) NOT NULL,
  `tendered` decimal(8,2) NOT NULL,
  `terminal_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `trans_amount` decimal(8,2) NOT NULL,
  `trans_date` date NOT NULL,
  `trans_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trans_ref` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trans_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `trans_time` time NOT NULL,
  `trans_total_amount` decimal(8,2) NOT NULL,
  `trans_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receipt_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `receipt_payments`
--

INSERT INTO `receipt_payments` (`id`, `receipt_id`, `transaction_id`, `account_no`, `auth_code`, `card_balance`, `change`, `entry_mode`, `gift_card_ref`, `host_response`, `payment_type`, `round_off`, `tendered`, `terminal_id`, `trans_amount`, `trans_date`, `trans_id`, `trans_ref`, `trans_status`, `trans_time`, `trans_total_amount`, `trans_type`, `source_type`, `description`, `receipt_no`, `created_by`, `branch_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '', '', '', '0.00', '', '', '', 'Cash', '-0.01', '500.00', 'Manual', '500.00', '2023-04-25', '', '', '000', '02:03:12', '500.00', 'INE', 'INE', 'Transaction occurred from pos screen', 'INE-00012300000000', 1, 1, '2023-04-25 02:03:12', '2023-04-25 02:03:12');

-- --------------------------------------------------------

--
-- Table structure for table `requested_items`
--

CREATE TABLE `requested_items` (
  `id` bigint UNSIGNED NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Manager', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(2, 'User', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(3, 'Admin', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30'),
(4, 'Reporting', 'web', '2023-04-25 02:00:30', '2023-04-25 02:00:30');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 3),
(2, 3),
(3, 3),
(4, 3),
(5, 3),
(6, 3),
(7, 3),
(8, 3),
(9, 3),
(10, 3),
(11, 3),
(12, 3),
(13, 3),
(14, 3),
(15, 3),
(16, 3),
(17, 3),
(18, 3),
(19, 3),
(20, 3),
(21, 3),
(22, 3),
(23, 3),
(24, 3),
(25, 3),
(26, 3),
(27, 3),
(28, 3),
(29, 3),
(30, 3),
(31, 3),
(32, 3),
(33, 3),
(34, 3),
(35, 3),
(36, 3),
(37, 3),
(38, 3),
(39, 3),
(40, 3),
(41, 3),
(42, 3),
(43, 3),
(44, 3),
(45, 3);

-- --------------------------------------------------------

--
-- Table structure for table `sale_services`
--

CREATE TABLE `sale_services` (
  `id` bigint UNSIGNED NOT NULL,
  `service_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `charges` decimal(8,2) NOT NULL DEFAULT '0.00',
  `income_account` int NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_setting`
--

CREATE TABLE `sms_setting` (
  `id` bigint UNSIGNED NOT NULL,
  `enable_notification` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `domain_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `test_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stocks`
--

CREATE TABLE `stocks` (
  `id` bigint UNSIGNED NOT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `generic` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `barcode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` int NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` int NOT NULL,
  `brand_sector` int NOT NULL,
  `category` int NOT NULL,
  `side_effects` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expiry_date` date NOT NULL,
  `qty` int NOT NULL,
  `strip_size` int NOT NULL,
  `pack_size` int NOT NULL,
  `sale_price` decimal(8,2) NOT NULL,
  `purchase_price` decimal(8,2) NOT NULL,
  `mrp` decimal(8,2) NOT NULL,
  `batch_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_1` decimal(8,2) NOT NULL,
  `tax_2` decimal(8,2) NOT NULL,
  `tax_3` decimal(8,2) NOT NULL,
  `discount_percentage` decimal(8,2) NOT NULL,
  `min_stock` int NOT NULL,
  `item_location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stocks`
--

INSERT INTO `stocks` (`id`, `product_name`, `generic`, `barcode`, `type`, `description`, `image`, `brand`, `brand_sector`, `category`, `side_effects`, `expiry_date`, `qty`, `strip_size`, `pack_size`, `sale_price`, `purchase_price`, `mrp`, `batch_no`, `tax_1`, `tax_2`, `tax_3`, `discount_percentage`, `min_stock`, `item_location`, `created_by`, `status`, `branch_id`, `created_at`, `updated_at`) VALUES
(1, 'PANADOL', 'PARACETAMOL', 'ABC123', 5, NULL, 'default.jpg', 1, 3, 4, NULL, '2024-01-25', 460, 10, 40, '446.43', '450.00', '500.00', 'ABC123', '6.00', '6.00', '0.00', '0.00', 50, 'None', 1, 'Active', 1, '2023-04-25 02:02:28', '2023-04-25 02:03:12');

-- --------------------------------------------------------

--
-- Table structure for table `sub_receipts`
--

CREATE TABLE `sub_receipts` (
  `id` bigint UNSIGNED NOT NULL,
  `receipt_id` int NOT NULL,
  `sub_transaction_id` int NOT NULL,
  `qty` int NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `discount` decimal(8,2) NOT NULL,
  `tax1` decimal(8,2) NOT NULL,
  `tax2` decimal(8,2) NOT NULL,
  `tax3` decimal(8,2) NOT NULL,
  `sub_total` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sub_transactions`
--

CREATE TABLE `sub_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_id` int NOT NULL,
  `account_id` int NOT NULL,
  `account_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_transactions`
--

INSERT INTO `sub_transactions` (`id`, `transaction_id`, `account_id`, `account_name`, `amount`, `type`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'Cash in hand', '500.00', 'Debit', '2023-04-25 02:03:12', '2023-04-25 02:03:12'),
(2, 1, 4, 'Accounts receivable', '0.01', 'Debit', '2023-04-25 02:03:12', '2023-04-25 02:03:12'),
(3, 1, 56, 'Cost of Goods', '450.00', 'Debit', '2023-04-25 02:03:12', '2023-04-25 02:03:12'),
(4, 1, 48, 'Sales Revenue', '446.43', 'Credit', '2023-04-25 02:03:12', '2023-04-25 02:03:12'),
(5, 1, 3, 'Inventory', '450.00', 'Credit', '2023-04-25 02:03:12', '2023-04-25 02:03:12'),
(6, 1, 10, 'SGST', '26.79', 'Credit', '2023-04-25 02:03:12', '2023-04-25 02:03:12'),
(7, 1, 9, 'CSGT', '26.79', 'Credit', '2023-04-25 02:03:12', '2023-04-25 02:03:12');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `narration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `generated_source` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `narration`, `generated_source`, `branch_id`, `created_at`, `updated_at`) VALUES
(1, 'Transaction occurred from pos screen', 'INE', 1, '2023-04-25 02:03:12', '2023-04-25 02:03:12');

-- --------------------------------------------------------

--
-- Table structure for table `transfer_stores`
--

CREATE TABLE `transfer_stores` (
  `id` bigint UNSIGNED NOT NULL,
  `receipt_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `branch_id` int NOT NULL,
  `role` int NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `contact` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `branch_id`, `role`, `address`, `contact`, `image`, `description`, `name`, `email`, `email_verified_at`, `password`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 1, 3, '', '', 'default.jpg', '', 'Admin', 'admin@spantiklab.com', '2023-04-25 02:00:30', '$2y$10$jXU6rWeaEgQY99hwBUVff.CaRxnWNm7DDwauloa08f12zeWDHfh96', 'Active', 'Yes', '2023-04-25 02:00:30', '2023-04-25 02:00:30');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint UNSIGNED NOT NULL,
  `voucher_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_id` int NOT NULL,
  `profile_id` int NOT NULL,
  `profile_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `voucher_date` date NOT NULL,
  `memo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_amount` decimal(8,2) NOT NULL,
  `created_by` int NOT NULL,
  `account_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` int NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banks`
--
ALTER TABLE `banks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bank_transactions`
--
ALTER TABLE `bank_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bank_transaction_payees`
--
ALTER TABLE `bank_transaction_payees`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chart_accounts`
--
ALTER TABLE `chart_accounts`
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
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `option_tags`
--
ALTER TABLE `option_tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `pos_receipts`
--
ALTER TABLE `pos_receipts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pos_sub_receipts`
--
ALTER TABLE `pos_sub_receipts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `printers`
--
ALTER TABLE `printers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `printer_receipts`
--
ALTER TABLE `printer_receipts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `profilers`
--
ALTER TABLE `profilers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `receipts`
--
ALTER TABLE `receipts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `receipt_payments`
--
ALTER TABLE `receipt_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `requested_items`
--
ALTER TABLE `requested_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sale_services`
--
ALTER TABLE `sale_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sms_setting`
--
ALTER TABLE `sms_setting`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stocks`
--
ALTER TABLE `stocks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_receipts`
--
ALTER TABLE `sub_receipts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_transactions`
--
ALTER TABLE `sub_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transfer_stores`
--
ALTER TABLE `transfer_stores`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `banks`
--
ALTER TABLE `banks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bank_transactions`
--
ALTER TABLE `bank_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bank_transaction_payees`
--
ALTER TABLE `bank_transaction_payees`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `chart_accounts`
--
ALTER TABLE `chart_accounts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `option_tags`
--
ALTER TABLE `option_tags`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pos_receipts`
--
ALTER TABLE `pos_receipts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pos_sub_receipts`
--
ALTER TABLE `pos_sub_receipts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `printers`
--
ALTER TABLE `printers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `printer_receipts`
--
ALTER TABLE `printer_receipts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `profilers`
--
ALTER TABLE `profilers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `receipts`
--
ALTER TABLE `receipts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `receipt_payments`
--
ALTER TABLE `receipt_payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `requested_items`
--
ALTER TABLE `requested_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sale_services`
--
ALTER TABLE `sale_services`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sms_setting`
--
ALTER TABLE `sms_setting`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stocks`
--
ALTER TABLE `stocks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sub_receipts`
--
ALTER TABLE `sub_receipts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sub_transactions`
--
ALTER TABLE `sub_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `transfer_stores`
--
ALTER TABLE `transfer_stores`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
