-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 18, 2026 at 05:38 PM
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
-- Database: `triad_pos`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('owner','staff') DEFAULT 'owner',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`id`, `username`, `email`, `password_hash`, `role`, `created_at`, `updated_at`) VALUES
(1, 'Owner123', 'owner@triadcoffee.com', 'a0f3285b07c26c0dcd2191447f391170d06035e8d57e31a048ba87074f3a9a15', 'owner', '2026-03-15 17:29:59', '2026-03-15 17:29:59');

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int(11) NOT NULL,
  `msg` text NOT NULL,
  `type` enum('add','edit','remove') DEFAULT 'edit',
  `done_by` varchar(150) DEFAULT 'Owner',
  `role` enum('owner','staff') DEFAULT 'owner',
  `category` enum('sales','inventory','menu','staff','auth','system') DEFAULT 'system',
  `reference_id` int(11) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `msg`, `type`, `done_by`, `role`, `category`, `reference_id`, `created_at`) VALUES
(1, 'Sale #32 completed — ₱5.90 (Dine-In, Cash, Guest)', 'add', 'Maria Santos', 'staff', 'system', 0, '2026-03-18 19:27:02'),
(2, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 19:30:07'),
(3, 'Sale #33 completed — ₱22.00 (Dine-In, Cash, Guest)', 'add', 'Maria Santos', 'staff', 'system', 0, '2026-03-18 19:38:29'),
(4, 'Manager portal loaded', 'edit', 'Josh Estrada', 'staff', 'system', 0, '2026-03-18 19:38:47'),
(5, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 19:39:24'),
(6, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 19:43:01'),
(7, 'Menu item added: Lami nga Kape (with photo)', 'add', 'Owner', 'owner', 'menu', 24, '2026-03-18 19:43:42'),
(8, 'Menu item updated: Lami nga Kape', 'edit', 'Owner', 'owner', 'menu', 24, '2026-03-18 19:44:44'),
(9, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 19:45:20'),
(10, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 19:46:09'),
(11, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 19:47:20'),
(12, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 19:48:09'),
(13, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 19:48:50'),
(14, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 20:04:34'),
(15, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 20:05:05'),
(16, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 20:13:00'),
(17, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 20:18:41'),
(18, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 20:21:32'),
(19, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 22:33:06'),
(20, 'Staff archived: Josh Estrada', 'remove', 'Owner', 'owner', 'staff', 10, '2026-03-18 22:37:27'),
(21, 'Menu item restored: Cappuccino', 'add', 'Owner', 'owner', 'menu', 0, '2026-03-18 22:37:37'),
(22, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 22:41:28'),
(23, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 22:55:06'),
(24, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 22:55:33'),
(25, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 23:00:14'),
(26, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 23:05:31'),
(27, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 23:06:42'),
(28, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-18 23:14:38'),
(29, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-18 23:14:40'),
(30, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-18 23:14:45'),
(31, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-18 23:14:45'),
(32, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-18 23:14:46'),
(33, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-18 23:14:47'),
(34, 'Staff login: Maria Santos (Shift Lead)', 'edit', 'Maria Santos', 'staff', 'auth', 0, '2026-03-18 23:15:12'),
(35, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 23:15:30'),
(36, 'Darkfruit Blend 250g marked out of stock', 'edit', 'Owner', 'owner', 'inventory', 17, '2026-03-18 23:15:47'),
(37, 'Menu item restored: Darkfruit Blend 250g', 'add', 'Owner', 'owner', 'menu', 0, '2026-03-18 23:16:44'),
(38, 'Menu item added: pandesal-sal (with photo)', 'add', 'Owner', 'owner', 'menu', 25, '2026-03-18 23:17:29'),
(39, 'Menu item updated: pandesal-sal', 'edit', 'Owner', 'owner', 'menu', 25, '2026-03-18 23:17:54'),
(40, 'pandesal-sal set unavailable', 'edit', 'Owner', 'owner', 'menu', 25, '2026-03-18 23:18:08'),
(41, 'pandesal-sal set available', 'edit', 'Owner', 'owner', 'menu', 25, '2026-03-18 23:18:10'),
(42, 'Menu item archived: pandesal-sal', 'remove', 'Owner', 'owner', 'menu', 25, '2026-03-18 23:18:12'),
(43, 'Menu item archived: IYOOOT!!', 'remove', 'Owner', 'owner', 'menu', 23, '2026-03-18 23:18:18'),
(44, 'Menu item archived: IYOT', 'remove', 'Owner', 'owner', 'menu', 22, '2026-03-18 23:18:20'),
(45, 'Menu item updated: Espresso Beans 250g', 'edit', 'Owner', 'owner', 'menu', 19, '2026-03-18 23:20:45'),
(46, 'Menu item updated: Espresso Beans 250g', 'edit', 'Owner', 'owner', 'menu', 19, '2026-03-18 23:20:56'),
(47, 'Menu item updated: Espresso Beans 250g', 'edit', 'Owner', 'owner', 'menu', 19, '2026-03-18 23:21:37'),
(48, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 23:27:30'),
(49, 'Menu item updated: Espresso Beans 250g', 'edit', 'Owner', 'owner', 'menu', 19, '2026-03-18 23:27:38'),
(50, 'Menu item updated: Darkfruit Blend 250g', 'edit', 'Owner', 'owner', 'menu', 17, '2026-03-18 23:27:46'),
(51, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-18 23:30:37'),
(52, 'Menu item updated: Darkfruit Blend 250g', 'edit', 'Owner', 'owner', 'menu', 17, '2026-03-18 23:30:55'),
(53, 'Staff login: Maria Santos (Shift Lead)', 'edit', 'Maria Santos', 'staff', 'auth', 0, '2026-03-19 00:07:53'),
(54, 'Staff login: Maria Santos (Shift Lead)', 'edit', 'Maria Santos', 'staff', 'auth', 0, '2026-03-19 00:09:48'),
(55, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-19 00:11:27'),
(56, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-19 00:19:55'),
(57, 'Darkfruit Blend 250g set available', 'edit', 'Owner', 'owner', 'menu', 17, '2026-03-19 00:20:07'),
(58, 'Inventory restocked: Espresso Beans 250g +10 cups', 'add', 'Owner', 'owner', 'inventory', 19, '2026-03-19 00:33:27'),
(59, 'Inventory restocked: Espresso Beans 250g +10 cups', 'add', 'Owner', 'owner', 'inventory', 19, '2026-03-19 00:33:36'),
(60, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-19 00:34:17'),
(61, 'Staff login: Maria Santos (Shift Lead)', 'edit', 'Maria Santos', 'staff', 'auth', 0, '2026-03-19 00:36:20'),
(62, 'Sale #34 completed — ₱4.35 (Dine-In, Cash, Guest)', 'add', 'Maria Santos', 'staff', 'system', 0, '2026-03-19 00:36:27'),
(63, 'Order #33 archived — ₱22.00 (Guest)', 'remove', 'Maria Santos', 'staff', 'sales', 33, '2026-03-19 00:36:41'),
(64, 'Order #33 archived — ₱22.00 (Guest)', 'remove', 'Maria Santos', 'staff', 'sales', 33, '2026-03-19 00:38:25'),
(65, 'Order #13 archived — ₱22.00 (Guest)', 'remove', 'Maria Santos', 'staff', 'sales', 13, '2026-03-19 00:38:40'),
(66, 'Staff login: Maria Santos (Shift Lead)', 'edit', 'Maria Santos', 'staff', 'auth', 0, '2026-03-19 00:40:59'),
(67, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-19 00:42:32'),
(68, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-19 00:43:51'),
(69, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-19 00:46:25'),
(70, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-19 00:46:26'),
(71, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-19 00:50:49'),
(72, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-19 00:53:27'),
(73, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-19 00:54:14'),
(74, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-19 00:56:47'),
(75, 'Added: Test', 'add', 'Josh Estrada', 'owner', 'inventory', 0, '2026-03-19 00:57:13'),
(76, 'Staff login: Maria Santos (Shift Lead)', 'edit', 'Maria Santos', 'staff', 'auth', 0, '2026-03-19 00:58:34'),
(77, 'Staff login: Maria Santos (Shift Lead)', 'edit', 'Maria Santos', 'staff', 'auth', 0, '2026-03-19 01:00:42'),
(78, 'Manager portal loaded', 'edit', 'Josh Estrada', 'owner', 'system', 0, '2026-03-19 01:22:24'),
(79, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-19 01:24:35'),
(80, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-19 01:25:58'),
(81, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-19 01:26:52'),
(82, 'Staff login: Maria Santos (Shift Lead)', 'edit', 'Maria Santos', 'staff', 'auth', 0, '2026-03-19 01:32:07'),
(83, 'Owner logged in: Owner', 'edit', 'Owner', 'owner', 'auth', 0, '2026-03-19 01:33:04'),
(84, 'Darkfruit Blend 250g set unavailable', 'edit', 'Owner', 'owner', 'menu', 17, '2026-03-19 01:33:13');

-- --------------------------------------------------------

--
-- Table structure for table `inventory_log`
--

CREATE TABLE `inventory_log` (
  `id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `action` enum('restock','deduct','set_out') DEFAULT 'restock',
  `qty_change` int(11) DEFAULT 0,
  `qty_after` int(11) DEFAULT 0,
  `note` text DEFAULT NULL,
  `done_by` varchar(150) DEFAULT 'Owner',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `inventory_log`
--

INSERT INTO `inventory_log` (`id`, `menu_id`, `action`, `qty_change`, `qty_after`, `note`, `done_by`, `created_at`) VALUES
(1, 20, 'restock', 10, 12, '', 'Josh Estrada', '2026-03-15 18:46:34'),
(2, 18, 'restock', 3, 6, '', 'Josh Estrada', '2026-03-15 18:47:34'),
(3, 18, 'restock', 5, 11, '', 'Josh Estrada', '2026-03-15 18:47:40'),
(4, 19, 'restock', 3, 5, '', 'Josh Estrada', '2026-03-15 18:47:58'),
(5, 19, 'restock', 3, 8, '', 'Josh Estrada', '2026-03-15 18:48:08'),
(6, 18, 'restock', 3, 14, '', 'Josh Estrada', '2026-03-15 18:48:31'),
(7, 18, 'restock', 10, 24, '', 'Josh Estrada', '2026-03-15 18:48:40'),
(8, 18, 'restock', 3, 8, '', 'Josh Estrada', '2026-03-15 18:48:49'),
(9, 18, 'restock', 1, 5, '', 'Josh Estrada', '2026-03-15 18:49:27'),
(10, 18, 'restock', 3, 8, '', 'Josh Estrada', '2026-03-15 18:50:16'),
(11, 18, 'restock', 20, 27, '', 'Josh Estrada', '2026-03-15 18:50:56'),
(12, 18, 'restock', 5, 11, '', 'Josh Estrada', '2026-03-15 18:52:00'),
(13, 20, 'restock', 19, 31, '', 'Josh Estrada', '2026-03-17 01:41:58'),
(14, 15, 'deduct', -1, 11, 'Deducted from sale #11', 'Owner', '2026-03-17 19:25:25'),
(15, 15, 'deduct', -1, 10, 'Deducted from sale #20', 'Owner', '2026-03-17 21:35:40'),
(16, 19, 'deduct', -8, 0, 'Deducted from sale #22', 'Owner', '2026-03-18 18:17:01'),
(17, 17, 'deduct', -14, 0, 'Deducted from sale #23', 'Owner', '2026-03-18 18:36:45'),
(18, 18, 'deduct', -11, 0, 'Deducted from sale #24', 'Owner', '2026-03-18 18:37:51'),
(19, 17, 'restock', 55, 55, '', 'Josh Estrada', '2026-03-18 18:44:22'),
(20, 19, 'restock', 10, 10, '', 'Josh Estrada', '2026-03-18 18:44:29'),
(21, 18, 'restock', 10, 10, '', 'Josh Estrada', '2026-03-18 18:44:32'),
(22, 19, 'deduct', -10, 0, 'Deducted from sale #26', 'Owner', '2026-03-18 18:45:03'),
(23, 18, 'deduct', -1, 9, 'Deducted from sale #27', 'Owner', '2026-03-18 18:48:44'),
(24, 18, 'deduct', -9, 0, 'Deducted from sale #28', 'Owner', '2026-03-18 18:48:54'),
(25, 20, 'deduct', -2, 29, 'Deducted from sale #29', 'Owner', '2026-03-18 19:01:31'),
(26, 17, 'set_out', 0, 0, 'Manually set out of stock', 'Owner', '2026-03-18 23:15:47'),
(27, 19, 'restock', 10, 0, '', 'Owner', '2026-03-19 00:33:27'),
(28, 19, 'restock', 10, 10, '', 'Owner', '2026-03-19 00:33:36');

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `category` varchar(50) NOT NULL,
  `type` enum('manual','stock') DEFAULT 'manual',
  `qty` int(11) DEFAULT 999,
  `threshold` int(11) DEFAULT 0,
  `unit` varchar(20) DEFAULT 'cups',
  `price` decimal(10,2) DEFAULT 0.00,
  `cost` decimal(10,2) DEFAULT 0.00,
  `available` tinyint(1) DEFAULT 1,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id`, `name`, `category`, `type`, `qty`, `threshold`, `unit`, `price`, `cost`, `available`, `description`, `image_path`, `created_at`, `updated_at`) VALUES
(1, 'Caramel Latte', 'hot-coffee', 'manual', 999, 0, 'cups', 3.95, 0.00, 1, 'Rich espresso with smooth caramel & steamed milk', '../assets/assets/image/CaramelLatte.png', '2026-03-15 17:29:59', '2026-03-19 01:06:17'),
(2, 'Americano', 'hot-coffee', 'manual', 999, 0, '0', 3.10, 0.00, 1, 'Americano: Espresso diluted with hot water, bold and smooth.\nCappuccino: Equal parts espresso, steamed milk, and foam, creamy and rich.', '../assets/assets/image/americano.jpeg', '2026-03-15 17:29:59', '2026-03-19 01:04:25'),
(3, 'Cappuccino', 'hot-coffee', 'manual', 999, 0, 'cups', 3.50, 0.00, 1, 'Espresso with velvety steamed milk & light foam', '../assets/assets/image/Cappuccino.jpeg', '2026-03-18 19:26:40', '2026-03-19 01:03:19'),
(4, 'Mocha Latte', 'hot-coffee', 'manual', 999, 0, 'cups', 3.75, 0.00, 1, 'Espresso blended with rich chocolate & steamed milk', '../assets/assets/image/mochaLatte.jpg', '2026-03-15 17:29:59', '2026-03-19 01:15:33'),
(5, 'Matcha Latte', 'hot-coffee', 'manual', 999, 0, 'cups', 3.85, 0.00, 1, 'Earthy matcha whisked into warm steamed milk', '../assets/assets/image/matchaLatte.jpg', '2026-03-15 17:29:59', '2026-03-19 01:12:35'),
(6, 'Golden Turmeric Latte', 'hot-coffee', 'manual', 999, 0, 'cups', 2.40, 0.00, 1, 'Warm turmeric blend with honey & steamed milk', '../assets/assets/image/Golden Turmeric Latte.jpg', '2026-03-15 17:29:59', '2026-03-19 01:10:36'),
(7, 'Iced Latte', 'iced-coffee', 'manual', 999, 0, 'cups', 3.80, 0.00, 1, 'Double espresso over ice with cold fresh milk', '../assets/assets/image/icedLatte.jpg', '2026-03-15 17:29:59', '2026-03-19 01:11:13'),
(8, 'Vanilla Cold Brew', 'iced-coffee', 'manual', 999, 0, 'cups', 3.95, 0.00, 1, 'Cold-brewed coffee infused with sweet vanilla', '../assets/assets/image/vanila cold brew.jpg', '2026-03-15 17:29:59', '2026-03-19 01:15:00'),
(9, 'Single Espresso', 'espresso', 'manual', 999, 0, 'shots', 2.20, 0.00, 1, 'Single pulled shot of our house espresso blend', NULL, '2026-03-15 17:29:59', '2026-03-15 17:29:59'),
(10, 'Double Espresso', 'espresso', 'manual', 999, 0, 'shots', 2.95, 0.00, 1, 'Double shot of our signature espresso — intense', '../assets/assets/image/doubleEspresso.jpg', '2026-03-15 17:29:59', '2026-03-19 01:09:04'),
(11, 'Mocha Frappe', 'frappe', 'manual', 999, 0, 'cups', 4.25, 0.00, 1, 'Blended espresso, chocolate & ice topped with cream', '../assets/assets/image/Mocha Frappe.jpg', '2026-03-15 17:29:59', '2026-03-19 01:20:09'),
(12, 'Caramel Frappe', 'frappe', 'manual', 999, 0, 'cups', 4.35, 0.00, 1, 'Caramel drizzle blended with espresso & creamy ice', '../assets/assets/image/caramelFrappe.jpg', '2026-03-15 17:29:59', '2026-03-19 01:05:41'),
(13, 'Matcha Latte (Iced)', 'tea', 'manual', 999, 0, 'cups', 3.85, 0.00, 1, 'Ceremonial matcha whisked into cold milk over ice', '../assets/assets/image/matchaLatte(iced).jpg', '2026-03-15 17:29:59', '2026-03-19 01:12:18'),
(14, 'Classic Black Tea', 'tea', 'manual', 999, 0, 'cups', 2.50, 0.00, 1, 'Smooth black tea brewed from whole leaves', NULL, '2026-03-15 17:29:59', '2026-03-15 17:29:59'),
(15, 'Butter Croissant', 'pastries', 'stock', 10, 8, 'pcs', 2.40, 45.00, 1, 'Buttery, flaky croissant baked fresh daily', '../assets/assets/image/Butter Croissant.jpg', '2026-03-15 17:29:59', '2026-03-19 01:16:23'),
(16, 'Chocolate Muffin', 'pastries', 'stock', 8, 6, 'pcs', 2.80, 38.00, 1, 'Double chocolate muffin, moist and rich', '../assets/assets/image/ChocolateMuffin.jpg', '2026-03-15 17:29:59', '2026-03-19 01:07:09'),
(17, 'Darkfruit Blend 250g', 'beans', 'stock', 10, 5, 'bags', 8.99, 150.00, 0, 'Complex dark fruit notes, medium roast 250g', '../assets/assets/image/DarkFruitblend.jpg', '2026-03-15 17:29:59', '2026-03-19 01:33:13'),
(18, 'Mono Blend 250g', 'beans', 'stock', 0, 7, '0', 9.50, 20.00, 1, '0', '../assets/assets/image/monoblend.jpg', '2026-03-15 17:29:59', '2026-03-19 01:13:49'),
(19, 'Espresso Beans 250g', 'beans', 'stock', 10, 5, 'cups', 10.99, 310.00, 1, '0', '../assets/assets/image/Espresso Beans.jpg', '2026-03-15 17:29:59', '2026-03-19 01:09:50'),
(20, 'House Blend 250g', 'beans', 'stock', 29, 5, 'bags', 8.99, 2.00, 1, 'Our signature house blend, smooth & consistent 250g', NULL, '2026-03-15 17:29:59', '2026-03-18 19:01:31'),
(26, 'Test', 'hot-coffee', 'manual', 999, 0, 'cups', 0.00, 0.00, 1, '', '../assets/assets/image/americano.png', '2026-03-19 00:57:13', '2026-03-19 00:59:50');

-- --------------------------------------------------------

--
-- Table structure for table `menu_archive`
--

CREATE TABLE `menu_archive` (
  `id` int(11) NOT NULL,
  `original_id` int(11) DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `type` varchar(10) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `threshold` int(11) DEFAULT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `archived_on` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `customer` varchar(150) DEFAULT 'Guest',
  `cashier` varchar(150) DEFAULT NULL,
  `order_type` enum('dine-in','takeout') DEFAULT 'dine-in',
  `payment` enum('cash','gcash','paymaya','ewallet') DEFAULT 'cash',
  `persons` int(11) DEFAULT 1,
  `subtotal` decimal(10,2) DEFAULT 0.00,
  `tax` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) DEFAULT 0.00,
  `status` enum('completed','refunded') DEFAULT 'completed',
  `created_at` datetime DEFAULT current_timestamp(),
  `refunded_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_items`
--

CREATE TABLE `sale_items` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `menu_id` int(11) DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `qty` int(11) DEFAULT 1,
  `price` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `role` enum('Barista','Cashier','Shift Lead','Manager') DEFAULT 'Barista',
  `pin` char(4) NOT NULL,
  `schedule` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `joined_date` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `first_name`, `last_name`, `email`, `phone`, `role`, `pin`, `schedule`, `status`, `joined_date`, `created_at`, `updated_at`) VALUES
(1, 'Maria', 'Santos', 'maria@triadcoffee.com', '0912-345-6789', 'Shift Lead', '1234', 'Mon–Fri · 7AM–3PM', 'active', '2024-01-15', '2026-03-15 17:29:59', '2026-03-17 01:42:50'),
(4, 'Josh', 'Estrada', 'josh@triadcoffee.com', '0998-765-4321', 'Manager', '0000', 'Mon–Fri · 7AM–3PM', 'active', '2023-11-01', '2026-03-15 17:29:59', '2026-03-15 17:29:59'),
(5, 'Lena', 'Gomez', 'lena@triadcoffee.com', '0909-876-5432', 'Barista', '4567', 'Wed–Sun · 7AM–3PM', 'inactive', '2024-06-20', '2026-03-15 17:29:59', '2026-03-15 17:29:59'),
(6, 'Rico', 'Dela Cruz', 'rico@triadcoffee.com', '0906-543-2109', 'Cashier', '5678', 'Weekends Only', 'active', '2024-08-05', '2026-03-15 17:29:59', '2026-03-15 17:29:59'),
(7, 'Maria', 'Santos', 'maria@triadcoffee.com', '0912-345-6789', 'Shift Lead', '1234', 'Mon–Fri · 7AM–3PM', 'active', '2024-01-15', '2026-03-18 19:26:40', '2026-03-18 19:26:40'),
(8, 'Carlos', 'Reyes', 'carlos@triadcoffee.com', '0917-234-5678', 'Barista', '2345', 'Tue–Sat · 7AM–3PM', 'inactive', '2024-03-02', '2026-03-18 19:26:40', '2026-03-18 20:13:18'),
(9, 'Ana', 'Cruz', 'ana@triadcoffee.com', '0923-456-7890', 'Cashier', '3456', 'Mon–Fri · 3PM–11PM', 'active', '2024-04-10', '2026-03-18 19:26:40', '2026-03-18 20:18:48'),
(11, 'Lena', 'Gomez', 'lena@triadcoffee.com', '0909-876-5432', 'Barista', '4567', 'Wed–Sun · 7AM–3PM', 'inactive', '2024-06-20', '2026-03-18 19:26:40', '2026-03-18 19:26:40'),
(12, 'Rico', 'Dela Cruz', 'rico@triadcoffee.com', '0906-543-2109', 'Cashier', '5678', 'Weekends Only', 'active', '2024-08-05', '2026-03-18 19:26:40', '2026-03-18 19:26:40');

-- --------------------------------------------------------

--
-- Table structure for table `staff_archive`
--

CREATE TABLE `staff_archive` (
  `id` int(11) NOT NULL,
  `original_id` int(11) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `pin` char(4) DEFAULT NULL,
  `schedule` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `joined_date` date DEFAULT NULL,
  `archived_on` datetime DEFAULT current_timestamp(),
  `image_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_archive`
--

INSERT INTO `staff_archive` (`id`, `original_id`, `first_name`, `last_name`, `email`, `phone`, `role`, `pin`, `schedule`, `status`, `joined_date`, `archived_on`, `image_path`) VALUES
(1, 3, 'Ana', 'Cruz', 'ana@triadcoffee.com', '0923-456-7890', 'Cashier', '3456', 'Mon–Fri · 3PM–11PM', 'active', '2024-04-10', '2026-03-15 18:45:51', NULL),
(2, 2, 'Carlos', 'Reyes', 'carlos@triadcoffee.com', '0917-234-5678', 'Barista', '2345', 'Tue–Sat · 7AM–3PM', 'active', '2024-03-02', '2026-03-17 01:43:48', NULL),
(3, 10, 'Josh', 'Estrada', 'josh@triadcoffee.com', '0998-765-4321', 'Manager', '0000', 'Mon–Fri · 7AM–3PM', 'active', '2023-11-01', '2026-03-18 22:37:27', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_done_by` (`done_by`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `inventory_log`
--
ALTER TABLE `inventory_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_archive`
--
ALTER TABLE `menu_archive`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff_archive`
--
ALTER TABLE `staff_archive`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `inventory_log`
--
ALTER TABLE `inventory_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `menu_archive`
--
ALTER TABLE `menu_archive`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `sale_items`
--
ALTER TABLE `sale_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `staff_archive`
--
ALTER TABLE `staff_archive`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD CONSTRAINT `sale_items_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
