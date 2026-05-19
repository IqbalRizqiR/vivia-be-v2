-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: May 15, 2026 at 02:20 PM
-- Server version: 11.8.6-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u875841990_viviashop`
--

-- --------------------------------------------------------

--
-- Table structure for table `attributes`
--

CREATE TABLE `attributes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `validation` varchar(255) DEFAULT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 0,
  `is_unique` tinyint(1) NOT NULL DEFAULT 0,
  `is_filterable` tinyint(1) NOT NULL DEFAULT 0,
  `is_configurable` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_options`
--

CREATE TABLE `attribute_options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `attribute_variant_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_variants`
--

CREATE TABLE `attribute_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `attribute_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `parent_id`, `created_at`, `updated_at`) VALUES
(1, 'Cetak', 'cetak', NULL, NULL, NULL),
(2, 'Bag', 'bag', NULL, NULL, NULL),
(3, 'Slingback', 'slingback', NULL, NULL, NULL),
(4, 'Pouch', 'pouch', NULL, NULL, NULL),
(5, 'ATK', 'atk', NULL, NULL, NULL),
(6, 'Elektronik', 'elektronik', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `dymantic_instagram_basic_profiles`
--

CREATE TABLE `dymantic_instagram_basic_profiles` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `identity_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dymantic_instagram_feed_tokens`
--

CREATE TABLE `dymantic_instagram_feed_tokens` (
  `id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `access_code` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `user_fullname` varchar(255) NOT NULL,
  `user_profile_picture` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_bonuses`
--

CREATE TABLE `employee_bonuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_name` varchar(255) DEFAULT NULL,
  `bonus_amount` decimal(15,2) NOT NULL,
  `description` text DEFAULT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `notes` text DEFAULT NULL,
  `given_by` bigint(20) UNSIGNED NOT NULL,
  `given_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_performances`
--

CREATE TABLE `employee_performances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `employee_name` varchar(255) NOT NULL,
  `transaction_value` decimal(15,2) NOT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2023_03_08_003606_create_categories_table', 1),
(7, '2023_03_08_003938_create_products_table', 1),
(8, '2023_03_08_011102_create_attributes_table', 1),
(9, '2023_03_08_011524_create_product_attribute_values_table', 1),
(10, '2023_03_08_012756_create_product_inventories_table', 1),
(11, '2023_03_08_013422_create_product_categories_table', 1),
(12, '2023_03_08_013611_create_product_images_table', 1),
(13, '2023_03_08_013906_create_attribute_options_table', 1),
(14, '2023_03_08_014314_create_orders_table', 1),
(15, '2023_03_08_015219_create_order_items_table', 1),
(16, '2023_03_08_015501_create_payments_table', 1),
(17, '2023_03_08_015812_create_wish_lists_table', 1),
(18, '2023_03_13_070603_create_shipments_table', 1),
(19, '2023_03_22_154139_create_slides_table', 1),
(20, '2024_01_20_133045_add_payment_method_field_to_orders_table', 1),
(21, '2024_07_30_072607_add_attachments_field_to_order_items_table', 1),
(22, '2024_07_31_182203_add_attachments_field_to_orders_table', 1),
(23, '2024_11_02_201810_create_suppliers_table', 1),
(24, '2024_11_02_202102_create_rekaman_stoks_table', 1),
(25, '2024_11_02_202149_create_settings_table', 1),
(26, '2024_11_02_203128_create_pengeluarans_table', 1),
(27, '2024_11_08_085927_create_pembelians_table', 1),
(28, '2024_11_08_085939_create_pembelian_details_table', 1),
(29, '2025_02_19_060925_create_testimonials_table', 2),
(30, '2025_03_10_075247_add_notes_field_to_orders_table', 3),
(31, '2025_04_13_054734_create_instagram_basic_profile_table', 3),
(32, '2025_04_13_054734_create_instagram_feed_token_table', 3),
(33, '2025_04_13_054734_create_shoppingcart_table', 3),
(34, '2025_04_18_192428_add_instagram_access_token_field_to_users_table', 3),
(35, '2025_06_27_131821_add_barcode_field_to_products_table', 3),
(37, '2025_08_06_134346_migrate_existing_attribute_options_to_variants', 4),
(38, '2025_08_13_000316_add_district_id_to_users_table', 5),
(39, '2025_09_06_104150_create_brands_table', 6),
(40, '2025_09_06_104212_create_product_variants_table', 7),
(41, '2025_09_06_104229_create_variant_attributes_table', 8),
(42, '2025_09_06_104310_add_brand_and_base_price_to_products_table', 9),
(43, '2025_09_06_104728_add_variant_id_to_order_items_table', 10),
(44, '2025_09_09_093753_add_employee_tracking_to_orders_table', 11),
(45, '2025_09_09_093814_create_employee_performances_table', 12),
(46, '2025_09_09_093845_create_employee_bonuses_table', 13),
(47, '2024_01_15_000001_add_payment_slip_to_orders_table', 14),
(48, '2025_09_09_103257_add_description_to_employee_bonuses_table', 15),
(49, '2025_09_09_103514_update_employee_bonuses_table_nullable_employee_name', 16),
(50, '2025_09_11_100000_add_print_service_to_products_table', 17),
(51, '2025_09_11_101000_add_print_fields_to_product_variants_table', 18),
(52, '2025_09_11_102000_add_order_type_to_orders_table', 19),
(53, '2025_09_11_110000_create_print_sessions_table', 20),
(54, '2025_09_11_120000_create_print_orders_table', 21),
(55, '2025_09_11_130000_create_print_files_table', 22),
(56, '2025_09_11_114442_add_session_id_to_print_files_table', 23),
(57, '2025_09_11_114923_fix_print_sessions_started_at_field', 24),
(58, '2025_09_11_115011_fix_print_orders_payment_method_enum', 25),
(59, '2025_09_11_171837_create_stock_movements_table', 26),
(60, '2025_09_13_120424_add_shipping_adjustment_fields_to_orders_table', 27),
(61, '2025_09_14_093507_add_variant_support_to_pembelian_details_table', 28),
(62, '2025_09_14_093536_add_status_and_payment_method_to_pembelians_table', 29),
(63, '2025_09_16_004813_add_smart_print_to_products_table', 30),
(65, '2025_09_21_160130_expand_paper_size_enum_values', 31),
(66, '2025_09_21_161120_convert_enum_to_string_for_dynamic_paper_types', 32),
(67, '2025_09_21_161303_create_paper_types_table', 33),
(68, '2025_09_21_161321_create_print_types_table', 34),
(69, '2025_09_21_162056_update_print_orders_enum_to_string', 35),
(70, '2025_10_08_083852_add_additional_field_to_settings_table', 36);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `order_type` enum('ecommerce','print_service') NOT NULL DEFAULT 'ecommerce',
  `status` varchar(255) NOT NULL,
  `order_date` datetime NOT NULL,
  `payment_due` datetime NOT NULL,
  `payment_status` varchar(255) NOT NULL,
  `payment_token` varchar(255) DEFAULT NULL,
  `payment_url` varchar(255) DEFAULT NULL,
  `base_total_price` decimal(16,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `tax_percent` decimal(16,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `discount_percent` decimal(16,2) NOT NULL DEFAULT 0.00,
  `shipping_cost` decimal(16,2) NOT NULL DEFAULT 0.00,
  `original_shipping_cost` decimal(16,2) DEFAULT NULL,
  `grand_total` decimal(16,2) NOT NULL DEFAULT 0.00,
  `note` text DEFAULT NULL,
  `customer_first_name` varchar(255) NOT NULL,
  `customer_last_name` varchar(255) NOT NULL,
  `customer_address1` varchar(255) DEFAULT NULL,
  `customer_address2` varchar(255) DEFAULT NULL,
  `customer_phone` varchar(255) DEFAULT NULL,
  `customer_email` varchar(255) DEFAULT NULL,
  `customer_city_id` varchar(255) DEFAULT NULL,
  `customer_province_id` varchar(255) DEFAULT NULL,
  `customer_postcode` int(11) DEFAULT NULL,
  `shipping_courier` varchar(255) DEFAULT NULL,
  `original_shipping_courier` varchar(255) DEFAULT NULL,
  `shipping_service_name` varchar(255) DEFAULT NULL,
  `original_shipping_service_name` varchar(255) DEFAULT NULL,
  `shipping_cost_adjusted` tinyint(1) NOT NULL DEFAULT 0,
  `shipping_adjustment_note` text DEFAULT NULL,
  `shipping_adjusted_at` timestamp NULL DEFAULT NULL,
  `shipping_adjusted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `cancelled_by` bigint(20) UNSIGNED DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `cancellation_note` text DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `handled_by` varchar(255) DEFAULT NULL,
  `use_employee_tracking` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `payment_method` varchar(255) NOT NULL,
  `payment_slip` varchar(255) DEFAULT NULL,
  `attachments` varchar(255) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `base_price` decimal(16,2) NOT NULL DEFAULT 0.00,
  `base_total` decimal(16,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `tax_percent` decimal(16,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `discount_percent` decimal(16,2) NOT NULL DEFAULT 0.00,
  `sub_total` decimal(16,2) NOT NULL DEFAULT 0.00,
  `sku` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `weight` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attributes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `attachments` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `paper_types`
--

CREATE TABLE `paper_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `display_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price_multiplier` decimal(8,2) NOT NULL DEFAULT 1.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payloads` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `payment_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `va_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biller_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bill_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pembelians`
--

CREATE TABLE `pembelians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_supplier` bigint(20) UNSIGNED NOT NULL,
  `total_item` int(11) NOT NULL,
  `total_harga` int(11) NOT NULL,
  `diskon` tinyint(4) NOT NULL DEFAULT 0,
  `bayar` int(11) NOT NULL DEFAULT 0,
  `status` enum('pending','completed','cancelled') NOT NULL DEFAULT 'pending',
  `payment_method` enum('cash','bank_transfer','credit') NOT NULL DEFAULT 'cash',
  `notes` text DEFAULT NULL,
  `waktu` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pembelian_details`
--

CREATE TABLE `pembelian_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_pembelian` bigint(20) UNSIGNED NOT NULL,
  `id_produk` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `harga_beli` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengeluarans`
--

CREATE TABLE `pengeluarans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nominal` int(11) NOT NULL,
  `deskripsi` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `print_files`
--

CREATE TABLE `print_files` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `print_session_id` bigint(20) UNSIGNED DEFAULT NULL,
  `print_order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_type` varchar(10) NOT NULL,
  `file_size` bigint(20) NOT NULL,
  `pages_count` int(11) NOT NULL,
  `is_processed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `print_orders`
--

CREATE TABLE `print_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_code` varchar(255) NOT NULL,
  `customer_phone` varchar(20) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `file_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`file_data`)),
  `paper_product_id` bigint(20) UNSIGNED NOT NULL,
  `paper_variant_id` bigint(20) UNSIGNED NOT NULL,
  `print_type` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `total_pages` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending_upload','uploaded','payment_pending','payment_confirmed','ready_to_print','printing','printed','completed','cancelled') NOT NULL DEFAULT 'pending_upload',
  `payment_method` varchar(50) NOT NULL,
  `payment_status` enum('unpaid','waiting','paid') NOT NULL DEFAULT 'unpaid',
  `payment_proof` varchar(255) DEFAULT NULL,
  `payment_token` varchar(255) DEFAULT NULL,
  `payment_url` varchar(255) DEFAULT NULL,
  `session_id` bigint(20) UNSIGNED NOT NULL,
  `uploaded_at` timestamp NULL DEFAULT NULL,
  `printed_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `print_sessions`
--

CREATE TABLE `print_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_token` varchar(32) NOT NULL,
  `barcode_token` varchar(32) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `current_step` enum('upload','select','payment','print','complete') NOT NULL DEFAULT 'upload',
  `started_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `print_types`
--

CREATE TABLE `print_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `display_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price_multiplier` decimal(8,2) NOT NULL DEFAULT 1.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `link1` varchar(255) DEFAULT NULL,
  `link2` varchar(255) DEFAULT NULL,
  `link3` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `price` decimal(15,2) DEFAULT NULL,
  `base_price` decimal(15,2) DEFAULT NULL,
  `total_stock` int(11) NOT NULL DEFAULT 0,
  `sold_count` int(11) NOT NULL DEFAULT 0,
  `rating` decimal(3,2) NOT NULL DEFAULT 0.00,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_print_service` tinyint(1) NOT NULL DEFAULT 0,
  `harga_beli` decimal(15,2) DEFAULT NULL,
  `weight` decimal(10,2) DEFAULT NULL,
  `length` decimal(10,2) DEFAULT NULL,
  `width` decimal(10,2) DEFAULT NULL,
  `height` decimal(10,2) DEFAULT NULL,
  `barcode` bigint(20) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `is_smart_print_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `sku`, `type`, `name`, `link1`, `link2`, `link3`, `slug`, `price`, `base_price`, `total_stock`, `sold_count`, `rating`, `is_featured`, `is_print_service`, `harga_beli`, `weight`, `length`, `width`, `height`, `barcode`, `short_description`, `description`, `status`, `is_smart_print_enabled`, `user_id`, `brand_id`, `parent_id`, `created_at`, `updated_at`) VALUES
(3, 'print-on-demand-spesialis-cetak-hvs-3', 'simple', 'PRINT ON DEMAND SPESIALIS CETAK HVS', NULL, NULL, NULL, 'print-on-demand-spesialis-cetak-hvs', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'UP TO A3+ (33CM X 48CM) SPEED UP TO 100PPM FULL COLOUR', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(4, 'peta-a3-4', 'simple', 'PETA A3', NULL, NULL, NULL, 'peta-a3', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Kertas HVS 70-80 Gsm A3, Menggunakan Inkjet Pigment anti luntur apabila terkena air', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(5, 'kuesioner-prelist-5', 'simple', 'KUESIONER & PRELIST', NULL, NULL, NULL, 'kuesioner-prelist', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Kertas HVS 70-80 Gsm, Ukuran Double F4 Landscape / A3, Lipat Tengah, Staples', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(6, 'spiral-note-book-6', 'simple', 'SPIRAL NOTE BOOK', NULL, NULL, NULL, 'spiral-note-book', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Kertas HVS 70-80 Gsm A4/ A5, Sampul Artpaper, Isi sesuai pesanan', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(7, 'spiral-notepad-7', 'simple', 'SPIRAL NOTEPAD', NULL, NULL, NULL, 'spiral-notepad', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Kertas HVS 70-80 Gsm A6, Sampul Artpaper, Isi sesuai pesanan', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(8, 'buku-softcover-8', 'simple', 'BUKU SOFTCOVER', NULL, NULL, NULL, 'buku-softcover', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Kertas HVS 70-80 Gsm A4 / A5 / B5, Finishing Sampul Softcover doff/glossy', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(9, 'amplop-9', 'simple', 'AMPLOP', NULL, NULL, NULL, 'amplop', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, 6308784492, 'Amplop Paperline 80 gsm 23x11 cm dicetak dengan tinta pigment anti luntur, Amplop Coklat Folio dan Airmail', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-30 15:58:29'),
(10, 'map-custom-10', 'simple', 'MAP CUSTOM', NULL, NULL, NULL, 'map-custom', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Map Ukuran Folio, Didalam map terdapat penahan kertas', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(11, 'flyer-leaflet-11', 'simple', 'FLYER / LEAFLET', NULL, NULL, NULL, 'flyer-leaflet', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Kertas ArtPaper 120gsm,150gsm, Cetak Bolak-Balik, Lipat 2/3', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(12, 'tumbler-custom-ab-12', 'simple', 'TUMBLER CUSTOM A/B', NULL, NULL, NULL, 'tumbler-custom-ab', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Tumbler LED, Tumbler Biasa, Branding Sablon UV', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(13, 'payung-custom-13', 'simple', 'PAYUNG CUSTOM', NULL, NULL, NULL, 'payung-custom', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Payung Lipat, Payung Biasa, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(14, 'mug-custom-14', 'simple', 'MUG CUSTOM', NULL, NULL, NULL, 'mug-custom', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Gelas, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(15, 'topi-custom-15', 'simple', 'TOPI CUSTOM', NULL, NULL, NULL, 'topi-custom', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Topi Kain, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(16, 'jam-dinding-custom-16', 'simple', 'JAM DINDING CUSTOM', NULL, NULL, NULL, 'jam-dinding-custom', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Jam Dinding, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(17, 'pin-ganci-custom-17', 'simple', 'PIN GANCI CUSTOM', NULL, NULL, NULL, 'pin-ganci-custom', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Pin Plastik, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(18, 'kalender-dinding-18', 'simple', 'KALENDER DINDING', NULL, NULL, NULL, 'kalender-dinding', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Kertas AP A3 120 - 230 Gsm, Isi 6 - 13 Lembar tergantung bulan, Jilid Spiral Kawat / Plat', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(19, 'kalender-duduk-19', 'simple', 'KALENDER DUDUK', NULL, NULL, NULL, 'kalender-duduk', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Kertas Ukuran A5 210 - 230 Gsm, Isi 7 - 13 Lembar tergantung bulan, Jilid Spiral Kawat, Stand Hardcover', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(20, 'piagam-20', 'simple', 'PIAGAM', NULL, NULL, NULL, 'piagam', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan Akrilik. Model bebas request sesuai kebutuhan', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(21, 'totebag-kanvas-21', 'simple', 'TOTEBAG KANVAS', NULL, NULL, NULL, 'totebag-kanvas', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Totebag bahan kanvas, Tali dan finishing velcro, Ukuran 32x38cm, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(22, 'totebag-blacu-1-22', 'simple', 'TOTEBAG BLACU 1', NULL, NULL, NULL, 'totebag-blacu-1', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Totebag bahan Blacu Broken White, Tali dan finishing velcro, Ukuran 32x38cm, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(23, 'totebag-blacu-2-23', 'simple', 'TOTEBAG BLACU 2', NULL, NULL, NULL, 'totebag-blacu-2', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Totebag bahan Blacu Broken White, Batik 1sisi di bagian bawah, Tali dan finishing Reseleting, Ukuran 32 x 38 cm, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(24, 'totebag-denim-24', 'simple', 'TOTEBAG DENIM', NULL, NULL, NULL, 'totebag-denim', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Totebag bahan denim dengan lapisan dalam, Finishing reseleting, Ukuran 32 x 38 cm, Branding Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(25, 'tas-brand-1-25', 'simple', 'TAS BRAND 1', NULL, NULL, NULL, 'tas-brand-1', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 31x13x43 cm, Warna: Biru & Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(26, 'tas-brand-2-26', 'simple', 'TAS BRAND 2', NULL, NULL, NULL, 'tas-brand-2', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas Denim, Dimensi: 31x13x46 cm, Warna: Navy & Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(27, 'tas-brand-3-27', 'simple', 'TAS BRAND 3', NULL, NULL, NULL, 'tas-brand-3', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 31x13x43 cm, Warna: Blue, Green & Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(28, 'tas-brand-4-28', 'simple', 'TAS BRAND 4', NULL, NULL, NULL, 'tas-brand-4', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 31x13x43 cm, Warna: Navy & Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(29, 'tas-brand-5-29', 'simple', 'TAS BRAND 5', NULL, NULL, NULL, 'tas-brand-5', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas Denim, Dimensi: 30x11x41 cm, Warna: Red, Brown, Gray, Blue, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(30, 'tas-brand-6-30', 'simple', 'TAS BRAND 6', NULL, NULL, NULL, 'tas-brand-6', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 31x13x43 cm, Warna: Green + Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(31, 'tas-brand-7-31', 'simple', 'TAS BRAND 7', NULL, NULL, NULL, 'tas-brand-7', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas Denim, Dimensi: 31x13x43 cm, Warna: Brown, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(32, 'tas-brand-8-32', 'simple', 'TAS BRAND 8', NULL, NULL, NULL, 'tas-brand-8', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas Denim, Dimensi: 31x13x43 cm, Warna: Navy, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(33, 'tas-brand-9-33', 'simple', 'TAS BRAND 9', NULL, NULL, NULL, 'tas-brand-9', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 31x13x43 cm, Warna: Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(34, 'tas-brand-10-34', 'simple', 'TAS BRAND 10', NULL, NULL, NULL, 'tas-brand-10', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 31x13x43 cm, Warna: Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(35, 'tas-brand-11-35', 'simple', 'TAS BRAND 11', NULL, NULL, NULL, 'tas-brand-11', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 31x13x43 cm, Warna: Green + Black, Branding: Sablon, *) Untuk Desain lain bisa request', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(36, 'slingbag-1-36', 'simple', 'SLINGBAG 1', NULL, NULL, NULL, 'slingbag-1', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 22x6x25 cm, Warna: Gray + Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(37, 'slingbag-2-37', 'simple', 'SLINGBAG 2', NULL, NULL, NULL, 'slingbag-2', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Bahan: Kanvas D300, Dimensi: 27x7x17 cm, Warna: Green + Black, Branding: Sablon', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(38, 'pouch-a-38', 'simple', 'POUCH A', NULL, NULL, NULL, 'pouch-a', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Pouch bahan kulit sintetis cleo/cesar dengan tutup kotak bermagnet, Lapisan dalam berbahan drill, 1 kompartemen utama bereseleting dengan 3 kantung bagian dalam 1 reseleting dan 2 kantung, dan tali kulit di bagian samping dan Free Branding', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(39, 'pouch-b-39', 'simple', 'POUCH B', NULL, NULL, NULL, 'pouch-b', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Pouch bahan kulit sintetis dengan 2 kompartemen utama, 1 kompartemen luar, 3 kompartemen kecil bagian dalam dan tutup magnet.', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(40, 'pouch-c-40', 'simple', 'POUCH C', NULL, NULL, NULL, 'pouch-c', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Pouch Kanvas dengan kombinasi kulit sintetis. Memiliki 2 kompartment berresleting dengan tambahan handle kulit sintetis sehingga mudah digenggam.', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(41, 'atk-paket-a-41', 'simple', 'ATK PAKET A', NULL, NULL, NULL, 'atk-paket-a', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Buku Notes Paperline, 1 Ballpoint Snowman V5, 1 Pensil Mekanik Joyko, 1 Isi Pensil Joyko, 1 Penghapus Joyko, 1 Nametag B3 + Tali BIG', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(42, 'atk-paket-b-42', 'simple', 'ATK PAKET B', NULL, NULL, NULL, 'atk-paket-b', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Buku Notes Paperline, 1 Ballpoint Snowman V5, 2 Pensil Staedler, 1 Rautan Greebel, 1 Penghapus Joyko, 1 Nametag B3 + Tali BIG', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(43, 'atk-paket-c-43', 'simple', 'ATK PAKET C', NULL, NULL, NULL, 'atk-paket-c', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Buku Notes Paperline, 1 Ballpoint Standar JR6, 2 Pensil Greebel, 1 Rautan Greebel, 1 Penghapus BIG, 1 Nametag B3 + Tali BIG', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(44, 'atk-paket-d-44', 'simple', 'ATK PAKET D', NULL, NULL, NULL, 'atk-paket-d', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Map Jaring Resleting, 1 Buku Notes Paperline, 1 Ballpoint Snowman V5, 1 Pensil Mekanik Joyko, 1 Isi Pensil Joyko, 1 Penghapus Joyko, 1 Nametag B3 + Tali BIG, *) Bisa Costum bundling dengan ATK/ Barang lain', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(45, 'seminar-kit-paket-a-45', 'simple', 'SEMINAR KIT PAKET A', NULL, NULL, NULL, 'seminar-kit-paket-a', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Tas Pouch, 1 Buku Agenda Hardcover, 1 Ballpoint Gel, 1 Kardus Packing', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(46, 'seminar-kit-paket-b-46', 'simple', 'SEMINAR KIT PAKET B', NULL, NULL, NULL, 'seminar-kit-paket-b', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Tas Selempang, 1 Buku Notes Paperline, 1 Ballpoint Gel, 1 Nametag B3 + Tali BIG', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(47, 'seminar-kit-paket-c-47', 'simple', 'SEMINAR KIT PAKET C', NULL, NULL, NULL, 'seminar-kit-paket-c', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Tas Selempang, 1 Buku Notes Paperline, 1 Ballpoint Gel, 1 Nametag B3 + Tali BIG, *) Bisa Costum bundling dengan ATK/ Barang lain', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(48, 'survey-kit-paket-tas-a-48', 'simple', 'SURVEY KIT PAKET TAS A', NULL, NULL, NULL, 'survey-kit-paket-tas-a', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Tas Backpack Canvas, 1 Buku Blocknote Paperline 50, 1 Ballpoint Standard AE 7, 2 Pensil Greebel 2B, 1 Penghapus BIG, 1 Rautan Greebel, 1 Name tag + Tali BIG', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(49, 'survey-kit-paket-tas-b-49', 'simple', 'SURVEY KIT PAKET TAS B', NULL, NULL, NULL, 'survey-kit-paket-tas-b', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Tas Backpack Canvas, 1 Buku Blocknote Paperline 50, 1 Ballpoint Standard AE 7, 2 Pensil Greebel 2B, 1 Penghapus BIG, 1 Rautan Greebel, 1 Name tag + Tali BIG', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(50, 'survey-kit-paket-tas-c-50', 'simple', 'SURVEY KIT PAKET TAS C', NULL, NULL, NULL, 'survey-kit-paket-tas-c', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Terdiri dari : 1 Tas Backpack Canvas, 1 Buku Blocknote Paperline 50, 1 Ballpoint Standard AE 7, 2 Pensil Greebel 2B, 1 Penghapus BIG, 1 Rautan Greebel, 1 Name tag + Tali BIG, *) Bisa Costum bundling dengan ATK/ Barang lain', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(71, 'canon-ip2770-71', 'simple', 'CANON iP2770', NULL, NULL, NULL, 'canon-ip2770', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print Only, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(72, 'canon-mg2570s-72', 'simple', 'CANON MG2570s', NULL, NULL, NULL, 'canon-mg2570s', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(73, 'canon-e410-73', 'simple', 'CANON e410', NULL, NULL, NULL, 'canon-e410', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(74, 'canon-g4770-74', 'simple', 'CANON G4770', NULL, NULL, NULL, 'canon-g4770', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, ADF, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(75, 'canon-g2770-75', 'simple', 'CANON G2770', NULL, NULL, NULL, 'canon-g2770', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print, Scan, Copy, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(76, 'canon-lbp-6030-76', 'simple', 'CANON LBP 6030', NULL, NULL, NULL, 'canon-lbp-6030', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print Only, A4 Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(77, 'hp-inktank-315-77', 'simple', 'HP INKTANK 315', NULL, NULL, NULL, 'hp-inktank-315', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(78, 'hp-2335-78', 'simple', 'HP 2335', NULL, NULL, NULL, 'hp-2335', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(79, 'hp-2775-79', 'simple', 'HP 2775', NULL, NULL, NULL, 'hp-2775', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(80, 'brother-t220-80', 'simple', 'BROTHER T220', NULL, NULL, NULL, 'brother-t220', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, A4 Color/Mono, USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(81, 'brother-t420w-81', 'simple', 'BROTHER T420W', NULL, NULL, NULL, 'brother-t420w', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, A4 Color/Mono, USB, WIFI Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(82, 'brother-b2080dw-82', 'simple', 'BROTHER B2080DW', NULL, NULL, NULL, 'brother-b2080dw', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print Only, A4 Mono/ Duplex, USB, WIFI Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(83, 'brother-dcp-l2540dw-83', 'simple', 'BROTHER DCP L2540DW', NULL, NULL, NULL, 'brother-dcp-l2540dw', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Print , Scan, Copy, A4 Mono/ Duplex, USB, LAN, WIFI Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(84, 'brother-scanner-ds-6402-84', 'simple', 'BROTHER SCANNER DS 6402', NULL, NULL, NULL, 'brother-scanner-ds-6402', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Scan only/ Luas scan A4/ Speed up to 20 ppm/ USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(85, 'hp-scanjet-2000-s2-85', 'simple', 'HP SCANJET 2000 S2', NULL, NULL, NULL, 'hp-scanjet-2000-s2', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Scan only/ Luas scan A4/ Speed up to 35 ppm/ USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(86, 'canon-scanner-p208-ii-86', 'simple', 'CANON SCANNER P208 II', NULL, NULL, NULL, 'canon-scanner-p208-ii', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Scan only/ Luas scan A4/ Speed up to 10 ppm/ USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(87, 'zebra-zd230-87', 'simple', 'ZEBRA ZD230', NULL, NULL, NULL, 'zebra-zd230', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Thermal Transfer (memakai ribbon) & Direct Thermal / USB Input', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(88, 'honeywell-hh490-88', 'simple', 'HONEYWELL HH490', NULL, NULL, NULL, 'honeywell-hh490', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Barcode Scanner / USB', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(89, 'wacom-ctl-472-89', 'simple', 'WACOM CTL 472', NULL, NULL, NULL, 'wacom-ctl-472', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Tablet with pressure-sensitive, cordless, battery-free pen', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(90, 'projector-optoma-x400lve-90', 'simple', 'PROJECTOR OPTOMA X400LVE', NULL, NULL, NULL, 'projector-optoma-x400lve', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Brightness: 4,000 ANSI LUMENS, Resolution: 1024x768, Aspect Ratio: 4:3 (XGA), Input: HDMI, VGA, USB', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(91, 'hp-pc-22-dd2009d-aio-cel-j4025-91', 'simple', 'HP PC 22-DD2009D AIO CEL J4025', NULL, NULL, NULL, 'hp-pc-22-dd2009d-aio-cel-j4025', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : RAM 4GB / 256 GB SSD / 21.5 FHD / Windows 11 + OHS', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(92, 'hp-pc-22-dd2010d-aio-i3-1215u-92', 'simple', 'HP PC 22-DD2010D AIO I3 - 1215U', NULL, NULL, NULL, 'hp-pc-22-dd2010d-aio-i3-1215u', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : RAM 4G / 512GB SSD / 21,5 FHD / Windows 11 + OHS', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(93, 'hp-pro-200-g4-i3-10110u-93', 'simple', 'HP PRO 200 G4 I3-10110U', NULL, NULL, NULL, 'hp-pro-200-g4-i3-10110u', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : RAM 4GB/ HDD 1TB/ LCD 21.5 FHD / Windows 10', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(94, 'hp-pro-200-g4-i5-10210u-94', 'simple', 'HP PRO 200 G4 I5-10210U', NULL, NULL, NULL, 'hp-pro-200-g4-i5-10210u', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : RAM 8GB / HDD 1 TB / LCD 21.5 FHD / Windows 10 Pro', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(95, 'hp-pro-205-g4-athlon-3050u-95', 'simple', 'HP PRO 205 G4 ATHLON 3050U', NULL, NULL, NULL, 'hp-pro-205-g4-athlon-3050u', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : RAM 4GB / HDD 1TB / LCD 21.5 FHD, Windows 10', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(96, 'hp-pc-24-aio-i5-1135g7-96', 'simple', 'HP PC 24 AIO I5-1135G7', NULL, NULL, NULL, 'hp-pc-24-aio-i5-1135g7', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : RAM 8GB/ 512GB SSD Nvme/ LCD 23,8 IPS FHD/ Windows 11 Home+OHS', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(97, 'pc-hp-280-pro-g5-sff-i3-10100-97', 'simple', 'PC HP 280 PRO G5 SFF I3-10100', NULL, NULL, NULL, 'pc-hp-280-pro-g5-sff-i3-10100', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : RAM 4GB/ HDD 1TB/LCD HP P204V 19.5\" FHD/ Windows 10 Home', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(98, 'pc-hp-prodesk-400-g7-sff-98', 'simple', 'PC HP PRODESK 400 G7 SFF', NULL, NULL, NULL, 'pc-hp-prodesk-400-g7-sff', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Processor i3-10100T/ RAM 4GB/ HDD 1TB/ Windows 10 Home', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(99, 'hp-280-g6-pro-99', 'simple', 'HP 280 G6 PRO', NULL, NULL, NULL, 'hp-280-g6-pro', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Processor i3-10100/ RAM 4GB/ HDD 1 TB/ WIN 10 HOME 64Bit', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57'),
(100, 'hp-280-g6-pro-intel-core-i5-10400-100', 'simple', 'HP 280 G6 PRO (Intel Core i5-10400)', NULL, NULL, NULL, 'hp-280-g6-pro-intel-core-i5-10400', 15000.00, NULL, 100, 0, 0.00, 0, 0, 10000.00, NULL, NULL, NULL, NULL, NULL, 'Spesifikasi : Processor i5-10400/ RAM 8GB/ HDD 1 TB + 256 SSD/ WIN 10 PRO 64Bit', NULL, 1, 0, 1, NULL, NULL, '2025-09-22 08:08:57', '2025-09-22 08:08:57');

-- --------------------------------------------------------

--
-- Table structure for table `product_attribute_values`
--

CREATE TABLE `product_attribute_values` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `text_value` text DEFAULT NULL,
  `boolean_value` tinyint(1) DEFAULT NULL,
  `integer_value` int(11) DEFAULT NULL,
  `float_value` decimal(8,2) DEFAULT NULL,
  `datetime_value` datetime DEFAULT NULL,
  `date_value` date DEFAULT NULL,
  `json_value` text DEFAULT NULL,
  `parent_product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `attribute_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`id`, `product_id`, `category_id`) VALUES
(1, 3, 1),
(2, 4, 1),
(3, 5, 1),
(4, 6, 1),
(5, 7, 1),
(6, 8, 1),
(7, 9, 1),
(8, 10, 1),
(9, 11, 1),
(10, 18, 1),
(11, 19, 1),
(12, 20, 1),
(13, 21, 2),
(14, 22, 2),
(15, 23, 2),
(16, 24, 2),
(17, 25, 2),
(18, 26, 2),
(19, 27, 2),
(20, 28, 2),
(21, 29, 2),
(22, 30, 2),
(23, 31, 2),
(24, 32, 2),
(25, 33, 2),
(26, 34, 2),
(27, 35, 2),
(28, 36, 3),
(29, 37, 3),
(30, 38, 4),
(31, 39, 4),
(32, 40, 4),
(33, 12, 5),
(34, 13, 5),
(35, 14, 5),
(36, 15, 5),
(37, 16, 5),
(38, 17, 5),
(39, 41, 5),
(40, 42, 5),
(41, 43, 5),
(42, 44, 5),
(43, 45, 5),
(44, 46, 5),
(45, 47, 5),
(46, 48, 5),
(47, 49, 5),
(48, 50, 5),
(49, 71, 6),
(50, 72, 6),
(51, 73, 6),
(52, 74, 6),
(53, 75, 6),
(54, 76, 6),
(55, 77, 6),
(56, 78, 6),
(57, 79, 6),
(58, 80, 6),
(59, 81, 6),
(60, 82, 6),
(61, 83, 6),
(62, 84, 6),
(63, 85, 6),
(64, 86, 6),
(65, 87, 6),
(66, 88, 6),
(67, 89, 6),
(68, 90, 6),
(69, 91, 6),
(70, 92, 6),
(71, 93, 6),
(72, 94, 6),
(73, 95, 6),
(74, 96, 6),
(75, 97, 6),
(76, 98, 6),
(77, 99, 6),
(78, 100, 6);

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `path` text NOT NULL,
  `extra_large` varchar(255) DEFAULT NULL,
  `large` varchar(255) DEFAULT NULL,
  `medium` varchar(255) DEFAULT NULL,
  `small` varchar(255) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `path`, `extra_large`, `large`, `medium`, `small`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 'product/images/nAIUbquLnEx7vpsAd804uISEwA1GodxKP9EYU9Ma.jpg', NULL, NULL, NULL, NULL, 9, '2026-03-28 15:29:39', '2026-03-28 15:29:39');

-- --------------------------------------------------------

--
-- Table structure for table `product_inventories`
--

CREATE TABLE `product_inventories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `harga_beli` decimal(15,2) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `weight` decimal(10,2) DEFAULT NULL,
  `length` decimal(10,2) DEFAULT NULL,
  `width` decimal(10,2) DEFAULT NULL,
  `height` decimal(10,2) DEFAULT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `print_type` varchar(255) DEFAULT NULL,
  `paper_size` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `min_stock_threshold` int(11) NOT NULL DEFAULT 10,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rekaman_stoks`
--

CREATE TABLE `rekaman_stoks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `waktu` timestamp NULL DEFAULT NULL,
  `stok_masuk` int(11) DEFAULT NULL,
  `stok_keluar` int(11) DEFAULT NULL,
  `id_penjualan` int(11) DEFAULT NULL,
  `id_pembelian` int(11) DEFAULT NULL,
  `stok_awal` int(11) DEFAULT NULL,
  `stok_sisa` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_toko` varchar(255) NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `telepon` varchar(255) NOT NULL,
  `path_logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `youtube` varchar(255) DEFAULT NULL,
  `maps_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `nama_toko`, `alamat`, `telepon`, `path_logo`, `created_at`, `updated_at`, `email`, `instagram`, `facebook`, `twitter`, `youtube`, `maps_url`) VALUES
(1, 'ViviaShop', 'Tebuireng IV No.38 Cukir', '081411111769', '/tmp/phpqyIOz5', '2025-09-23 18:51:22', '2025-10-13 10:06:40', 'info@viviashop.com', NULL, NULL, NULL, NULL, 'https://maps.app.goo.gl/FQkhHuk1vnFZzcHg8?g_st=aw');

-- --------------------------------------------------------

--
-- Table structure for table `shipments`
--

CREATE TABLE `shipments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `track_number` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `total_qty` int(11) NOT NULL,
  `total_weight` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address1` varchar(255) DEFAULT NULL,
  `address2` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `city_id` varchar(255) DEFAULT NULL,
  `province_id` varchar(255) DEFAULT NULL,
  `postcode` int(11) DEFAULT NULL,
  `shipped_at` datetime DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `shipped_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shoppingcart`
--

CREATE TABLE `shoppingcart` (
  `identifier` varchar(255) NOT NULL,
  `instance` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `slides`
--

CREATE TABLE `slides` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `position` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL,
  `body` text DEFAULT NULL,
  `path` text NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `slides`
--

INSERT INTO `slides` (`id`, `title`, `url`, `position`, `status`, `body`, `path`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Printing A3+', 'https://drive.google.com/file/d/1I1zxJ_jTP2J2SiVevBHKbloNrYyeoCBX/view?usp=drive_link', 6, 'active', 'null', 'assets/slides/zuvYRGWDD735pCDveipXUquJi91eVAaBXWLBDPGF.jpg', 1, '2025-09-30 15:54:18', '2025-10-13 10:09:17'),
(2, 'Sticker A3+', 'https://drive.google.com/file/d/1qYVaoTAt8TdS5CmxZE27_eD7tPM4bA6l/view?usp=drive_link', 2, 'active', 'null', 'assets/slides/32HcZFGVII9YORJyqmmkFjKEAZjgXAPZmBwihxhf.jpg', 1, '2025-09-30 15:54:56', '2025-09-30 15:54:56'),
(3, 'Poster A3+', 'https://drive.google.com/file/d/1JqgKhuOBYz5hY8AEzqAQ8Mm5AE0K4m6G/view?usp=drive_link', 3, 'active', 'null', 'assets/slides/e8hm8HLIpORFWMgnIlm1c6yD141AAHwKO5KOwai2.jpg', 1, '2025-09-30 15:55:23', '2025-09-30 15:55:23'),
(4, 'Cetak Buku', 'https://drive.google.com/file/d/1Eu4qib-m1gabQ5dKlY7wDx7emS7NRYhI/view?usp=drive_link', 4, 'active', 'null', 'assets/slides/GKURfhpH6dzl5vPCnSkHLbE1RbKXcTj6iXRkFfPN.jpg', 1, '2025-09-30 15:55:47', '2025-09-30 15:55:47'),
(5, 'Stempel Flash', 'https://drive.google.com/file/d/1InotXm8ZCSxn8c5L8j_m1Rj6mJTn5L0x/view?usp=drive_link', 5, 'active', 'null', 'assets/slides/eHuVRbSwn3BCsvXGFRPHjBe0uICsdQlJTUnlmXJk.jpg', 1, '2025-09-30 15:56:14', '2025-09-30 15:56:14');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED NOT NULL,
  `movement_type` enum('in','out') NOT NULL,
  `quantity` int(11) NOT NULL,
  `old_stock` int(11) NOT NULL,
  `new_stock` int(11) NOT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reason` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` text NOT NULL,
  `alamat` text NOT NULL,
  `telepon` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `photo` varchar(255) NOT NULL,
  `testimonial` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `instagram_access_token` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address1` varchar(255) DEFAULT NULL,
  `address2` varchar(255) DEFAULT NULL,
  `province_id` int(11) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `district_id` int(11) DEFAULT NULL,
  `postcode` int(11) DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `instagram_access_token`, `phone`, `address1`, `address2`, `province_id`, `city_id`, `district_id`, `postcode`, `is_admin`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', NULL, '$2y$10$7KrxDblgeJN94mcWZbTLVerrPZJcmy9nJljiaBtOaPwU3iaKLRw9C', 'ZaQuGjWRDYEGTs27LiXYq44OPkPN9uiVLqOXfVyxSUfY357ARGRzYmnBV6Bs', NULL, '308310830181', 'Jalan Gedongan VII/12A', 'Kota Mojokerto', 18, 388, 3850, 61319, 1, '2025-09-22 08:06:04', '2025-09-22 08:33:23'),
(3, 'adminxp', 'adminxp@gmail.com', NULL, '$2y$10$I2H4vuYtufzDkJfKHqEuaunXifDPE.NW.fN8sB3s1dFF0VDbIOJke', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-23 00:51:53', '2025-09-23 00:51:53'),
(4, 'NHWVJmhhiRQKQH', 'ogemevevix82@gmail.com', NULL, '$2y$10$02LMRPPqoA/yXjHQdz4lv.0NAhEmRTy47khf/5qv9eI2ym4R.e6oS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-23 09:51:40', '2025-09-23 09:51:40'),
(5, 'QksLotjAPTiBMtu', 'ihusirikoyep31@gmail.com', NULL, '$2y$10$m7cKa6.7NDb8atNGYj42LOPJoCdGWzjg8hajn3CuDp83kBAg4XswC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-23 15:09:18', '2025-09-23 15:09:18'),
(6, 'QRZuJQSrD', 'ukacejixaw51@gmail.com', NULL, '$2y$10$qRSuM/aRW3va1K6x8HFNTO1yfMY5YrWreauLmmiPLXFQkK26J9chu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-24 08:09:54', '2025-09-24 08:09:54'),
(7, 'vxoxnfrgnb', 'gskandcymmhw@yahoo.com', NULL, '$2y$10$JMx5CAbC1OYLxN/E/Ptx6uzgF5y/9hY/zT75de/RTQsmwcR0OpUD.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-24 20:07:09', '2025-09-24 20:07:09'),
(8, 'IcanRrIxfG', 'bblairm5@gmail.com', NULL, '$2y$10$UCpG9Wwx4seqZ3WGAYiV.eEPkqHKLqHsuDTiwKCdGJG.C.lUGGjOu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-29 07:36:44', '2025-09-29 07:36:44'),
(9, 'FCJyyvhhCKE', 'egdbwtraqhvv@yahoo.com', NULL, '$2y$10$g2eAHMI2NayOtZr8kunI8eGZA3zYHwSrcFDFmMxolGlP0/.vV/wpe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-29 18:14:34', '2025-09-29 18:14:34'),
(10, 'adminexp', 'adminexp@gmail.com', NULL, '$2y$10$jx3EQzGvJz1IrkqbkPmQl.d0Y.HKilfKqA00dEmiDN1J8oSY7oRTe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-30 01:26:13', '2025-09-30 01:26:13'),
(11, 'LfyAAOcMXf', 'ky9mukqp6el@yahoo.com', NULL, '$2y$10$oSOmDUKYyrB..gPbm.RUWeLxrkWHeq.8nUscfWoaZsUQEYJJqZVeS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-09-30 07:47:22', '2025-09-30 07:47:22'),
(12, 'adminxps', 'budaklzcrew@gmail.com', NULL, '$2y$10$k3TlrcUPy0ZYmMtnz1jwcuS8/HZ4VP6cyb/BEVnmB/qbDiVYCHVw.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-10-17 05:40:53', '2025-10-17 05:40:53'),
(13, 'sboRnMxjxvfdMpou', 'ohukuxah139@gmail.com', NULL, '$2y$10$5V7C8PHduushoqoKonwmhuqWXtKrLMcN7Mv9bf.6wEW3IVVM.44/e', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-11-20 11:17:57', '2025-11-20 11:17:57'),
(14, 'xnEUrVzzIxdVoaRXmGuHOo', 'utuvero225@gmail.com', NULL, '$2y$10$uNrUI7gORmY9rnxuE2UInOGMH4OG3R9Ha/VRAK5sUhyEuYwgH33Hq', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-11-28 01:48:01', '2025-11-28 01:48:01'),
(15, 'IjhLzbxmOnADOFYoskQK', 'gabohehijic66@gmail.com', NULL, '$2y$10$XbzIrCT0M1Qvt7P0X0NWyu7.xDbcXvZGjTdBNbWxsbNYdogxDf.Uu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-11-30 13:51:01', '2025-11-30 13:51:01'),
(16, 'MsvrXRxkYuqxDtkyIgA', 'qofaribekog95@gmail.com', NULL, '$2y$10$FTHiVtF3IhSy0WamtUnNNONDt188uwklmnB9tEEdwqm/XzYS/DgwC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-12-12 12:37:17', '2025-12-12 12:37:17'),
(17, 'rTtfGbQEMDCvIuPPmdF', 'numepikexoy729@gmail.com', NULL, '$2y$10$ajESu/8RCFMXHj/ulXPynuxEK7AkbetciRNtJcMq2nH.BTLNfrwwa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2025-12-15 02:17:50', '2025-12-15 02:17:50'),
(18, 'cSIgOIZDommzYKroI', 'egozerebatis28@gmail.com', NULL, '$2y$10$2VpbL1OcM5.Luzt5KX6yU.aHHolqOMAbNTc3G7o230zXGX1IcN0Uy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-01-06 11:34:28', '2026-01-06 11:34:28'),
(19, 'Muhammad Andhany Bahar', 'yudhistira.esposito@gmail.com', NULL, '$2y$10$zkgYjmWfLNC6WZ8ITYQOBuo/.E49dL52t7mSfPLhbTj55/yZI1eEu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-02-09 14:01:30', '2026-02-09 14:01:30'),
(20, 'RP Syafril Ashraf Carel Martin', 'rp_martin_33pg@student.smktelkom-mlg.sch.id', NULL, '$2y$10$qxePX26rzQ2MTbwyZ6m8meUzpEOS9Z5Y3swbIaMwWx0y1qbD7GWSe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-02-09 14:07:16', '2026-02-09 14:07:16');

-- --------------------------------------------------------

--
-- Table structure for table `variant_attributes`
--

CREATE TABLE `variant_attributes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED NOT NULL,
  `attribute_name` varchar(255) NOT NULL,
  `attribute_value` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wish_lists`
--

CREATE TABLE `wish_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attributes`
--
ALTER TABLE `attributes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attribute_options`
--
ALTER TABLE `attribute_options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attribute_options_attribute_variant_id_foreign` (`attribute_variant_id`);

--
-- Indexes for table `attribute_variants`
--
ALTER TABLE `attribute_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attribute_variants_attribute_id_foreign` (`attribute_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`),
  ADD KEY `brands_is_active_slug_index` (`is_active`,`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `dymantic_instagram_basic_profiles`
--
ALTER TABLE `dymantic_instagram_basic_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dymantic_instagram_basic_profiles_username_unique` (`username`);

--
-- Indexes for table `dymantic_instagram_feed_tokens`
--
ALTER TABLE `dymantic_instagram_feed_tokens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_bonuses`
--
ALTER TABLE `employee_bonuses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_bonuses_employee_name_period_start_period_end_index` (`employee_name`,`period_start`,`period_end`),
  ADD KEY `employee_bonuses_given_by_given_at_index` (`given_by`,`given_at`);

--
-- Indexes for table `employee_performances`
--
ALTER TABLE `employee_performances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_performances_order_id_foreign` (`order_id`),
  ADD KEY `employee_performances_employee_name_completed_at_index` (`employee_name`,`completed_at`),
  ADD KEY `employee_performances_transaction_value_completed_at_index` (`transaction_value`,`completed_at`);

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
  ADD UNIQUE KEY `orders_code_unique` (`code`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_approved_by_foreign` (`approved_by`),
  ADD KEY `orders_cancelled_by_foreign` (`cancelled_by`),
  ADD KEY `orders_code_index` (`code`),
  ADD KEY `orders_code_order_date_index` (`code`,`order_date`),
  ADD KEY `orders_payment_token_index` (`payment_token`),
  ADD KEY `orders_shipping_adjusted_by_foreign` (`shipping_adjusted_by`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`),
  ADD KEY `order_items_sku_index` (`sku`),
  ADD KEY `order_items_variant_id_index` (`variant_id`);

--
-- Indexes for table `paper_types`
--
ALTER TABLE `paper_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `paper_types_name_unique` (`name`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_order_id_foreign` (`order_id`),
  ADD KEY `payments_number_index` (`number`),
  ADD KEY `payments_method_index` (`method`),
  ADD KEY `payments_token_index` (`token`),
  ADD KEY `payments_payment_type_index` (`payment_type`);

--
-- Indexes for table `pembelians`
--
ALTER TABLE `pembelians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pembelians_id_supplier_foreign` (`id_supplier`),
  ADD KEY `pembelians_status_index` (`status`),
  ADD KEY `pembelians_id_supplier_status_index` (`id_supplier`,`status`);

--
-- Indexes for table `pembelian_details`
--
ALTER TABLE `pembelian_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pembelian_details_id_pembelian_foreign` (`id_pembelian`),
  ADD KEY `pembelian_details_id_produk_foreign` (`id_produk`),
  ADD KEY `pembelian_details_variant_id_foreign` (`variant_id`),
  ADD KEY `pembelian_details_id_pembelian_id_produk_index` (`id_pembelian`,`id_produk`),
  ADD KEY `pembelian_details_id_pembelian_variant_id_index` (`id_pembelian`,`variant_id`);

--
-- Indexes for table `pengeluarans`
--
ALTER TABLE `pengeluarans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `print_files`
--
ALTER TABLE `print_files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `print_files_print_order_id_is_processed_index` (`print_order_id`,`is_processed`),
  ADD KEY `print_files_print_session_id_is_processed_index` (`print_session_id`,`is_processed`);

--
-- Indexes for table `print_orders`
--
ALTER TABLE `print_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `print_orders_order_code_unique` (`order_code`),
  ADD KEY `print_orders_paper_product_id_foreign` (`paper_product_id`),
  ADD KEY `print_orders_paper_variant_id_foreign` (`paper_variant_id`),
  ADD KEY `print_orders_status_payment_status_index` (`status`,`payment_status`),
  ADD KEY `print_orders_session_id_status_index` (`session_id`,`status`);

--
-- Indexes for table `print_sessions`
--
ALTER TABLE `print_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `print_sessions_session_token_unique` (`session_token`),
  ADD UNIQUE KEY `print_sessions_barcode_token_unique` (`barcode_token`),
  ADD KEY `print_sessions_is_active_expires_at_index` (`is_active`,`expires_at`),
  ADD KEY `print_sessions_session_token_index` (`session_token`),
  ADD KEY `print_sessions_barcode_token_index` (`barcode_token`);

--
-- Indexes for table `print_types`
--
ALTER TABLE `print_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `print_types_name_unique` (`name`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_barcode_unique` (`barcode`),
  ADD KEY `products_user_id_foreign` (`user_id`),
  ADD KEY `products_parent_id_foreign` (`parent_id`),
  ADD KEY `products_brand_id_status_index` (`brand_id`,`status`),
  ADD KEY `products_is_featured_status_index` (`is_featured`,`status`),
  ADD KEY `products_sold_count_rating_index` (`sold_count`,`rating`);
ALTER TABLE `products` ADD FULLTEXT KEY `search` (`name`,`slug`,`short_description`,`description`);

--
-- Indexes for table `product_attribute_values`
--
ALTER TABLE `product_attribute_values`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_attribute_values_parent_product_id_foreign` (`parent_product_id`),
  ADD KEY `product_attribute_values_product_id_foreign` (`product_id`),
  ADD KEY `product_attribute_values_attribute_id_foreign` (`attribute_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_categories_product_id_foreign` (`product_id`),
  ADD KEY `product_categories_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_images_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_inventories`
--
ALTER TABLE `product_inventories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_inventories_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_variants_sku_unique` (`sku`),
  ADD KEY `product_variants_product_id_is_active_index` (`product_id`,`is_active`),
  ADD KEY `product_variants_sku_is_active_index` (`sku`,`is_active`),
  ADD KEY `product_variants_stock_min_stock_threshold_index` (`stock`,`min_stock_threshold`);

--
-- Indexes for table `rekaman_stoks`
--
ALTER TABLE `rekaman_stoks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rekaman_stoks_product_id_foreign` (`product_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shipments`
--
ALTER TABLE `shipments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shipments_user_id_foreign` (`user_id`),
  ADD KEY `shipments_order_id_foreign` (`order_id`),
  ADD KEY `shipments_shipped_by_foreign` (`shipped_by`),
  ADD KEY `shipments_track_number_index` (`track_number`);

--
-- Indexes for table `shoppingcart`
--
ALTER TABLE `shoppingcart`
  ADD PRIMARY KEY (`identifier`,`instance`);

--
-- Indexes for table `slides`
--
ALTER TABLE `slides`
  ADD PRIMARY KEY (`id`),
  ADD KEY `slides_user_id_index` (`user_id`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_movements_variant_id_created_at_index` (`variant_id`,`created_at`),
  ADD KEY `stock_movements_reference_type_reference_id_index` (`reference_type`,`reference_id`),
  ADD KEY `stock_movements_reason_index` (`reason`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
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
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `variant_attributes`
--
ALTER TABLE `variant_attributes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `variant_attributes_variant_id_attribute_name_index` (`variant_id`,`attribute_name`),
  ADD KEY `variant_attributes_attribute_name_attribute_value_index` (`attribute_name`,`attribute_value`);

--
-- Indexes for table `wish_lists`
--
ALTER TABLE `wish_lists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wish_lists_product_id_foreign` (`product_id`),
  ADD KEY `wish_lists_user_id_product_id_index` (`user_id`,`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attributes`
--
ALTER TABLE `attributes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attribute_options`
--
ALTER TABLE `attribute_options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attribute_variants`
--
ALTER TABLE `attribute_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `dymantic_instagram_basic_profiles`
--
ALTER TABLE `dymantic_instagram_basic_profiles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dymantic_instagram_feed_tokens`
--
ALTER TABLE `dymantic_instagram_feed_tokens`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_bonuses`
--
ALTER TABLE `employee_bonuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_performances`
--
ALTER TABLE `employee_performances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `paper_types`
--
ALTER TABLE `paper_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pembelians`
--
ALTER TABLE `pembelians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pembelian_details`
--
ALTER TABLE `pembelian_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengeluarans`
--
ALTER TABLE `pengeluarans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `print_files`
--
ALTER TABLE `print_files`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `print_orders`
--
ALTER TABLE `print_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `print_sessions`
--
ALTER TABLE `print_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `print_types`
--
ALTER TABLE `print_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `product_attribute_values`
--
ALTER TABLE `product_attribute_values`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `product_inventories`
--
ALTER TABLE `product_inventories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rekaman_stoks`
--
ALTER TABLE `rekaman_stoks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shipments`
--
ALTER TABLE `shipments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `slides`
--
ALTER TABLE `slides`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `variant_attributes`
--
ALTER TABLE `variant_attributes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wish_lists`
--
ALTER TABLE `wish_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attribute_options`
--
ALTER TABLE `attribute_options`
  ADD CONSTRAINT `attribute_options_attribute_variant_id_foreign` FOREIGN KEY (`attribute_variant_id`) REFERENCES `attribute_variants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attribute_variants`
--
ALTER TABLE `attribute_variants`
  ADD CONSTRAINT `attribute_variants_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employee_bonuses`
--
ALTER TABLE `employee_bonuses`
  ADD CONSTRAINT `employee_bonuses_given_by_foreign` FOREIGN KEY (`given_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `employee_performances`
--
ALTER TABLE `employee_performances`
  ADD CONSTRAINT `employee_performances_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `orders_cancelled_by_foreign` FOREIGN KEY (`cancelled_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `orders_shipping_adjusted_by_foreign` FOREIGN KEY (`shipping_adjusted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `order_items_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `pembelians`
--
ALTER TABLE `pembelians`
  ADD CONSTRAINT `pembelians_id_supplier_foreign` FOREIGN KEY (`id_supplier`) REFERENCES `suppliers` (`id`);

--
-- Constraints for table `pembelian_details`
--
ALTER TABLE `pembelian_details`
  ADD CONSTRAINT `pembelian_details_id_pembelian_foreign` FOREIGN KEY (`id_pembelian`) REFERENCES `pembelians` (`id`),
  ADD CONSTRAINT `pembelian_details_id_produk_foreign` FOREIGN KEY (`id_produk`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `pembelian_details_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `print_files`
--
ALTER TABLE `print_files`
  ADD CONSTRAINT `print_files_print_order_id_foreign` FOREIGN KEY (`print_order_id`) REFERENCES `print_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `print_files_print_session_id_foreign` FOREIGN KEY (`print_session_id`) REFERENCES `print_sessions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `print_orders`
--
ALTER TABLE `print_orders`
  ADD CONSTRAINT `print_orders_paper_product_id_foreign` FOREIGN KEY (`paper_product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `print_orders_paper_variant_id_foreign` FOREIGN KEY (`paper_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `print_orders_session_id_foreign` FOREIGN KEY (`session_id`) REFERENCES `print_sessions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `product_attribute_values`
--
ALTER TABLE `product_attribute_values`
  ADD CONSTRAINT `product_attribute_values_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`),
  ADD CONSTRAINT `product_attribute_values_parent_product_id_foreign` FOREIGN KEY (`parent_product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `product_attribute_values_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD CONSTRAINT `product_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_categories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_inventories`
--
ALTER TABLE `product_inventories`
  ADD CONSTRAINT `product_inventories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rekaman_stoks`
--
ALTER TABLE `rekaman_stoks`
  ADD CONSTRAINT `rekaman_stoks_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `shipments`
--
ALTER TABLE `shipments`
  ADD CONSTRAINT `shipments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `shipments_shipped_by_foreign` FOREIGN KEY (`shipped_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `shipments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `slides`
--
ALTER TABLE `slides`
  ADD CONSTRAINT `slides_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD CONSTRAINT `stock_movements_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `variant_attributes`
--
ALTER TABLE `variant_attributes`
  ADD CONSTRAINT `variant_attributes_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wish_lists`
--
ALTER TABLE `wish_lists`
  ADD CONSTRAINT `wish_lists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `wish_lists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
