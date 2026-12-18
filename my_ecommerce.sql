-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 18, 2026 at 04:21 PM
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
-- Database: `my_ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Shoes', '2026-12-17 05:10:54', '2026-12-17 05:10:54'),
(2, 'Electronics', '2026-12-17 05:10:54', '2026-12-17 05:10:54'),
(3, 'Clothing', '2026-12-17 05:10:54', '2026-12-17 05:10:54'),
(4, 'Bags', '2026-12-17 05:10:54', '2026-12-17 05:10:54'),
(5, 'Home', '2026-12-17 05:10:54', '2026-12-17 05:10:54');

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
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_17_000001_create_categories_table', 1),
(5, '2026_12_17_000002_create_products_table', 1);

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
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `created_at`, `updated_at`) VALUES
(1, 1, 'Sneakers Black 8803075', 'agaan na everyday sneakers na gawa sa breathable 100% polyester upper at malambot na EVA foam sole para sa komportableng paglalakad buong araw.', 990.00, 5, 'products/uqE7jFUTzYlylFlPXKM5XzWOtR1JUZbMOXxFoZvC.jpg', '2026-12-17 05:36:09', '2026-12-17 05:36:09'),
(2, 1, 'CLN Bryce Lace-up Sneakers', 'Budget-friendly at malinis tingnan na puting lace-up sneakers na gawa sa PU leather, madaling bagayan ng kahit anong casual outfit.', 799.00, 5, 'products/O0twfr1lY6JLiFaDQlhVDWRvLhRgJmUA8ReKrx72.jpg', '2026-12-17 06:05:26', '2026-12-17 06:05:26'),
(3, 1, 'Sanuk Men\'s Shaka Sneakers', 'Ultralight slip-on style sneakers na may elastic no-tie laces, cotton canvas upper, at cushiony cupsole—madaling i-pack at komportable pang-travel.', 1398.00, 5, 'products/IVnOKWtfZIPirODFA6zYaZHsVg3Qabxr6TJ3denq.jpg', '2026-12-17 06:06:08', '2026-12-17 06:06:08'),
(4, 1, 'World Balance Freeman Neo M', 'Classic black lace-up sneakers na may man-made leather at suede toebox, plus durable gum rubber outsole para sa dagdag na porma at kapit.', 1899.00, 10, 'products/wZxGacIElywnHl4CgIyTMumbqoq2uEH8Ltplqm6G.jpg', '2026-12-17 06:08:06', '2026-12-17 06:08:06'),
(5, 1, 'Balance Harlow Men\'s Lifestyle Shoes', 'Versatile low-top sneakers na pinagsama ang breathable mesh at man-made leather na may puting sintas at rubber sole para sa pang-araw-araw na lakad', 1899.00, 10, 'products/iIsXXV6KpUR2U05uAWEE0lWAeDjht6gDdHiPnIes.jpg', '2026-12-17 06:10:39', '2026-12-17 06:10:39'),
(6, 1, 'Nike Uplift SC Men\'s Shoes', 'Minimalist at sleek black sneakers na may lightweight textile upper, malambot na foam midsole, at flexible forefoot grooves', 2561.25, 10, 'products/9wDcCB9vmWInri5miQceHKWUKoDFWvEeB1YXKwTz.jpg', '2026-12-17 06:12:04', '2026-12-17 06:12:04'),
(7, 1, 'adidas Team Court 2.0 STR Shoes', 'Classic court-inspired low-top sneakers na gawa sa synthetic leather, matibay at madaling punasan para sa daily casual wear.', 2650.00, 15, 'products/kHf2uW2KQzuTL8mNfyizRHTU3m2Mg1IIuHPDRetm.jpg', '2026-12-17 06:12:37', '2026-12-17 06:12:37'),
(8, 1, 'Classic court-inspired low-top sneakers na gawa sa synthetic leather, matibay at madaling punasan para sa daily casual wear.', 'Street-ready sneakers na may maaliwalas na mesh upper, responsive foam cushioning at matibay na rubber outsole.', 2663.25, 15, 'products/R7S5oIIRv61mwEw9gjnihoh6LJBfL93LqYyP8xG7.jpg', '2026-12-17 06:13:39', '2026-12-17 06:13:39'),
(9, 1, 'Clarks Solevana Sport Sneakers', 'Dinisenyo para sa matagalang tayuan at lakaran gamit ang ultra-light Solevana foam outsole, maluwag na toe-box, at PillowSoft footbed.', 3465.00, 10, 'products/K57I8cxlsM4ftq3ljAARmbCDNskJT16gNDSkzTr1.jpg', '2026-12-17 06:52:55', '2026-12-17 06:52:55'),
(10, 1, 'DC Central Leather Shoes', 'Chunky skate-inspired sneakers na gawa sa kombinasyon ng leather, nubuck, at mesh na may makapal at matibay na rubber sole.', 3483.00, 15, 'products/XUp5Zm4FjC8LeTnUW6CHMxOzyFOCYMVrrGG1tV91.jpg', '2026-12-17 06:53:34', '2026-12-17 06:53:34'),
(11, 1, 'Nike Court Heritage SL Shoes', 'tennis-style lifestyle sneakers na gawa sa perforated synthetic leather para sa magandang airflow at solid na traction.', 4039.00, 25, 'products/krNbmkNZNWUi4xW3S1cA3sgg0NmmuKmJp1kBiX6T.jpg', '2026-12-17 06:54:23', '2026-12-17 06:54:23'),
(12, 1, 'adidas Paris Shoes', 'Vintage training-inspired sneakers na may makinis na brown suede upper, iconic 3-stripes, at firm-grip rubber outsole.', 4275.00, 20, 'products/bdD4raT8oQa18TlHuUmQD0Nt5MrnOFoC1KQERORC.jpg', '2026-12-17 06:55:37', '2026-12-17 06:55:37'),
(13, 1, 'Nike Air Max Metro', 'May visible Nike Air cushioning at Cushlon 3.0 midsole para sa soft impact absorption, na may layered synthetic leather, suede, at mesh upper.', 4633.50, 10, 'products/S5Yocl7Dg7j6WG1Q4LeYVJZhhhw82rQiFace4bFU.jpg', '2026-12-17 06:56:10', '2026-12-17 06:56:10'),
(14, 1, 'Nike Dunk Low Retro Premium', 'Iconic low-top basketball lifestyle sneakers na may premium materials, plush collar padding, at classic color-blocking', 4753.50, 15, 'products/ohacwuqLJiOUXOFsZltLXLYzHylCRlAInTuYHDuR.jpg', '2026-12-17 06:56:58', '2026-12-17 06:56:58'),
(15, 1, 'Lacoste L001 Set Sneaker', 'Eleganteng 1980s tennis-inspired leather sneakers na may perforated panels, signature crocodile logo, at textured rubber outsole.', 6450.00, 10, 'products/7ZfAkMusb2LP9JJrEaQiMsrcW4fdBWGbitzHXHlP.jpg', '2026-12-17 06:57:41', '2026-12-17 06:57:41'),
(16, 1, 'Decathlon Run One Men\'s Running Shoes', 'Napakagaang beginner running at walking shoes (180g lang per shoe) na dinisenyo para sa magaan na jogging at gym workouts.', 790.00, 30, 'products/lnK805m2gd8NgHRP0EsaXUkL17SPyCecjx1QaGCu.jpg', '2026-12-17 06:58:18', '2026-12-17 06:58:18'),
(17, 1, 'Nike Promina Men\'s Walking/Training Shoes', 'May mataas na foam stack at grooved rocker outsole para sa napakalambot na cushioning sa mahabang lakaran o light training.', 3130.00, 10, 'products/CmVhNniA1q7wN76uGUdrbajxGcYmhJqOHxa4yVHn.jpg', '2026-12-17 06:58:52', '2026-12-17 06:58:52'),
(18, 1, 'World Balance Speed Runners', 'Lightweight running shoes na ginawa para sa mabilisang takbo at long-distance road runs na may breathable upper.', 3299.00, 25, 'products/xDyklyxWLxSppPm778PRIqPTsFKzvbOhs4iFLPTN.jpg', '2026-12-17 06:59:24', '2026-12-17 06:59:24'),
(19, 1, 'Nike Quest 7 Men\'s Road Running Shoes', 'Road running shoes na may dagdag na espasyo sa forefoot para sa komportableng fit at high-traction rubber outsole.', 3726.80, 20, 'products/KJmu3taoGNa9F434PGIigSGTgtXKAOUMjLgNhwyS.jpg', '2026-12-17 07:00:09', '2026-12-17 07:00:09'),
(20, 1, 'Nike Revolution 8 Men\'s Road Running Shoes', 'May mas breathable na mesh upper, malambot na foam midsole, at flexible forefoot para sa smooth at malamig sa paang pagtakbo.', 4531.00, 35, 'products/XxCZErGzbnq2DsdMy4BufcAlwcLBLdQ37Z2c4jSu.jpg', '2026-12-17 07:00:38', '2026-12-17 07:00:38'),
(21, 2, 'Wireless Bluetooth Earbuds', 'True wireless earbuds na may 10mm drivers, Active Noise Cancellation (ANC), Bluetooth 5.3, at hanggang 45 oras na total playtime kasama ang charging case.', 1295.00, 10, 'products/vZZRSVz7vWVJJuAEcFToUAM8bNUsxcLP00FtGtLj.jpg', '2026-12-18 06:38:46', '2026-12-18 06:38:46'),
(22, 2, 'Over-Ear Gaming Headset', 'Ultra-light wireless gaming headset na may dual beamforming mics, 40mm drivers, soft memory foam ear pads, at 18-hour battery life.\r\n\r\nPortable Bluetooth Speaker — JBL Go 4 – ₱2,209.00', 3795.00, 15, 'products/CKRJSQmw0GdhpfvEWi2m59PPgzAkpXKhYoKLoDsd.jpg', '2026-12-18 06:39:22', '2026-12-18 06:39:22'),
(23, 2, 'Portable Bluetooth Speaker', 'Pocket-sized IP67 waterproof at dustproof speaker na may malakas na JBL Pro Sound, built-in strap loop, at hanggang 7–9 oras na tugtugan.', 2209.00, 20, 'products/yz7TiOS4DHmMcdE3khMP2vi8WUf8Xa9TkLt1xGZ8.jpg', '2026-12-18 06:40:18', '2026-12-18 06:40:18'),
(24, 2, 'Smartwatch Fitness Tracker', 'Manipis (9.5mm) at magaan (27g) na smartwatch na may 1.82-inch AMOLED display, 24/7 health monitoring, Bluetooth calling, at multiple sports modes.', 5499.00, 20, 'products/UcJmJWF28uYQclKOQI96d1guYQU0a2dYXeyycVmy.jpg', '2026-12-18 06:41:11', '2026-12-18 06:41:11'),
(25, 2, 'Logitech G304 Lightspeed', 'Lightweight wireless gaming mouse na may HERO sensor (hanggang 12,000 DPI), 1ms response rate, at tumatagal nang hanggang 250 oras sa isang AA battery.', 1599.00, 10, 'products/5HtmR95xBJz4hSY2TdixEPmMtP76TThmULTogGbE.jpg', '2026-12-18 06:42:03', '2026-12-18 06:42:03'),
(26, 2, 'AULA F99 Wireless Mechanical Keyboard', '98% layout tri-mode keyboard (Bluetooth 5.0, 2.4GHz, USB-C) na hot-swappable, may PBT keycaps, at malaking 8000mAh battery.', 2795.00, 25, 'products/BetWcHhoCqo1HUI6EqE0RB5FPeqFUTAAck3tJejw.jpg', '2026-12-18 06:42:36', '2026-12-18 06:42:36'),
(27, 2, 'Logitech Brio 100 Full HD Webcam', '1080p plug-and-play webcam na may auto-light balance, built-in microphone, at sliding privacy shutter para sa malinaw na video calls.', 1706.00, 10, 'products/wYoofIYwYs3yjJ0CsNmGXJKEAIHr6d5AMuQ8OiX4.jpg', '2026-12-18 06:44:10', '2026-12-18 06:44:10'),
(28, 2, 'LG 27U411B-B 27\" FHD 144Hz IPS', '27-inch Full HD IPS monitor na may 144Hz refresh rate, 1ms MBR response time, at ultra-slim bezels para sa trabaho at gaming.', 6295.00, 5, 'products/Y3joRH8vxRRs0EWgWn6nXzG5yD0sn656cmvlotb7.jpg', '2026-12-18 06:45:26', '2026-12-18 06:45:26'),
(29, 2, 'SanDisk Extreme Portable SSD', 'High-speed NVMe external SSD (hanggang 1050MB/s read speed) na may IP55 water/dust resistance, 2-meter drop protection, at carabiner loop.', 10995.00, 10, 'products/cPujwmdGnig2KfZtuSWcd6asLDhkZRBaA9K79aTp.jpg', '2026-12-18 06:46:01', '2026-12-18 06:46:01'),
(30, 2, 'SanDisk Cruzer Glide 64GB USB 3.0', 'Compact retractable USB 3.0 flash drive para sa mabilis na paglilipat ng documents, photos, at videos.', 750.00, 20, 'products/p7QnKfXBZT01DajAGV9ls5kdr50EtlQHwQI0Cfum.jpg', '2026-12-18 06:47:09', '2026-12-18 06:47:09'),
(31, 2, 'Redragon GCP513 Neurolink 180mm Fan', 'USB-powered laptop cooling stand na may malaking 180mm fan at adjustable height para hindi mag-overheat ang laptop.', 1190.00, 15, 'products/8vNDkCMJ9XEUubAE04BWGUfQyadTpGoXQHCz3Aeb.jpg', '2026-12-18 06:47:41', '2026-12-18 06:47:41'),
(32, 2, 'Bavin PC007 22.5W Fast Charging', 'High-capacity 20,000mAh power bank na may built-in Type-C at Lightning cables, LED battery percentage display, at 22.5W fast charging.', 949.00, 20, 'products/VQ94JzX9H8vYVIc99pMNL29EbU6RmenrSgHJjmZm.jpg', '2026-12-18 06:48:17', '2026-12-18 06:48:17'),
(33, 2, 'UGREEN Nexode 65W GaN', 'Compact GaN wall charger na kayang mag-fast charge ng laptop, tablet, at smartphone nang sabay-sabay nang hindi umiinit nang sobra.', 989.00, 25, 'products/sNP4r5rfuztfvlOrN64ODe5iibXucNmZknxMxD3T.jpg', '2026-12-18 06:49:45', '2026-12-18 06:49:45'),
(34, 2, 'Choetech 15W Magnetic Qi Wireless Charger', 'Slim 15W Qi wireless charging pad na may magnetic alignment para sa iPhone at compatible din sa ibang wireless-charging Android phones.', 599.00, 20, 'products/yCNhbCqjOBdaWuYhGa1PQYNQIZprzVOw7YLwOgpr.jpg', '2026-12-18 06:52:05', '2026-12-18 06:52:05'),
(35, 2, 'ASUS RT-AX52', 'Dual-band Wi-Fi 6 router na may OFDMA, BSS Coloring, WPA3 security, at AiMesh support para sa mas mabilis at stable na Wi-Fi sa maraming devices.', 1995.00, 30, 'products/8rpNrnFSnlfjRyD4ELNmFSi6ZV57xIABUFkAvdK3.jpg', '2026-12-18 06:52:41', '2026-12-18 06:52:41'),
(36, 2, 'EWA RK20 26cm LED Ring Light', '10-inch dimmable USB ring light na may 3 color modes, 11 brightness levels, phone holder, at extendable tripod stand (43cm–110cm).', 215.00, 50, 'products/9L6uxzCYW5LrXmWe1a6Bo4UP96U5elE4DvdZ9zhh.jpg', '2026-12-18 06:53:14', '2026-12-18 06:53:14'),
(37, 2, 'SJCAM C300 4K Action Camera', 'Compact 4K 30fps action camera na may 6-axis stabilization, Wi-Fi connectivity, at waterproof housing para sa vlogging at outdoor adventures.', 7999.00, 35, 'products/pcEL2uII0OH801GvBuo0vnUF9k4vG3kPyEhkRUS6.jpg', '2026-12-18 06:53:52', '2026-12-18 06:53:52'),
(38, 2, 'SJCAM C300 4K Action Camera', 'Compact 4K 30fps action camera na may 6-axis stabilization, Wi-Fi connectivity, at waterproof housing para sa vlogging at outdoor adventures.', 7999.00, 35, 'products/wFeLKGlAKm2jHNLlE4I8yXVZNXVTnT5WLvsaIZLh.jpg', '2026-12-18 06:53:53', '2026-12-18 06:53:53'),
(39, 2, 'TP-Link Tapo L530E Smart Wi-Fi Bulb', 'E27 Wi-Fi smart bulb na may 16 million colors, dimmable brightness, scheduling, at voice control via Alexa o Google Assistant.', 549.00, 20, 'products/0ZKO25Jw0Pk338QvbiK3NhHvsEBBfllAMDtlDILC.jpg', '2026-12-18 06:54:28', '2026-12-18 06:54:28'),
(40, 2, 'Baken 10-inch Android 15 Tablet', ': 10-inch HD display tablet na may quad-core processor, 64GB storage (expandable), dual cameras, at 5G Wi-Fi support para sa streaming at study.', 5912.93, 15, 'products/ugJp4lMaLke5D4Buzni9SgkKjW7INui9VBhVvK1f.jpg', '2026-12-18 06:54:58', '2026-12-18 06:54:58'),
(41, 2, 'Firefly Rechargeable Mini Handy/Desk Fan', 'Compact USB-rechargeable mini fan na pwedeng ipatong sa desk o dalhin sa biyahe para sa preskong hangin kahit saan.', 249.50, 10, 'products/GH45Rhl0JXLvgoEiCG4uE9d3SPIgE2WJqoZKWH7H.jpg', '2026-12-18 06:55:33', '2026-12-18 06:55:33'),
(42, 4, 'Canvas Tote Bag with Kalesa and Manila Print in Natural', 'Ang Kultura Filipino Canvas Tote Bag ay gawa sa magaan pero matibay na canvas na may full zipper closure at dual handles, kaya safe ang gamit mo sa daily errands.', 499.00, 10, 'products/SHirdMPSO1o6DCYf7t1qzgFd3Y1dqSElMFLITUNN.jpg', '2026-12-18 07:02:21', '2026-12-18 07:02:21'),
(43, 4, 'Filipino Artisan Tote Bag', 'Ang Mestiza Filipina Artisan Tote Bag ay handwoven gamit ang Philippine textile at kasya ang hanggang 13-inch laptop, bagay sa smart-casual o opisina.', 1300.00, 15, 'products/hFl6wRHbQi0HTo6NVVjpozxxflTRMQWX3LqhAuQJ.jpg', '2026-12-18 07:03:01', '2026-12-18 07:03:01'),
(44, 4, 'Topo Designs Block Bag', 'Ang Topo Designs Block Bag 3.5L ay compact 3.5L structured tote/shoulder bag na matibay ang ripstop grid fabric para sa wallet, phone, at maliliit na essentials.', 3591.00, 5, 'products/LpkDAKfjQ4CKZQOu1cfjEuaDxUz5pmX6INmq9rM5.jpg', '2026-12-18 07:03:44', '2026-12-18 07:03:44'),
(45, 4, 'Herschel Supply Co. Herschel', 'Ang Herschel Retreat Tote 20L ay may maluwang na 20-liter capacity at clean tonal black look, sakto sa work, gym clothes, o weekend trip', 4241.00, 15, 'products/0GlqkTzYkHX3eROA96kKzLXuG7aAKmIFSUGOWbYG.jpg', '2026-12-18 07:04:23', '2026-12-18 07:04:23'),
(46, 4, 'KASLO TOTE TECH BLACK TOTEBAG 3L', 'Ang Herschel Kaslo Tote Tech ay sleek na tech-organized tote na may dedicated compartments para sa gadgets at cables, pero mas maliit ang kapasidad kaysa standard full-size tote.', 8066.00, 20, 'products/Y3iSRVWX1HdLa5qhKwN27dhSBjTuDUGsje09IhxY.jpg', '2026-12-18 07:05:28', '2026-12-18 07:05:28'),
(47, 4, 'Chantria', 'Ang Chantria Carry All Laptop Bag ay may maraming organizer pockets at convertible shoulder/crossbody strap para sa trabaho o school.', 1449.00, 20, 'products/7eSUAE7yAFhRQWB7Mb7cXcOtTWRuzHavs4fzq9Zt.jpg', '2026-12-18 07:06:07', '2026-12-18 07:06:07'),
(48, 4, 'Mossimo Elijah Black Laptop Backpack Bag', 'Ang Mossimo Elijah Black Laptop Backpack ay may padded laptop sleeve at multiple compartments sa budget-friendly na presyo, bagay sa estudyante at commuters.', 2280.00, 10, 'products/s5efipml5ynV17KGxB7L4cWBfdyRu1Pddm5a12zz.jpg', '2026-12-18 07:06:42', '2026-12-18 07:06:42'),
(49, 4, 'ProActive Waterproof', 'Ang ProActive Waterproof Laptop Sleeve ay may waterproof exterior na pumoprotekta sa 14-inch laptop kapag ipinapasok sa mas malaking bag, bagama\'t wala itong shoulder strap.', 2149.00, 15, 'products/USJ1pxzi0dygXQYqU38cILGnUBzOWV0vqBCuDkXU.jpg', '2026-12-18 07:07:17', '2026-12-18 07:07:17'),
(50, 4, 'Forte Light Backpack', 'Ang Maverick & Co. Forte Light Backpack ay feather-light business backpack na may malinis na minimalist silhouette at pinupuri sa reviews dahil magaan kahit puno.', 17613.00, 20, 'products/xI3pKAL80Ex0Sb16zn5pAoCnQdbdH0fgYN7nnVxD.jpg', '2026-12-18 07:07:44', '2026-12-18 07:07:44'),
(51, 4, 'Prada Vitello Daino Large Tote Bag', 'Ang Prada Vitello Daino Large Tote Bag ay gawa sa malambot na pebbled calfskin leather na may maluwang na interior para sa luxury everyday carry, bagama\'t mas mabigat at mas mahal kaysa nylon bags.', 41800.00, 15, 'products/2O5aacjKe9Cx01G5uc4JkiSnYSj4yFJNsYnjsTRT.jpg', '2026-12-18 07:08:22', '2026-12-18 07:08:22');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('2uLkdBudPsTq8NZK4jPHVGpMM2zc6af2mUTUlsdf', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWpQamhPbHdaTjJ0b21HbUJjeTVPOU4zWkRwdU1XUkNvUUhHOVdzciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wcm9kdWN0cy9jcmVhdGUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797521722),
('6MQSXlEJ9g8fPaJIeT9WguXPh2UiW1dwSxXObRBr', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjM3UXdRbm93bzhhNkt5dTlVZnhQUVd6ZnowdTdIeEZoZ0lSYXRkWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wcm9kdWN0cy9jcmVhdGUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797606508);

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
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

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
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
