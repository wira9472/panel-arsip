-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 03, 2026 at 03:59 PM
-- Server version: 12.2.2-MariaDB
-- PHP Version: 8.5.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `panel_arsip`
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

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-livewire-rate-limiter:056fc329aaaa757d31db450f525da23fde4d1b36', 'i:1;', 1772524419),
('laravel-cache-livewire-rate-limiter:056fc329aaaa757d31db450f525da23fde4d1b36:timer', 'i:1772524419;', 1772524419),
('laravel-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3', 'i:1;', 1772517427),
('laravel-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3:timer', 'i:1772517427;', 1772517427),
('laravel-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:66:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:15:\"view_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:19:\"view_any_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:17:\"create_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:17:\"update_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:18:\"restore_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:22:\"restore_any_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:20:\"replicate_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:18:\"reorder_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:17:\"delete_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:21:\"delete_any_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:23:\"force_delete_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:27:\"force_delete_any_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:13:\"view_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:17:\"view_any_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:15:\"create_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:15:\"update_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:16:\"restore_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:20:\"restore_any_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:18:\"replicate_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:16:\"reorder_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:15:\"delete_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:19:\"delete_any_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:21:\"force_delete_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:25:\"force_delete_any_employee\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:9:\"view_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:13:\"view_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:11:\"create_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:11:\"update_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:11:\"delete_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:15:\"delete_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:9:\"view_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:13:\"view_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:11:\"create_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:11:\"update_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:12:\"restore_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:16:\"restore_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:14:\"replicate_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:12:\"reorder_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:11:\"delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:15:\"delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:17:\"force_delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:21:\"force_delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:18:\"view_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:22:\"view_any_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:20:\"create_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:20:\"update_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:21:\"restore_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:25:\"restore_any_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:23:\"replicate_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:21:\"reorder_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:20:\"delete_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:24:\"delete_any_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:26:\"force_delete_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:30:\"force_delete_any_surat::keluar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:17:\"view_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:21:\"view_any_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:19:\"create_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:19:\"update_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:20:\"restore_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:24:\"restore_any_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:22:\"replicate_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:20:\"reorder_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:19:\"delete_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:23:\"delete_any_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:25:\"force_delete_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:29:\"force_delete_any_surat::masuk\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}}s:5:\"roles\";a:2:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:11:\"super_admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:14:\"Operator Surat\";s:1:\"c\";s:3:\"web\";}}}', 1772548874);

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
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `head_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `head_id`, `created_at`, `updated_at`) VALUES
(1, 'Sub Bagian Umum dan Keuangan', 1, '2026-03-02 02:45:26', '2026-03-02 22:42:26'),
(2, 'Seksi Pemerintahan', 4, '2026-03-02 03:44:57', '2026-03-02 03:44:57'),
(3, 'Seksi Ketenteraman dan Ketertiban', NULL, '2026-03-02 03:44:57', '2026-03-02 03:44:57'),
(4, 'Subbagian Perencanaan', NULL, '2026-03-02 03:44:57', '2026-03-02 22:42:07'),
(5, 'Seksi Pembangunan', NULL, '2026-03-02 22:42:47', '2026-03-02 22:42:47'),
(6, 'Seksi Pelayanan Administrasi Terpadu Kecamatan', NULL, '2026-03-02 22:43:24', '2026-03-02 22:43:24'),
(7, 'Sekretariat', NULL, '2026-03-02 22:44:47', '2026-03-02 22:44:47'),
(8, 'SKPD', NULL, '2026-03-02 22:45:05', '2026-03-02 22:47:08');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nip` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `nip`, `name`, `position`, `department_id`, `created_at`, `updated_at`, `user_id`) VALUES
(1, '198804012010011004', 'Dewa Putu Wira Hadi', 'Kepala Sub ', 1, '2026-03-02 02:44:47', '2026-03-02 02:56:28', 1),
(2, '112233', 'sdsdsdsdsdsds', 'sdsdsdsd', 1, '2026-03-02 03:03:23', '2026-03-02 23:31:39', 2),
(3, '198001012005011001', 'Dewa Wira', 'Sekretaris Camat', NULL, '2026-03-02 03:44:57', '2026-03-02 03:44:57', 3),
(4, '198202022008011002', 'Putu Agus', 'Kasi Pemerintahan', 2, '2026-03-02 03:44:57', '2026-03-02 03:44:57', 4),
(5, '198503032010012003', 'Kadek Ayu', 'Kasubag Umum dan Kepegawaian', 4, '2026-03-02 03:44:57', '2026-03-02 03:44:57', 5),
(6, '12345', 'admin', 'assassa', 7, '2026-03-02 23:14:20', '2026-03-02 23:14:20', 7);

-- --------------------------------------------------------

--
-- Table structure for table `employee_surat_tugas`
--

CREATE TABLE `employee_surat_tugas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `surat_tugas_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_surat_tugas`
--

INSERT INTO `employee_surat_tugas` (`id`, `surat_tugas_id`, `employee_id`) VALUES
(1, 1, 1);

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
-- Table structure for table `instansi`
--

CREATE TABLE `instansi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_instansi` varchar(255) NOT NULL,
  `singkatan` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telepon` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `nama_camat` varchar(255) DEFAULT NULL,
  `nip_camat` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instansi`
--

INSERT INTO `instansi` (`id`, `nama_instansi`, `singkatan`, `logo`, `alamat`, `email`, `telepon`, `website`, `nama_camat`, `nip_camat`, `created_at`, `updated_at`) VALUES
(1, 'Pemerintah Kecamatan Sukasada', 'Kec. Sukasada', 'logo-instansi/01KJQ84J3PGRK0G2CTVW5BT5FZ.png', 'Jalan Jelantik ginsir no 81', 'kantorcamatsukasada@gmail.com', '081246035998', 'https://sukasada.bulelengkab.go.id/', 'I KOMANG BUDIARSANA, SE', '198804012010011004', '2026-03-02 04:24:59', '2026-03-02 22:40:37');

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
-- Table structure for table `kode_klasifikasi`
--

CREATE TABLE `kode_klasifikasi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(255) NOT NULL,
  `nama` text NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kode_klasifikasi`
--

INSERT INTO `kode_klasifikasi` (`id`, `kode`, `nama`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, '000', 'UMUM', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(2, '000.1', 'KETATAUSAHAAN DAN KERUMAHTANGGAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(3, '000.1.1', 'Telekomunikasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(4, '000.1.10', 'Ketertiban dan Keamanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(5, '000.1.11', 'Administrasi Pengelolaan Parkir', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(6, '000.1.12', 'Administrasi Pakaian Dinas Pegawai, Satpam, Petugas Kebersihan dan Pegawai lainnya', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(7, '000.1.2', 'Perjalanan Dinas Dalam Negeri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(8, '000.1.3', 'Perjalanan Dinas Luar Negeri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(9, '000.1.4', 'Penggunaan Fasilitas Kantor (antara lain: Permintaan dan penggunaan ruang, gedung, kendaraan, wisma, rumah dinas dan fasilitas kantor lainnya)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(10, '000.1.5', 'Rapat pimpinan antara lain: Notula/Risalah Rapat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(11, '000.1.6', 'Penyediaan Konsumsi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(12, '000.1.7', 'Pengurusan Kendaraan Dinas', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(13, '000.1.8', 'Pemeliharaan Gedung, Taman dan Peralatan Kantor', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(14, '000.1.9', 'Pengelolaan Jaringan Listrik, Air, Telepon dan Komputer', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(15, '000.2', 'PERLENGKAPAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(16, '000.2.1', 'Inventarisasi dan Penyimpanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(17, '000.2.2', 'Pemeliharaan peralatan kantor', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(18, '000.2.3', 'Distribusi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(19, '000.2.4', 'Penghapusan Barang Milik Daerah antara lain: Keputusan Pembentukan Tim, Berita Acara Penghapusan Barang Milik Daerah, Daftar Barang yang dihapuskan, Laporan Hasil Pelaksanaan Penghapusan BMD termasuk didalamnya proses lelang penghapusan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(20, '000.2.5', 'Pengelolaan Database Barang Milik Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(21, '000.3', 'PENGADAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(22, '000.3.1', 'Rencana pengadaan Barang dan jasa (antara lain: : Identifikasi dan analisis kebutuhan barang/jasa, penyusunan dan penetapan rencana penganggaran pengadaan, penetapan kebijakan umum, penyusunan kerangka Acuan Kerja (KAK), Pengumuman Rencana Umum Pengadaan)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(23, '000.3.2', 'Pengadaan Langsung (antara lain: persiapan pemilihan penyedia, pelaksanaan pemilihan penyedia, penandatanganan kontrak, pelaksanaan kontrak)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(24, '000.3.3', 'Pengadaan Tidak Langsung/Lelang (antara lain: persiapan pemilihan penyedia, pelaksanaan pemilihan penyedia, penandatanganan kontrak, pelaksanaan kontrak)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(25, '000.3.4', 'Swakelola (antara lain: perencanaan, pelaksanaan dan evaluasi)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(26, '000.3.5', 'Pengolahan Sistem Informasi Pengadaan antara lain : Data base pengguna sistem informasi pengadaan barang/jasa, Data Base kontrak, Data Base Pengadaan Barang/jasa', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(27, '000.3.6', 'Monitoring dan evaluasi pelaksanaan kebijakan dan pelaksanaan pengadaan antara lain: Laporan Hasil Monitoring, Laporan hasil evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(28, '000.4', 'PERPUSTAKAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(29, '000.4.1', 'Kebijakan di bidang Perpustakaan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(30, '000.4.10', 'Konservasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(31, '000.4.11', 'Reprografi (Mikrofilm, Reproduksi Foto)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(32, '000.4.12', 'Transformasi Digital', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(33, '000.4.13', 'Kurasi Digital', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(34, '000.4.14', 'Pengembangan Perpustakaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(35, '000.4.2', 'Deposit Bahan Pustaka', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(36, '000.4.3', 'Koleksi Pustaka', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(37, '000.4.4', 'Pengolahan Bahan Pustaka', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(38, '000.4.5', 'Pangkalan Data Katalog Koleksi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(39, '000.4.6', 'Layanan Perpustakaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(40, '000.4.7', 'Kerjasama Perpustakaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(41, '000.4.8', 'Pengembangan Implementasi Teknologi Informasi Perpustakaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(42, '000.4.9', 'Pangkalan Data Layanan Perpustakaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(43, '000.5', 'KEARSIPAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(44, '000.5.1', 'Kebijakan di bidang kearsipan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(45, '000.5.10', 'Jasa Kearsipan (antara lain konsultasi kearsipan, manual kearsipan, penataan arsip, otomasi kearsipan, penyimpanan arsip, perawatan dan pemeliharaan arsip)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(46, '000.5.11', 'Pengelolaan SIKN dan JIKN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(47, '000.5.12', 'Pelindungan dan penyelamatan arsip akibat bencana', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(48, '000.5.13', 'Penyelamatan arsip Perangkat Daerah digabung dan/atau dibubarkan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(49, '000.5.14', 'Penerbitan izin penggunaan arsip yang bersifat tertutup', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(50, '000.5.15', 'Pengawasan Kearsipan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(51, '000.5.2', 'Pembinaan Kearsipan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(52, '000.5.3', 'Pengelolaan Arsip Dinamis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(53, '000.5.4', 'Program Arsip Vital (antara lain: Identifikasi Arsip Vital, Perlindungan dan Pengamanan Arsip Vital, Penyelamatan Arsip Vital dan Pemulihan Arsip Vital)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(54, '000.5.5', 'Pengelolaan Arsip Terjaga (antara lain: Daftar Identifikasi Arsip Terjaga, Daftar Berkas Arsip Terjaga, Daftar Isi Berkas Arsip Terjaga, Surat Penetapan Autentifikasi Arsip Terjaga, Surat Penyerahan Arsip Terjaga, Daftar Salinan Autentik Arsip Terjaga, Berita Acara Penyerahan Salinan Autentik Arsip Terjaga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(55, '000.5.6', 'Penyusutan Arsip', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(56, '000.5.7', 'Alih Media Arsip (antara lain: Kebijakan alih media, Autentikasi, Berita Acara, Daftar Arsip yang alih mediakan)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(57, '000.5.8', 'Data Base Pengelolaan Arsip Dinamis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(58, '000.5.9', 'Pengelolaan Arsip Statis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(59, '000.6', 'PERSANDIAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(60, '000.6.1', 'Kebijakan di bidang Persandian yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(61, '000.6.2', 'Pengamanan persandian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(62, '000.6.3', 'Pengkajian persandian: Kriptografi, Peralatan Sandi, Komunikasi Sandi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(63, '000.6.4', 'Pembinaan dan Pengendalian Persandian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(64, '000.6.5', 'Layanan Sertifikasi Elektronik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(65, '000.7', 'PERENCANAAN PEMBANGUNAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(66, '000.7.1', 'Musyawarah Perencanaan Pembangunan/Musrenbang', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(67, '000.7.2', 'Perencanaan Pembangungan Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(68, '000.7.3', 'Koordinasi dan Sinkronisasi Perencanaan Pembangunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(69, '000.7.4', 'Konsultasi Perencanaan Pembangunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(70, '000.7.5', 'Pemantauan, Evaluasi, Penilaian, dan Pelaporan Perencanaan Pembangunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(71, '000.7.6', 'Aksi Strategis Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(72, '000.7.7', 'Perencanaan Pendanaan Pembangunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(73, '000.8', 'ORGANISASI DAN TATA LAKSANA', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(74, '000.8.1', 'Struktur Organisasi di lingkungan Pemerintahan Daerah Kab/Kota', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(75, '000.8.2', 'Uraian Jabatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(76, '000.8.3', 'Ketatalaksanaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(77, '000.8.4', 'Standar Kompetensi jabatan struktural dan fungsional', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(78, '000.8.5', 'Evaluasi Kelembagaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(79, '000.8.6', 'Koordinasi Penguatan Reformasi dan Birokrasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(80, '000.9', 'PENELITIAN, PENGKAJIAN, DAN PENGEMBANGAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(81, '000.9.1', 'Kebijakan di bidang penelitian, pengkajian, pengembangan yang dilakukan oleh pemerintah daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(82, '000.9.10', 'Seminar, lokakarya, temukarya, workshop', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(83, '000.9.2', 'Penelitian, Pengkajian dan Pengembangan meliputi: rencana kerja, administrasi penelitian, pelaksanaan, hasil penelitian/pengkajian/rekomendasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(84, '000.9.3', 'Sosialisasi dan desiminasi hasil penelitian, hasil pengkajian dan pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(85, '000.9.4', 'Bimbingan teknis penelitian, pengkajian dan pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(86, '000.9.5', 'Forum komunikasi penelitian, pengembangan dan penerapan ilmu pengetahuan dan teknologi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(87, '000.9.6', 'Data dan informasi hasil penelitian, pengembangan dan penerapan ilmu pengetahuan dan teknologi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(88, '000.9.7', 'Master proceeding/ jurnal penelitian, pengembangan dan penerapan ilmu pengetahuan dan teknologi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(89, '000.9.8', 'Hak atas kekayaan intelektual (HaKI)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(90, '000.9.9', 'Evaluasi Pelaksanaan Kebijakan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(91, '100', 'PEMERINTAHAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(92, '100.1', 'OTONOMI DAERAH', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(93, '100.1.1', 'Kebijakan di bidang Otonomi Daerah yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(94, '100.1.2', 'Penyelenggaraan Pemerintah Daerah (Fasilitasi, Bimbingan , Pengawasan, Monitoring dan Evaluasi)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(95, '100.1.3', 'Penataan Daerah, Pembinaan Daerah Pemekaran, Otonomi Khusus, Daerah Istimewa dan Dewan Pertimbangan Otonomi Daerah (Fasilitasi, Monitoring, dan Evaluasi)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(96, '100.1.4', 'Pemilihan Kepala Daerah, DPRD, dan Hubungan Antar Lembaga (Fasilitasi, Monitoring, dan Evaluasi)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(97, '100.1.5', 'Otonomi khusus dan daerah istimewa', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(98, '100.1.6', 'Peningkatan Kapasitas Dan Evaluasi Kinerja Daerah (Fasilitasi, Monitoring, dan Evaluasi )', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(99, '100.1.7', 'LKPJ/ LKPJAMJ dan LPPD (Fasilitasi, Monitoring dan Evaluasi)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(100, '100.2', 'PEMERINTAHAN UMUM', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(101, '100.2.1', 'Kebijakan di bidang Pemerintahan Umum yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(102, '100.2.2', 'Dekonsentrasi dan Kerjasama', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(103, '100.2.3', 'Wilayah Administrasi dan Perbatasan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(104, '100.3', 'HUKUM', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(105, '100.3.1', 'Program Legislasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(106, '100.3.10', 'Bantuan/ Konsultasi Hukum/ Advokasi Pemberian bantuan/ konsultasi hukum (Pidana, Perdata, Tata Usaha Negara dan Agama)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(107, '100.3.11', 'Kasus/ Sengketa Hukum', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(108, '100.3.12', 'Perijinan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(109, '100.3.13', 'Hak atas Kekayaan Intelektual (HAKI)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(110, '100.3.14', 'Permohonan HAKI yang ditolak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(111, '100.3.2', 'Rancangan Peraturan Perundang-Undangan Rancangan Peraturan Daerah, termasuk naskah akademik, rancangan awal sampai dengan rancangan akhir dan telaah hukum sampai diundangkan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(112, '100.3.3', 'Keputusan/Ketetapan Pimpinan Pemerintah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(113, '100.3.4', 'Instruksi / Surat Edaran', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(114, '100.3.5', 'Surat Perintah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(115, '100.3.6', 'Standar/ Pedoman/ Prosedur Kerja/ Petunjuk Pelaksanaan/ Petunjuk Teknis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(116, '100.3.7', 'Nota Kesepakatan/ Memorandum of Understanding (MOU) / Kontrak / Perjanjian kerja sama', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(117, '100.3.8', 'Dokumentasi Hukum, (antara lain: Undang-Undang, Peraturan Pemerintah, Keputusan Presiden dan Peraturan-Peraturan yang dijadikan referensi)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(118, '100.3.9', 'Sosialisasi/Penyuluhan/Pembinaan Hukum', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(119, '200', 'POLITIK', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(120, '200.1', 'KESATUAN BANGSA DAN POLITIK', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(121, '200.1.1', 'Kebijakan di bidang Kesatuan Bangsa dan Politik yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(122, '200.1.2', 'Bina Ideologi dan Wawasan Kebangsaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(123, '200.1.3', 'Kewaspadaan Nasional', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(124, '200.1.4', 'Ketahanan Seni, Budaya, Adat, Agama, dan Kemasyarakatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(125, '200.1.5', 'Politik Dalam Negeri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(126, '200.1.6', 'Ketahanan Ekonomi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(127, '200.2', 'PEMILU', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(128, '200.2.1', 'Kebijakan di bidang Pemilu yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(129, '200.2.10', 'Perselisihan Hasil Pemilu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(130, '200.2.11', 'Laporan hasil penyelenggaraan Pemilu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(131, '200.2.2', 'Pemutakhiran dan Penyusunan Daftar Pemilih', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(132, '200.2.3', 'Pendaftaran dan Verifikasi Peserta Pemilu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(133, '200.2.4', 'Penetapan Peserta Pemilu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(134, '200.2.5', 'Pencalonan Pemilu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(135, '200.2.6', 'Kampanye Pemilu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(136, '200.2.7', 'Dana Kampanye', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(137, '200.2.8', 'Pemungutan dan Penghitungan Suara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(138, '200.2.9', 'Penetapan Hasil Pemilu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(139, '300', 'KEAMANAN DAN KETERTIBAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(140, '300.1', 'SATUAN POLISI PAMONG PRAJA', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(141, '300.1.1', 'Kebijakan di bidang Polisi Pamong Praja yang dilakukan di Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(142, '300.1.2', 'Tata Operasional dan Prasarana Sarana Polisi Pamong Praja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(143, '300.1.3', 'Peningkatan Kapasitas SDM Polisi Pamong Praja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(144, '300.1.4', 'Perlindungan Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(145, '300.1.5', 'Penyidik Pegawai Negeri Sipil', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(146, '300.1.6', 'Perlindungan Hak-Hak Sipil dan Hak Asasi Manusia', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(147, '300.2', 'PENANGGULANGAN BENCANA, PENCARIAN, DAN PERTOLONGAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(148, '300.2.1', 'Kebijakan di bidang Penanggulangan Bencana yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(149, '300.2.10', 'Pengembangan Sistem Informasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(150, '300.2.11', 'Penyajian dan Layanan Informasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(151, '300.2.12', 'Pelapooran dan Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(152, '300.2.2', 'Perencanaan Penanggulangan Bencana, Pencarian, dan Pertolongan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(153, '300.2.3', 'Pencegahan dan Kesiapsiagaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(154, '300.2.4', 'Potensi Pencarian dan Pertolongan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(155, '300.2.5', 'Bina Ketenagaan dan Pemasyarakatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(156, '300.2.6', 'Operasi Pencarian dan Pertolongan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(157, '300.2.7', 'Rencana Pengembangan dan Standardisasi Komunikasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(158, '300.2.8', 'Operasi Komunikasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(159, '300.2.9', 'Inventarisasi dan Pemeliharaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(160, '400', 'KESEJAHTERAAN RAKYAT', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(161, '400.1', 'PEMBANGUNAN DAERAH TERTINGGAL', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(162, '400.1.1', 'Kebijakan di bidang Pembangunan Daerah Tertinggal yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(163, '400.1.2', 'Pembangunan Sumber Daya', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(164, '400.1.3', 'Peningkatan Infrastruktur', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(165, '400.1.4', 'Pembinaan Ekonomi dan Dunia Usaha', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(166, '400.1.5', 'Pembinaan Lembaga Sosial dan Budaya', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(167, '400.1.6', 'Pengembangan Daerah Khusus', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(168, '400.10', 'PEMBERDAYAAN MASYARAKAT DESA', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(169, '400.10.1', 'Kebijakan di bidang Pemberdayaan Masyarakat Desa yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(170, '400.10.2', 'Pemerintahan Desa dan Kelurahan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(171, '400.10.3', 'Kelembagaan dan Pelatihan Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(172, '400.10.4', 'Pemberdayaan Adat dan Sosial Budaya Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(173, '400.10.5', 'Usaha Ekonomi Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(174, '400.10.6', 'Sumberdaya Alam dan Teknologi Tepat Guna Perdesaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(175, '400.10.7', 'Badan Usaha Milik Desa (Bumdes)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(176, '400.11', 'PERTAMANAN DAN PEMAKAMAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(177, '400.11.1', 'Kebijakan di bidang Pertamanan dan Pemakaman yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(178, '400.11.2', 'Pertamanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(179, '400.11.3', 'Pemakaman', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(180, '400.11.4', 'Jalur Hijau', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(181, '400.11.5', 'Peran Serta Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(182, '400.11.6', 'Pengawasan dan Penindakan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(183, '400.11.7', 'Pengelolaan Data', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(184, '400.11.8', 'Evaluasi dan Pelaporan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(185, '400.12', 'KEPENDUDUKAN DAN CATATAN SIPIL', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(186, '400.12.1', 'Kebijakan di bidang Kependudukan dan Catatan Sipil yang dilakukan oleh Pemerintah Daerah.', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(187, '400.12.2', 'Pendaftaran Penduduk', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(188, '400.12.3', 'Pencatatan Sipil', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(189, '400.12.4', 'Pengelolaan Informasi Administrasi Kependudukan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(190, '400.12.5', 'Pengembangan Kebijakan Kependudukan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(191, '400.12.6', 'Penyerasian Kependudukan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(192, '400.13', 'KELUARGA BERENCANA', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(193, '400.13.1', 'Kebijakan di bidang Keluarga Berencana yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(194, '400.13.10', 'Analisis Sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(195, '400.13.11', 'Analisis Ekonomi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(196, '400.13.12', 'Analisis Dampak Politik, Pertahanan dan Keamanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(197, '400.13.13', 'Analisis Daya Dukung dan Daya Tampung Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(198, '400.13.14', 'Bina Keluarga Berencana Rumah Sakit dan Klinik Pemerintah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(199, '400.13.15', 'Jaminan pelayanan dan penyediaan sarana keluarga berencana', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(200, '400.13.16', 'Kualitas pelayanan keluarga berencana pemerintah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(201, '400.13.17', 'Bina keluarga berencana rumah sakit dan klinik swasta', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(202, '400.13.18', 'Jaminan dan ketersediaan sarana keluarga berencana swasta', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(203, '400.13.19', 'Kualitas pelayanan keluarga berencana swasta', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(204, '400.13.2', 'Analisis pengaduan kebijakan pengendalian penduduk', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(205, '400.13.20', 'Akses dan kualitas pelayanan keluarga berencana jalur wilayah tertinggal, terpencil dan perbatasan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(206, '400.13.21', 'Akses dan kualitas pelayanan keluarga berencana wilayah miskin perkotaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(207, '400.13.22', 'Kesertaan keluarga berencana pria', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(208, '400.13.23', 'Kelangsungan hidup ibu, bayi, dan anak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(209, '400.13.24', 'Pencegahan PMS dan HIV/AIDS', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(210, '400.13.25', 'Pencegahan kanker alat reproduksi dan penanggulangan infertilitas', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(211, '400.13.26', 'Pelembagaan bina keluarga Balita dan anak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(212, '400.13.27', 'Monitoring dan evaluasi bina keluarga Balita dan anak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(213, '400.13.28', 'Pelembagaan bina ketahanan remaja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(214, '400.13.29', 'Monitoring dan evaluasi bina ketahanan remaja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(215, '400.13.3', 'Fasilitas pengaduan kebijakan pengendalian penduduk', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(216, '400.13.30', 'Pengembangan Program Bina Ketahanan Keluarga Lansia dan Rentan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(217, '400.13.31', 'Pelembagaan Bina Ketahanan keluarga Lansia dan Rentan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(218, '400.13.32', 'Monitoring dan evaluasi bina ketahanan keluarga Lansia dan Rentan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(219, '400.13.33', 'Pengembangan program usaha ekonomi keluarga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(220, '400.13.34', 'Peningkatan teknologi dan permodalan usaha ekonomi keluarga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(221, '400.13.35', 'Peningkatan manajemen usaha ekonomi keluarga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(222, '400.13.36', 'Monitoring dan evaluasi usaha ekonomi keluarga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(223, '400.13.37', 'Pengembangan Program Pusat pelayanan Keluarga Sejahtera', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(224, '400.13.38', 'Pelembagaan Pusat Pelayanan Keluarga Sejahtera', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(225, '400.13.39', 'Monitoring dan Evaluasi Pusat Pelayanan Keluarga Sejahtera', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(226, '400.13.4', 'Profil dan proyeksi penduduk', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(227, '400.13.40', 'Pengembangan advokasi dan komunikasi, informasi, edukasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(228, '400.13.41', 'Advokasi dan pencitraan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(229, '400.13.42', 'Komunikasi, Informasi dan Edukasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(230, '400.13.43', 'Hubungan dengan lembaga pemerintah pusat dan provinsi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(231, '400.13.44', 'Hubungan dengan lembaga pemerintah kabupaten dan kota', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(232, '400.13.45', 'Hubungan dengan lembaga nonpemerintah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(233, '400.13.46', 'Tenaga Lini Lapangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(234, '400.13.47', 'Institusi Masyarakat Pedesaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(235, '400.13.48', 'Mekanisme Operasional lini lapangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(236, '400.13.49', 'Pengembangan sistem pencatatan dan pelaporan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(237, '400.13.5', 'Penetapan parameter pengendalian penduduk', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(238, '400.13.50', 'Pengumpulan dan pengolahan data', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(239, '400.13.51', 'Analisis dan evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(240, '400.13.52', 'Sistem aplikasi dan bank data', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(241, '400.13.53', 'Infrastruktur teknologi informasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(242, '400.13.54', 'Dokumentasi dan penyebarluasan informasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(243, '400.13.6', 'Pemanfaatan perencanaan pengendalian penduduk', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(244, '400.13.7', 'Pengembangan Sistem', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(245, '400.13.8', 'Pengembangan Materi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(246, '400.13.9', 'Monitoring dan Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(247, '400.14', 'HUBUNGAN MASYARAKAT', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(248, '400.14.1', 'Keprotokolan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(249, '400.14.10', 'Pameran /sayemara/lomba/festival,pembuatan spanduk dan iklan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(250, '400.14.11', 'Penghargaan/tanda kenang-kenangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(251, '400.14.12', 'Ucapan Terimakasih, Ucapan Selamat, Bela Sungkawa, Permohonan Maaf', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(252, '400.14.2', 'Daftar nama/alamat kantor /pejabat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(253, '400.14.3', 'Dokumentasi/ liputan kegiatan dinas pimpinan, acara kedinasan dan peristiwa-peristiwan bidang masing-masing, dalam berbagai media : kertas,foto/ video/ rekaman suara/ multi media', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(254, '400.14.4', 'Pengumpulan,pengolahan dan penyajian informasi kelembagaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(255, '400.14.5', 'Hubungan antar lembaga dan Pemerintahan Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(256, '400.14.6', 'Dengar pendapat/hearing DPRD', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(257, '400.14.7', 'Bahan/materi pidato/sidang Muspida Provinsi/Kota/Kabupaten', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(258, '400.14.8', 'Penerbitan Majalah,buletin,koran dan jurnal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(259, '400.14.9', 'Publikasi melalui media cetak maupun elektronik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(260, '400.2', 'PEMBERDAYAAN PEREMPUAN DAN PERLINDUNGAN ANAK', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(261, '400.2.1', 'Kebijakan di bidang Pemberdayaan Perempuan dan Perlindungan Anak yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(262, '400.2.2', 'Pengarusutamaan Gender Ekonomi, Politik Sosial dan Hukum', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(263, '400.2.3', 'Perlindungan Perempuan (Kekerasan, Masalah Sosial, Tenaga Kerja, Korban Perdagangan)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(264, '400.2.4', 'Perlindungan Anak (Hak Sipil, Masalah Sosial, Kekerasan Terhadap Anak, Anak Berkebutuhan Khusus, Anak Berhadapan Dengan Hukum)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(265, '400.2.5', 'Tumbuh Kembang Anak (Pendidikan, Kesehatan, Partisipasi, Lingkungan dan Penanaman Nilai-Nilai Luhur, Pengembangan Kota Layak Anak)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(266, '400.2.6', 'Penghargaan terkait gender (Anugerah Parahita Ekapraya/APE)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(267, '400.2.7', 'Penghargaan Kabupaten Layak Anak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(268, '400.2.8', 'Penghargaan Desa Ramah Perempuan Peduli Anak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(269, '400.3', 'PENDIDIKAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(270, '400.3.1', 'Kebijakan di bidang Pendidikan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(271, '400.3.10', 'Pendidik dan Tenaga Pendidik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(272, '400.3.11', 'Penilaian Pendidikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(273, '400.3.12', 'Data dan Statistik Pendidikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(274, '400.3.13', 'Prasarana dan Sarana Pendidikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(275, '400.3.2', 'Pendidikan Anak Usia Dini (PAUD) Nonformal, Informal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(276, '400.3.3', 'Pendidikan Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(277, '400.3.4', 'Kursus/Pelatihan Pendidik dan Tenaga Pendidik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(278, '400.3.5', 'Pendidikan Dasar dan Menengah Pertama', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(279, '400.3.6', 'Pendidikan khusus/Layanan Khusus', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(280, '400.3.7', 'Pembinaan Pendidik dan Tenaga Pendidik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(281, '400.3.8', 'Sekolah Menengah Atas', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(282, '400.3.9', 'Pendidikan Khusus-Layanan Khusus', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(283, '400.4', 'KEOLAHRAGAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(284, '400.4.1', 'Kebijakan di bidang Keolahragaan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(285, '400.4.10', 'Olahraga Prestasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(286, '400.4.11', 'Standardisasi dan Infrastruktur Olahraga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(287, '400.4.2', 'Pengelolaan Olahraga Pendidikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(288, '400.4.3', 'Pengelolaan Olahraga Rekreasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(289, '400.4.4', 'Pengelolaan Pembinaan Sentra dan sekolah Khusus Olahraga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(290, '400.4.5', 'Pengembangan Olahraga Tradisional dan Layanan Khusus', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(291, '400.4.6', 'Kemitraan dan Penghargaan Olahraga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(292, '400.4.7', 'Pembibitan dan IPTEK Olahraga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(293, '400.4.8', 'Peningkatan Tenaga dan Organisasi Keolahragaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(294, '400.4.9', 'Industri dan Promosi Olahraga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(295, '400.5', 'KEPEMUDAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(296, '400.5.1', 'Kebijakan di bidang Kepemudaan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(297, '400.5.10', 'Kemitraan dan Penghargaan Pemuda', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(298, '400.5.2', 'Peningkatan Tenaga dan Sumber Daya Pemuda', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(299, '400.5.3', 'Peningkatan Wawasan Pemuda', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(300, '400.5.4', 'Peningkatan Kapasitas Pemuda', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(301, '400.5.5', 'Peningkatan Kreativitas Pemuda (Pemetaan Kreativitas/seni kepemudaan)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(302, '400.5.6', 'Kepemimpinan dan Kepeloporan Pemuda', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(303, '400.5.7', 'Kewirausahaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(304, '400.5.8', 'Organisasi Kepemudaan dan Pengawasan Kepramukaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(305, '400.5.9', 'Standardisasi dan Infrastruktur Pemuda', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(306, '400.6', 'KEBUDAYAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(307, '400.6.1', 'Kebijakan di bidang Kebudayaan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(308, '400.6.2', 'Pelestarian Cagar Budaya dan Permuseuman', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(309, '400.6.3', 'Pembinaan Kesenian dan Perfilman', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(310, '400.6.4', 'Sejarah dan Nilai Budaya', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(311, '400.6.5', 'Internalisasi Nilai dan Diplomasi Budaya', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(312, '400.7', 'KESEHATAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(313, '400.7.1', 'Kebijakan di bidang Kesehatan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(314, '400.7.10', 'Pengendalian penyakit tidak menular', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(315, '400.7.11', 'Penyehatan lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(316, '400.7.12', 'Pengembangan dan penapisan teknologi pengendalian penyakit dan pengendalian lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(317, '400.7.13', 'Gizi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(318, '400.7.14', 'Kesehatan ibu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(319, '400.7.15', 'Kesehatan anak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(320, '400.7.16', 'Kesehatan Tradisional alternatif dan komplementer', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(321, '400.7.17', 'Kesehatan kerja dan Olah raga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(322, '400.7.18', 'Obat Publk dan perbekalan kesehatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(323, '400.7.19', 'Produksi dan distribusi alat kesehatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(324, '400.7.2', 'Upaya Kesehatan Dasar', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(325, '400.7.20', 'Kefarmasian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(326, '400.7.21', 'Produksi dan distribusi kefarmasian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(327, '400.7.22', 'Surat Keterangan, Sertifikasi dan Perijinan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(328, '400.7.23', 'Penanggulangan Krisis Kesehatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(329, '400.7.24', 'Pengembangan dan Jaminan Kesehatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(330, '400.7.25', 'Intelegensia Kesehatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(331, '400.7.26', 'Kesehatan Haji', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(332, '400.7.27', 'Promosi Kesehatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(333, '400.7.28', 'Data dan Informasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(334, '400.7.29', 'Pengawasan Obat Tradisional, Kosmetik dan Produk Komplimen', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(335, '400.7.3', 'Upaya Kesehatan Rujukan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(336, '400.7.30', 'Pengawasan Keamanan Pangan dan Bahan Berbahaya', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(337, '400.7.31', 'Rekam Medis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(338, '400.7.4', 'Keperawatan dan keteknisian medik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(339, '400.7.5', 'Penunjang medik dan sarana kesehatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(340, '400.7.6', 'Kesehatan Jiwa', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(341, '400.7.7', 'Surveilans, Imunisasi, Karantina dan Kesehatan Matra', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(342, '400.7.8', 'Pengendalian penyakit menular langsung', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(343, '400.7.9', 'Pengendalian penyakit bersumber binatang', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(344, '400.8', 'AGAMA DAN KEPERCAYAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(345, '400.8.1', 'Kebijakan di bidang Agama dan Kepercayaan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(346, '400.8.2', 'Fasilitasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(347, '400.8.3', 'Pembinaan Kepercayaan Kepada Tuhan YME', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(348, '400.9', 'SOSIAL', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(349, '400.9.1', 'Kebijakan di bidang Sosial yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(350, '400.9.10', 'Perlindungan Sosial Korban Bencana Alam', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(351, '400.9.11', 'Jaminan Sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(352, '400.9.12', 'Pemberdayaan keluarga dan kelembagaan Sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(353, '400.9.13', 'Pemberdayaan komunitas adat terpencil', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(354, '400.9.14', 'Penanggulangan Kemiskinan Perkotaan dan Perdesaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(355, '400.9.15', 'Kepahlawanan, Keperintisan dan Kesetiakawanan Sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(356, '400.9.2', 'Kesejahteraan Sosial Anak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(357, '400.9.3', 'Rehabilitasi Sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(358, '400.9.4', 'Rehabilitasi Sosial Tuna Sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(359, '400.9.5', 'Rehabilitasi Sosial Korban Penyalahgunaan NAPZA', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(360, '400.9.6', 'Pelayanan sosial lanjut usia', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(361, '400.9.7', 'Pengumpulan dan Pengelolaan sumber dana bantuan sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(362, '400.9.8', 'Perlindungan Sosial Korban Tindak Kekerasan dan Pekerja Migran', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(363, '400.9.9', 'Perlindungan Sosial Korban Bencana Sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(364, '500', 'PEREKONOMIAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(365, '500.1', 'KETAHANAN PANGAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(366, '500.1.1', 'Kebijakan di bidang Ketahanan Pangan yang dilakukan Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(367, '500.1.2', 'Ketersediaan dan Kerawanan Pangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(368, '500.1.3', 'Distribusi dan Cadangan Pangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(369, '500.1.4', 'Penganekaragaman Konsumsi dan Ketahanan Pangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(370, '500.1.5', 'Penguatan Kelembagaan Ketahanan Pangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(371, '500.1.6', 'Swasembada Pangan (Kearifan Lokal)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(372, '500.1.7', 'Bimbingan Teknis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(373, '500.1.8', 'Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(374, '500.10', 'ENERGI DAN SUMBER DAYA MINERAL', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(375, '500.10.1', 'Kebijakan di bidang Energi dan Sumber Daya Mineral yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(376, '500.10.10', 'Infrastruktur Minyak dan Gas Bumi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(377, '500.10.11', 'Penyiapan Program Energi Terbarukan dan Konservasi Energi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(378, '500.10.12', 'Panas Bumi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(379, '500.10.13', 'Bioenergi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(380, '500.10.14', 'Aneka Energi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(381, '500.10.15', 'Konservasi Energi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(382, '500.10.16', 'Perencanaan dan Pembangunan Infrastruktur EBTKE', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(383, '500.10.17', 'Bina Program Tenaga Listrik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(384, '500.10.18', 'Bina Usaha Ketenagalistikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(385, '500.10.19', 'Teknik dan Lingkungan Ketenagalistrikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(386, '500.10.2', 'Rekomendasi Kegeologian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(387, '500.10.20', 'Sertifikasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(388, '500.10.21', 'Akreditasi Ketenagalistrikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(389, '500.10.22', 'Standarisasi Kompetensi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(390, '500.10.23', 'Standardisasi Nasional Indonesia (SNI) Bidang Ketenagalistrikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(391, '500.10.24', 'Standardisasi Usaha Penunjang Ketenagalistrikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(392, '500.10.25', 'Bina Program Mineral dan Batubara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(393, '500.10.26', 'Pembinaan Pengusahaan Mineral', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(394, '500.10.27', 'Pembinaan Pengusahaan Batubara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(395, '500.10.28', 'Penerimaan Negara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(396, '500.10.29', 'Teknik dan Lingkungan Mineral dan Batubara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(397, '500.10.3', 'Penelitian Kegeologian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(398, '500.10.30', 'Program Penelitian dan Pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(399, '500.10.31', 'Sarana Litbang', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(400, '500.10.32', 'Afiliasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(401, '500.10.33', 'Penelitian dan Pengembangan Kegeologian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(402, '500.10.34', 'Penelitian dan Pengembangan Teknologi Minyak dan Gas Bumi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(403, '500.10.35', 'Penelitian dan Pengembangan Teknologi Mineral Batubara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(404, '500.10.36', 'Penelitian dan Pengembangan Ketenagalistrikan dan Energi Baru Terbarukan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(405, '500.10.4', 'Inventarisasi dan evaluasi kegeologian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(406, '500.10.5', 'Administrasi Pelayanan Kegeologian dan Penyajian Data dan Informasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(407, '500.10.6', 'Pembinaan Program Minyak dan Gas Bumi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(408, '500.10.7', 'Pembinaan Usaha Hulu Minyak dan Gas Bumi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(409, '500.10.8', 'Pembinaan Usaha Hilir Minyak dan Gas Bumi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(410, '500.10.9', 'Teknik dan Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(411, '500.11', 'PERHUBUNGAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(412, '500.11.1', 'Kebijakan di bidang Perhubungan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(413, '500.11.10', 'Monitoring Operasional', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(414, '500.11.11', 'Bimbingan Teknis Penyidik Pegawai Negeri Sipil', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(415, '500.11.12', 'Analisa dan Evaluasi Jaringan Jaringan Transportasi Sungai, Danau dan Penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(416, '500.11.13', 'Pengembangan Jaringan Jaringan Transportasi Sungai, Danau dan Penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(417, '500.11.14', 'Rancang Bangun Sarana Angkutan Sungai, Danau, dan Penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(418, '500.11.15', 'Bimbingan Perawatan Sarana Angkutan Sungai, Danau, dan Penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(419, '500.11.16', 'Rancang Bangun Pelabuhan Sungai, Danau dan Penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(420, '500.11.17', 'Kualifikasi teknis petugas pelabuhan sungai, danau dan penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(421, '500.11.18', 'Manajemen Lalu Lintas Sungai, Danau dan Penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(422, '500.11.19', 'Alur dan Perambuan Lalu Lintas Sungai, Danau dan Penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(423, '500.11.2', 'Jaringan Prasarana dan Pelayanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(424, '500.11.20', 'Bimbingan Usaha Angkutan Sungai, Danau dan Penyeberangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(425, '500.11.21', 'Tarif dan Keperintisan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(426, '500.11.22', 'Bina Sistem Transportasi Perkotaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(427, '500.11.23', 'Lalu Lintas Perkotaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(428, '500.11.24', 'Angkutan Perkotaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(429, '500.11.25', 'Pengaduan Moda Transportasi Perkotaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(430, '500.11.26', 'Dampak Transportasi Perkotaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(431, '500.11.27', 'Monitoring dan Evaluasi Manajemen Keselamatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(432, '500.11.28', 'Pengembangan Keselamatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(433, '500.11.29', 'Promosi dan Kemitraan Keselamatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(434, '500.11.3', 'Pengembangan Transportasi Jalan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(435, '500.11.30', 'Bina Keselamatan Angkutan Umum', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(436, '500.11.31', 'Audit Keselamatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59');
INSERT INTO `kode_klasifikasi` (`id`, `kode`, `nama`, `deskripsi`, `created_at`, `updated_at`) VALUES
(437, '500.11.32', 'Inspeksi Keselamatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(438, '500.11.33', 'Parkir', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(439, '500.11.4', 'Pengujian Kendaraan Bermotor', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(440, '500.11.5', 'Teknologi Kendaraan Bermotor', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(441, '500.11.6', 'Manajemen dan Rekayasa Lalu Lintas', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(442, '500.11.7', 'Perlengkapan Jalan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(443, '500.11.8', 'Angkutan Penumpang', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(444, '500.11.9', 'Angkutan Barang', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(445, '500.12', 'KOMUNIKASI DAN INFORMATIKA', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(446, '500.12.1', 'Kebijakan di bidang Komunikasi dan Informatika yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(447, '500.12.10', 'Keamanan Informasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(448, '500.12.11', 'Komunikasi Publik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(449, '500.12.12', 'Pengolahan dan Penyediaan Informasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(450, '500.12.13', 'Pengelolaan Media Publik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(451, '500.12.14', 'Kemitraan Komunikasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(452, '500.12.15', 'Infrastruktur Informatika', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(453, '500.12.16', 'Sistem dan Data', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(454, '500.12.17', 'Pusat Kerjasama', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(455, '500.12.18', 'Pusat Informasi dan Hubungan Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(456, '500.12.19', 'Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(457, '500.12.2', 'Telekomunikasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(458, '500.12.3', 'Penyiaran', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(459, '500.12.4', 'Telekomunikasi Khusus, Penyiaran Publik dan Kewajiban Universal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(460, '500.12.5', 'Pengendalian Informatika', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(461, '500.12.6', 'e- Government', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(462, '500.12.7', 'e- Business', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(463, '500.12.8', 'Pemberdayaan Informatika Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(464, '500.12.9', 'Pemberdayaan Industri Informatika', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(465, '500.13', 'PARIWISATA DAN EKONOMI KREATIF', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(466, '500.13.1', 'Kebijakan di bidang Pariwisata dan Ekonomi Kreatif yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(467, '500.13.2', 'Pengembangan Destinasi Wisata', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(468, '500.13.3', 'Pemasaran Pariwisata', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(469, '500.13.4', 'Ekonomi Kreatif Berbasis Seni dan Budaya', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(470, '500.13.5', 'Ekonomi Kreatif Berbasi Media, Desain, dan IPTEK', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(471, '500.13.6', 'Pengembangan Sumber Daya Pariwisata dan Ekonomi Kreatif', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(472, '500.14', 'STATISTIK', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(473, '500.14.1', 'Kebijakan di bidang Statistik yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(474, '500.14.2', 'Sensus Penduduk, Pertanian, dan Ekonomi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(475, '500.14.3', 'Survei', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(476, '500.14.4', 'KonsolidasiI Data Statistik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(477, '500.14.5', 'Evaluasi dan Pelaporan Sensus, Survei, dan Konsolidasi Data Statistik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(478, '500.15', 'KETENAGAKERJAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(479, '500.15.1', 'Kebijakan di bidang Ketenagakerjaan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(480, '500.15.10', 'Perluasan Kesempatan Kerja dan Pengembangan Tenaga Kerja Sektor Informal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(481, '500.15.11', 'Standardisasi Profesi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(482, '500.15.12', 'Persyaratan Kerja, Kesejahteraan, dan Analisis Diskriminasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(483, '500.15.13', 'Kelembagaan dan Pemasyarakatan Hubungan Industrial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(484, '500.15.14', 'Pengupahan dan Penyelesaian Perselisihan Hubungan Industrial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(485, '500.15.15', 'Pencegahan dan Penyelesaian Pelestarian Hubungan Industrial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(486, '500.15.16', 'Pengawasan Norma Kerja dan Jaminan Sosial Tenaga Kerja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(487, '500.15.17', 'Pengawasan Norma Kerja Perempuan dan Anak', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(488, '500.15.18', 'Pengawasan Norma Keselamatan dan Kesehatan Kerja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(489, '500.15.19', 'Laporan Hasil Pengawasan Ketenagaakerjaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(490, '500.15.2', 'Perencanaan Tenaga Kerja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(491, '500.15.20', 'Bina Penegakan Hukum', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(492, '500.15.21', 'Pengkajian dan Bimbingan Teknis Pelayanan Keselamatan dan Kesehatan Kerja (K3)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(493, '500.15.22', 'Pengembangan SDM dan Kompetensi K3', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(494, '500.15.3', 'Pengembangan Standarisasi Kompetensi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(495, '500.15.4', 'Bina Lembaga dan Sarana Pelatihan Kerja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(496, '500.15.5', 'Bina Instruktur dan Tenaga Pelatihan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(497, '500.15.6', 'Bina Pemagangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(498, '500.15.7', 'Produktivitas dan Kewirausahaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(499, '500.15.8', 'Pengembangan Pasar Kerja', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(500, '500.15.9', 'Penempatan Tenaga Kerja Dalam Negeri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(501, '500.16', 'PENANAMAN MODAL', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(502, '500.16.1', 'Kebijakan di bidang Penanaman Modal yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(503, '500.16.2', 'Perencanaan Penanaman Modal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(504, '500.16.3', 'Pengembangan Iklim Penanaman Modal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(505, '500.16.4', 'Promosi Penanaman Modal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(506, '500.16.5', 'Kerja Sama Penanaman Modal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(507, '500.16.6', 'Pengendalian Pelaksanaan Penanaman Modal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(508, '500.16.7', 'Pelayanan Penanaman Modal', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(509, '500.17', 'PERTANAHAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(510, '500.17.1', 'Kebijakan di bidang Pertanahan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(511, '500.17.2', 'Pengadaan dan Penataan Administrasi Pertanahan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(512, '500.17.3', 'Penatagunaan dan Penguatan Hak Atas Tanah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(513, '500.17.4', 'Sengketa Tanah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(514, '500.18', 'TRANSMIGRASI', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(515, '500.18.1', 'Kebijakan di bidang Transmigrasi yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(516, '500.18.10', 'Penyerasian Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(517, '500.18.2', 'Penyediaan Tanah Transmigrasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(518, '500.18.3', 'Pembangunan Pemukiman dan Infrastruktur Kawasan Transmigrasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(519, '500.18.4', 'Fasilitasi Penempatan Transmigrasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(520, '500.18.5', 'Partisipasi Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(521, '500.18.6', 'Pembinaan Pengembangan Masyarakat dan Kawasan Transmigrasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(522, '500.18.7', 'Peningkatan Kapasitas Sumber Daya Manusia dan Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(523, '500.18.8', 'Pengembangan Usaha', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(524, '500.18.9', 'Pengembangan Sarana dan Prasarana Kawasan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(525, '500.2', 'PERDAGANGAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(526, '500.2.1', 'Kebijakan di bidang Perdagangan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(527, '500.2.2', 'Perdagangan Dalam Negeri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(528, '500.2.3', 'Standarisasi dan Perlindungan Konsumen', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(529, '500.2.4', 'Perdagangan Berjangka Komoditi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(530, '500.2.5', 'Bimbingan Teknis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(531, '500.2.6', 'Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(532, '500.3', 'KOPERASI DAN USAHA KECIL MENENGAH', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(533, '500.3.1', 'Kebijakan di bidang Koperasi dan Usaha Kecil Menengah yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(534, '500.3.10', 'Pedagang Kaki Lima (PKL)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(535, '500.3.11', 'Monitoring dan Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(536, '500.3.2', 'Kelembagaan Koperasi dan UKM', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(537, '500.3.3', 'Produksi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(538, '500.3.4', 'Pembiayaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(539, '500.3.5', 'Pemasaran dan Jaringan Usaha', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(540, '500.3.6', 'Pengembangan Sumber Daya Manusia', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(541, '500.3.7', 'Pengembangan dan Restrukturisasi Usaha', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(542, '500.3.8', 'Pengkajian Sumber Daya UKMK', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(543, '500.3.9', 'Kerja Sama Hubungan Antar Lembaga', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(544, '500.4', 'KEHUTANAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(545, '500.4.1', 'Kebijakan di bidang Kehutanan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(546, '500.4.2', 'Penyuluhan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(547, '500.4.3', 'Planologi Kehutanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(548, '500.4.4', 'Bina Usaha Kehutanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(549, '500.4.5', 'Standardisasi dan Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(550, '500.4.6', 'Perlindungan Hutan dan Konservasi Alam', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(551, '500.4.7', 'Bina Pengelolaan Daerah Aliran Sungai dan Perhutanan Sosial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(552, '500.4.8', 'Penelitian dan Pengembangan Kehutanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(553, '500.5', 'KELAUTAN DAN PERIKANAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(554, '500.5.1', 'Kebijakan di bidang Kelautan dan Perikanan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(555, '500.5.2', 'Perikanan Tangkap', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(556, '500.5.3', 'Perikanan Budidaya', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(557, '500.5.4', 'Pengolahan dan Pemasaran Hasil Perikanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(558, '500.5.5', 'Kelautan, Pesisir, dan Pulau-Pulau Kecil', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(559, '500.5.6', 'Pengawasan Sumber Daya Kelautan Dan Perikanan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(560, '500.5.7', 'Karantina Ikan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(561, '500.6', 'PERTANIAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(562, '500.6.1', 'Kebijakan di bidang Pertanian yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(563, '500.6.10', 'Budidaya Serealia', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(564, '500.6.11', 'Budidaya Aneka Kacang dan Umbi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(565, '500.6.12', 'Tanaman Pangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(566, '500.6.13', 'Pascapanen Tanaman Pangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(567, '500.6.14', 'Pengolahan Hasil Pertanian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(568, '500.6.15', 'Mutu dan Standariasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(569, '500.6.16', 'Pengembangan Usaha dan Investasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(570, '500.6.17', 'Pemasaran Domestik', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(571, '500.6.18', 'Administrasi Penelitian, Pengkajian, dan Pengembangan, Antara lain : Rencana Kerja, TOR/ Proposal, Pembentukan Tim Kerja dan Surat menyurat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(572, '500.6.19', 'Hasil Penelitian, Pengkajian, dan Pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(573, '500.6.2', 'Perlindungan hortikultura', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(574, '500.6.20', 'Diseminasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(575, '500.6.21', 'Publikasi Hasil Penelitian/ Pengkajian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(576, '500.6.22', 'Bimbingan Teknis Penelitian, Pengkajian, dan Pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(577, '500.6.23', 'Forum Komunikasi Penelitian dan Pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(578, '500.6.24', 'Data Penelitian dan Pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(579, '500.6.25', 'Evaluasi Penelitian/ Pengkajian dan Pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(580, '500.6.26', 'Hak Atas Kekayaan Intelektual (HAKI)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(581, '500.6.27', 'Pelayanan Perijinan Pertanian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(582, '500.6.28', 'Pelayanan Hukum', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(583, '500.6.29', 'Karantina Pertanian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(584, '500.6.3', 'Perbenihan Hortikultura', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(585, '500.6.30', 'Bimbingan Teknis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(586, '500.6.31', 'Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(587, '500.6.4', 'Perluasan dan Pengelolaan Lahan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(588, '500.6.5', 'Pengelolaan Air Irigasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(589, '500.6.6', 'Pembiayaan Pertanian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(590, '500.6.7', 'Pupuk Pestisida', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(591, '500.6.8', 'Alat dan Mesin Pertanian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(592, '500.6.9', 'Perbenihan Tanaman Pangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(593, '500.7', 'PETERNAKAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(594, '500.7.1', 'Kebijakan di bidang Peternakan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(595, '500.7.2', 'Peternakan dan Kesehatan Hewan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(596, '500.7.3', 'Bimbingn Teknis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(597, '500.7.4', 'Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(598, '500.8', 'PERKEBUNAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(599, '500.8.1', 'Kebijakan di bidang Perkebunan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(600, '500.8.2', 'Tanaman Semusim', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(601, '500.8.3', 'Tanaman Rempah & Penyegar', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(602, '500.8.4', 'Tanaman Tahunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(603, '500.8.5', 'Perlindungan Perkebunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(604, '500.8.6', 'Pascapanen dan Pembinaan Usaha', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(605, '500.8.7', 'Bimbingan Teknis Perkebunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(606, '500.8.8', 'Evaluasi Perkebunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(607, '500.9', 'PERINDUSTRIAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(608, '500.9.1', 'Kebijakan di bidang Perindustrian yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(609, '500.9.10', 'Fasilitasi Pengembangan Kawasan Industri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(610, '500.9.11', 'Kerja Sama Ketahanan Industri Internasional', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(611, '500.9.12', 'Standarisasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(612, '500.9.13', 'Pengkajian Kebijakan dan Iklim Usaha Industri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(613, '500.9.14', 'Pengkajian Industri Hijau dan Lingkungan Hidup', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(614, '500.9.15', 'Teknologi dan Hak Kekayaan Intelektual', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(615, '500.9.16', 'Monitoring dan Evaluasi Kompetensi Industri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(616, '500.9.2', 'Iklim Usaha dan Kerja Sama', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(617, '500.9.3', 'Promosi Industri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(618, '500.9.4', 'Standarisasi dan Teknologi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(619, '500.9.5', 'Hak dan Kekayaan Intelektual', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(620, '500.9.6', 'Industri Hijau', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(621, '500.9.7', 'Analisis Kerja Sama Industri Unggulan Kabupaten/Kota', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(622, '500.9.8', 'Monitoring dan Evaluasi Kompetensi Inti Industri (Provinsi dan Kabupaten/Kota)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(623, '500.9.9', 'Pengembangan Infrastruktur Pendukung Pengembangan Kawasan Industri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(624, '600', 'PEKERJAAN UMUM DAN KETENAGAAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(625, '600.1', 'PEKERJAAN UMUM', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(626, '600.1.1', 'Kebijakan di bidang Pekerjaan Umum yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(627, '600.1.10', 'Pengelolaan Jembatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(628, '600.1.11', 'Pengelolaan Jalan Bebas Hambatan, Perkotaan, dan Fasilitas Jalan Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(629, '600.1.12', 'Pengaturan Jalan Tol', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(630, '600.1.13', 'Keterpaduan Infrastruktur Permukiman', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(631, '600.1.14', 'Pengembangan Kawasan Permukiman', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(632, '600.1.15', 'Pembinaan Penataan Bangunan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(633, '600.1.16', 'Pengembangan Sistem Penyediaan Air Minum', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(634, '600.1.17', 'Pengembangan Penyehatan Lingkungan Permukiman', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(635, '600.1.18', 'Pemantauan dan Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(636, '600.1.2', 'Penatagunaan Sumber Daya Air', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(637, '600.1.3', 'Pengembangan Jaringan Sumber Daya Air', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(638, '600.1.4', 'Pengelolaan Sumber Daya Air', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(639, '600.1.5', 'Operasi dan Pemeliharaan Sumber Daya Air', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(640, '600.1.6', 'Pengendalian Lumpur Sidoarjo (Bencana Lokal Lingkup Nasional)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(641, '600.1.7', 'Pengembangan Jaringan Jalan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(642, '600.1.8', 'Pembangunan Jalan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(643, '600.1.9', 'Preservasi Jalan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(644, '600.2', 'PERUMAHAN RAKYAT DAN KAWASAN PEMUKIMAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(645, '600.2.1', 'Kebijakan di bidang Perumahan Rakyat dan Kawasan Pemukiman yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(646, '600.2.10', 'Penyelenggaraan Jasa Konstruksi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(647, '600.2.11', 'Kelembagaan dan Sumber Daya Konstruksi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(648, '600.2.12', 'Kompetensi dan Produktivitas Konstruksi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(649, '600.2.13', 'Peningkatan Kerjasama dan Pemberdayaan Jasa Konstruksi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(650, '600.2.14', 'Peningkatan Jasa Konstruksi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(651, '600.2.15', 'Penerapan Teknologi Konstruksi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(652, '600.2.16', 'Rencana Pengembangan Infrastruktur Pekerjaan Perumahan Rakyat (PUPR)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(653, '600.2.17', 'Pengembangan Kawasan Strategis', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(654, '600.2.18', 'Pengembangan Kawasan Perkotaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(655, '600.2.19', 'Pemantauan dan Evaluasi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(656, '600.2.2', 'Perencanaan Pembiayaan Perumahan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(657, '600.2.3', 'Pola Pembiayaan Perumahan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(658, '600.2.4', 'Pendayagunaan Sumber Pembiayaan Perumahan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(659, '600.2.5', 'Perencanaan Penyediaan Perumahan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(660, '600.2.6', 'Penyediaan Rumah Susun', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(661, '600.2.7', 'Penyediaan Rumah Khusus', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(662, '600.2.8', 'Penyediaan Rumah Umum dan Komersial', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(663, '600.2.9', 'Investasi Infrastruktur', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(664, '600.3', 'TATA RUANG (TATA KOTA)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(665, '600.3.1', 'Kebijakan di bidang Tata Ruang yang dilakukan Pemerintahan Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(666, '600.3.2', 'Perencanaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(667, '600.3.3', 'Pemanfaatan dan Pengendalian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(668, '600.3.4', 'Pemetaan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(669, '600.4', 'LINGKUNGAN HIDUP', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(670, '600.4.1', 'Kebijakan di bidang Lingkungan Hidup yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(671, '600.4.10', 'Mitigasi dan pelestarian Fungsi Atmosfer', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(672, '600.4.11', 'Adaptasi Perubahan Iklim', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(673, '600.4.12', 'Pengelolaan Bahan Berbahaya dan Beracun', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(674, '600.4.13', 'Verifikasi Pengelolaan Limbah bahan Berbahaya dan beracun', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(675, '600.4.14', 'Pengelolaan Limbah B3 dan Pemulihan Kontaminasi Limbah B3', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(676, '600.4.15', 'Pengelolaan Sampah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(677, '600.4.16', 'Hukum Administrasi Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(678, '600.4.17', 'Penyelesaian Sengketa Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(679, '600.4.18', 'Penegakan hukum pidana lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(680, '600.4.19', 'Komunikasi Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(681, '600.4.2', 'Perencanaan Pemanfaatan Sumber Daya Alam dan Lingkungan Hidup', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(682, '600.4.20', 'Penguatan Inisiatif Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(683, '600.4.21', 'Peningkatan Peran Masyarakat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(684, '600.4.22', 'Peningkatan Peran Organisasi Kemasyarakatan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(685, '600.4.23', 'Data dan Informasi Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(686, '600.4.24', 'Kelembagaan Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(687, '600.4.25', 'Standarisasi dan teknologi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(688, '600.4.26', 'Pusat Sarana Pengendalian Dampak Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(689, '600.4.3', 'Penerapan Kebijakan Wilayah dan Sektor', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(690, '600.4.4', 'Ekonomi Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(691, '600.4.5', 'Dampak Lingkungan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(692, '600.4.6', 'Pemantauan dan Pengawasan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(693, '600.4.7', 'Evaluasi dan Pengembangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(694, '600.4.8', 'Keanekaragaman Hayati dan pengendalian Kerusakan Lahan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(695, '600.4.9', 'Kerusakan Ekosistem Perairan Darat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(696, '700', 'PENGAWASAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(697, '700.1', 'PENGAWASAN INTERNAL', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(698, '700.1.1', 'Rencana Pengawasan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(699, '700.1.2', 'Pelaksanaan Pengawasan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(700, '800', 'KEPEGAWAIAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(701, '800.1', 'SUMBER DAYA MANUSIA', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(702, '800.1.1', 'Penyusunan dan Penetapan Kebutuhan Aparatur Sipil Negara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(703, '800.1.10', 'Pengawasan dan pengendalian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(704, '800.1.11', 'Administrasi Pegawai', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(705, '800.1.12', 'Kesejahteraan Pegawai', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(706, '800.1.13', 'Administrasi Perseorangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(707, '800.1.14', 'Penilaian Kompetensi', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(708, '800.1.2', 'Formasi dan Pengadaan Pegawai', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(709, '800.1.3', 'Mutasi Pegawai', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(710, '800.1.4', 'Pengembangan Karir', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(711, '800.1.5', 'Kinerja Aparatur Sipil Negara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(712, '800.1.6', 'Kode Etik, Disiplin, Pemberhentian dan Pensiun ASN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(713, '800.1.7', 'Bantuan Hukum', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(714, '800.1.8', 'Status dan Kedudukan Pegawai', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(715, '800.1.9', 'Sistem Informasi Kepegawaian', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(716, '800.2', 'PENDIDIKAN DAN PELATIHAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(717, '800.2.1', 'Kebijakan di bidang Pendidikan dan Pelatihan yang dilakukan oleh Pemerintah Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(718, '800.2.2', 'Pendidikan dan Pelatihan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(719, '800.2.3', 'Widyaiswara', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(720, '800.2.4', 'Penyelenggaraan Diklat', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(721, '800.2.5', 'Alumni', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(722, '900', 'KEUANGAN', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(723, '900.1', 'KEUANGAN DAERAH', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(724, '900.1.1', 'Rencana Anggaran Pendapatan dan Belanja Daerah (RAPBD) dan Anggaran Pendapatan dan Belanja Daerah Perubahan(APBD-P)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(725, '900.1.10', 'Pelaksanaan Anggaran PILKADA dan Anggaran Biaya Bantuan Pemilu', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(726, '900.1.11', 'Pemeriksaan/Pengawasan Keuangan Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(727, '900.1.12', 'Anggaran Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(728, '900.1.13', 'Pendapatan dan Investasi Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(729, '900.1.14', 'Fasilitasi Dana Perimbangan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(730, '900.1.15', 'Pelaksanaan Dan Pertanggungjawaban Keuangan Daerah', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(731, '900.1.2', 'Penyusunan Anggaran', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(732, '900.1.3', 'Pelaksanaan Anggaran', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(733, '900.1.4', 'Pinjaman/Hibah Luar Negeri', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(734, '900.1.5', 'Pengelolaan APBD/Dana Pinjaman/Hibah Luar Negeri (PHLN)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(735, '900.1.6', 'Sistem Akuntansi Keuangan Daerah (SAKD)', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(736, '900.1.7', 'Penyaluran Anggaran Tugas Pembantuan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(737, '900.1.8', 'Penerimaan Anggaran Tugas Pembantuan', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59'),
(738, '900.1.9', 'Penyusunan Anggaran Pilkada dan Biaya Bantuan Pemilu Dari APBD meliputi: Kebijakan Keuangan Pilkada dan Penyusunan Anggaran Bantuan Pemilu, Peraturan/Pedoman/Standar Belanja Pegawai, Barang dan Jasa, Operasional dan Kontingensi untuk Biaya Pilkada dan Bantuan Pemilu, Bahan Usulan Rencana Kegiatan dan Anggaran (RKA) Pilkada KPUD dan Panwasda Kota, PPK, PPS, KPPS dan Permohonan Pengajuan RKA KPUD dan Panwas, Berkas Pembahasan RKA Pilkada dan Bantuan Pemilu, Rencana Anggaran Satuan Kerja (RASK) Pilkada dan Bantuan Pemilu Kota, Dokumen Rancangan Anggaran Satuan Kerja (DRASK) Pilkada KPUD dan Panwas Kota dan Bantuan Biaya Pemilu dari APBD, Berkas Pembentukan Dana Cadangan Pilkada, Bahan Rapat Rancangan Peraturan Daerah tentang Pilkada, dan Bantuan Biaya Pemilu dari APBD, Nota Persetujuan DPRD tentang Perda APBD Pilkada dan Bantuan Biaya Pemilu dari APBD', '-', '2026-03-02 04:24:59', '2026-03-02 04:24:59');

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
(4, '2026_03_02_103004_create_permission_tables', 2),
(5, '2026_03_02_103940_create_departments_table', 3),
(6, '2026_03_02_103940_create_employees_table', 3),
(7, '2026_03_02_105309_add_user_id_to_employees_table', 4),
(8, '2026_03_02_112318_create_surat_masuks_table', 5),
(9, '2026_03_02_112945_add_tautan_to_surat_masuk_table', 6),
(10, '2026_03_02_121933_create_instansis_table', 7),
(11, '2026_03_02_124320_create_surat_keluars_table', 8),
(12, '2026_03_02_131544_create_kode_klasifikasis_table', 9),
(13, '2026_03_03_054443_create_surat_tugas_table', 10),
(14, '2026_03_03_054444_create_employee_surat_tugas_table', 10),
(15, '2026_03_03_061450_add_department_id_to_surat_tugas_table', 11),
(16, '2026_03_03_063506_add_camat_info_to_instansi_table', 12),
(17, '2026_03_03_070053_add_nip_to_users_table', 13);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(1, 'App\\Models\\User', 7);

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
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'view_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(2, 'view_any_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(3, 'create_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(4, 'update_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(5, 'restore_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(6, 'restore_any_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(7, 'replicate_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(8, 'reorder_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(9, 'delete_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(10, 'delete_any_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(11, 'force_delete_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(12, 'force_delete_any_department', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(13, 'view_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(14, 'view_any_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(15, 'create_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(16, 'update_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(17, 'restore_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(18, 'restore_any_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(19, 'replicate_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(20, 'reorder_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(21, 'delete_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(22, 'delete_any_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(23, 'force_delete_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(24, 'force_delete_any_employee', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(25, 'view_role', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(26, 'view_any_role', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(27, 'create_role', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(28, 'update_role', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(29, 'delete_role', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(30, 'delete_any_role', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(31, 'view_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(32, 'view_any_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(33, 'create_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(34, 'update_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(35, 'restore_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(36, 'restore_any_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(37, 'replicate_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(38, 'reorder_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(39, 'delete_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(40, 'delete_any_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(41, 'force_delete_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(42, 'force_delete_any_user', 'web', '2026-03-02 03:06:20', '2026-03-02 03:06:20'),
(43, 'view_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(44, 'view_any_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(45, 'create_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(46, 'update_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(47, 'restore_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(48, 'restore_any_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(49, 'replicate_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(50, 'reorder_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(51, 'delete_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(52, 'delete_any_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(53, 'force_delete_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(54, 'force_delete_any_surat::keluar', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(55, 'view_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(56, 'view_any_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(57, 'create_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(58, 'update_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(59, 'restore_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(60, 'restore_any_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(61, 'replicate_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(62, 'reorder_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(63, 'delete_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(64, 'delete_any_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(65, 'force_delete_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53'),
(66, 'force_delete_any_surat::masuk', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'web', '2026-03-02 02:30:12', '2026-03-02 02:30:12'),
(2, 'Operator Surat', 'web', '2026-03-02 06:26:53', '2026-03-02 06:26:53');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 2),
(44, 2),
(45, 2),
(46, 2),
(47, 2),
(48, 2),
(49, 2),
(50, 2),
(51, 2),
(52, 2),
(53, 2),
(54, 2),
(55, 2),
(56, 2),
(57, 2),
(58, 2),
(59, 2),
(60, 2),
(61, 2),
(62, 2),
(63, 2),
(64, 2),
(65, 2),
(66, 2);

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
('MRWmfXSliHxjXBKXLZFTPK0FVa9xwDdm44uWUm1b', 1, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo3OntzOjY6Il90b2tlbiI7czo0MDoiOThyQmFUOWdzMzNIT3VaWkZMM1FkdGs2dmQ1UzVlTVg1WklveXpobSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbiI7czo1OiJyb3V0ZSI7czozMDoiZmlsYW1lbnQuYWRtaW4ucGFnZXMuZGFzaGJvYXJkIjt9czozOiJ1cmwiO2E6MDp7fXM6ODoiZmlsYW1lbnQiO2E6MDp7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6ImFmNDMwNTg5Mjk1MDdjYTYyMDc5ZDNiNmIyNTZjZjVjOTQxMmY1YzE3ZTYyYjJiNzU2ZDdkYjdhNTg2MzllMjgiO30=', 1772524781);

-- --------------------------------------------------------

--
-- Table structure for table `surat_keluar`
--

CREATE TABLE `surat_keluar` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `no_surat` varchar(255) NOT NULL,
  `tgl_surat` date NOT NULL,
  `tujuan` varchar(255) NOT NULL,
  `perihal` varchar(255) NOT NULL,
  `sifat` enum('Biasa','Penting','Segera','Rahasia') NOT NULL DEFAULT 'Biasa',
  `kode_klasifikasi` varchar(255) DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `tautan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `surat_keluar`
--

INSERT INTO `surat_keluar` (`id`, `no_surat`, `tgl_surat`, `tujuan`, `perihal`, `sifat`, `kode_klasifikasi`, `department_id`, `file`, `tautan`, `created_at`, `updated_at`) VALUES
(1, '03-02.001', '2026-03-02', 'xxx', 'xxx', 'Penting', '000.2.4', 2, NULL, 'https://jdih.bandung.go.id/home/produk-hukum/peraturan-perundang-undangan-pusat/23372', '2026-03-02 06:25:41', '2026-03-02 06:26:02');

-- --------------------------------------------------------

--
-- Table structure for table `surat_masuk`
--

CREATE TABLE `surat_masuk` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pengirim` varchar(255) NOT NULL,
  `no_surat` varchar(255) NOT NULL,
  `perihal` varchar(255) NOT NULL,
  `sifat` enum('Biasa','Penting','Segera','Rahasia') NOT NULL DEFAULT 'Biasa',
  `tgl_surat` date NOT NULL,
  `tgl_masuk` date NOT NULL,
  `tgl_kegiatan` date DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `tautan` varchar(255) DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `surat_masuk`
--

INSERT INTO `surat_masuk` (`id`, `pengirim`, `no_surat`, `perihal`, `sifat`, `tgl_surat`, `tgl_masuk`, `tgl_kegiatan`, `file`, `tautan`, `department_id`, `created_at`, `updated_at`) VALUES
(1, 'Dinas Kependudukan dan Pencatatan Sipil', '470/125/Disdukcapil/2026', 'Undangan Sosialisasi Pembaruan Data SIAK', 'Penting', '2026-02-28', '2026-03-02', '2026-03-02', NULL, 'https://drive.google.com/file/d/contoh-link-undangan-siak', 2, '2026-03-02 03:44:57', '2026-03-02 04:01:12'),
(2, 'Bupati Buleleng', '005/342/Setda/2026', 'Undangan Rapat Koordinasi Trantibum', 'Segera', '2026-03-01', '2026-03-02', '2026-03-10', NULL, 'https://drive.google.com/file/d/contoh-link-rapat-trantib', 3, '2026-03-02 03:44:57', '2026-03-02 03:44:57'),
(3, 'Badan Kepegawaian dan Pengembangan SDM', '800/102/BKPSDM/2026', 'Edaran Pemutakhiran Data ASN', 'Biasa', '2026-02-25', '2026-03-01', NULL, 'surat-masuk/01KJQ5WRHQA1FZ2XVCQ7XYY1K3.pdf', NULL, 4, '2026-03-02 03:44:57', '2026-03-02 06:42:55');

-- --------------------------------------------------------

--
-- Table structure for table `surat_tugas`
--

CREATE TABLE `surat_tugas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `no_surat` varchar(255) DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `dasar_penugasan` text NOT NULL,
  `maksud_tujuan` text NOT NULL,
  `tempat_tujuan` varchar(255) NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `status` enum('Draft','Menunggu Kasi','Menunggu Sekcam','Disetujui','Ditolak') NOT NULL DEFAULT 'Draft',
  `file` varchar(255) DEFAULT NULL,
  `tautan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `surat_tugas`
--

INSERT INTO `surat_tugas` (`id`, `no_surat`, `department_id`, `dasar_penugasan`, `maksud_tujuan`, `tempat_tujuan`, `tgl_mulai`, `tgl_selesai`, `status`, `file`, `tautan`, `created_at`, `updated_at`) VALUES
(1, '900/001/III/2026', NULL, 'xalla', 'sasassasa', 'asasasasasasasasassas', '2026-03-03', '2026-03-03', 'Disetujui', NULL, NULL, '2026-03-02 22:01:43', '2026-03-02 22:12:23');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `nip` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `nip`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'dewa wira', '198804012010011004', 'greenw1r4@gmail.com', NULL, '$2y$12$4NoiyZ1PzRJMBSU3Pj.EVumHT1WM8V1zdrCMnG7T05FS8iFfsB486', NULL, '2026-03-02 02:28:13', '2026-03-02 02:31:15'),
(2, 'sdsdsdsdsdsds', '112233', 'operator@operator.com', NULL, '$2y$12$h1Jwt1jKhT6X82Ieuy8iL.B73DIUuVMhKSHTs2FjczinxYZL.UT8.', NULL, '2026-03-02 03:03:23', '2026-03-02 23:31:39'),
(3, 'Dewa Wira', NULL, 'sekcam@buleleng.go.id', NULL, '$2y$12$h6SC6Rk.VdhwnQT25mfWludcX9hgbuaMC07bG7z78cs2IWQDCHQea', NULL, '2026-03-02 03:44:57', '2026-03-02 03:44:57'),
(4, 'Putu Agus', NULL, 'kasipem@buleleng.go.id', NULL, '$2y$12$O0m0jmBf7j6sVtNRmb0NfO9lNjqQh3CWb8h/KFS/qyj08HYAXu39a', NULL, '2026-03-02 03:44:57', '2026-03-02 03:44:57'),
(5, 'Kadek Ayu', NULL, 'umum@buleleng.go.id', NULL, '$2y$12$04mBJs.OczYnjv98IeskreyvgAw9oL5opq37th3/tKOmit6j40wpy', NULL, '2026-03-02 03:44:57', '2026-03-02 03:44:57'),
(6, 'Test User', NULL, 'test@example.com', '2026-03-02 03:44:57', '$2y$12$/eeK.qtQ9reMGiYrRC5DK.Af5rzz1yW6Argl4I5DPNp2z33mBJGZK', 'njFFgCQnp3', '2026-03-02 03:44:57', '2026-03-02 03:44:57'),
(7, 'admin', NULL, 'superadmin@app.test', NULL, '$2y$12$n4Ys8dc/Bg0Ny6l6Vdxu/.yH7EqMsPqQXGHjp6gTH/mvW67g76xmy', NULL, '2026-03-02 23:14:20', '2026-03-02 23:14:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_nip_unique` (`nip`),
  ADD KEY `employees_department_id_foreign` (`department_id`),
  ADD KEY `employees_user_id_foreign` (`user_id`);

--
-- Indexes for table `employee_surat_tugas`
--
ALTER TABLE `employee_surat_tugas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_surat_tugas_surat_tugas_id_foreign` (`surat_tugas_id`),
  ADD KEY `employee_surat_tugas_employee_id_foreign` (`employee_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `instansi`
--
ALTER TABLE `instansi`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `kode_klasifikasi`
--
ALTER TABLE `kode_klasifikasi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_klasifikasi_kode_unique` (`kode`);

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
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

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
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `surat_keluar`
--
ALTER TABLE `surat_keluar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `surat_keluar_department_id_foreign` (`department_id`);

--
-- Indexes for table `surat_masuk`
--
ALTER TABLE `surat_masuk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `surat_masuk_department_id_foreign` (`department_id`);

--
-- Indexes for table `surat_tugas`
--
ALTER TABLE `surat_tugas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `surat_tugas_department_id_foreign` (`department_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_nip_unique` (`nip`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `employee_surat_tugas`
--
ALTER TABLE `employee_surat_tugas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `instansi`
--
ALTER TABLE `instansi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kode_klasifikasi`
--
ALTER TABLE `kode_klasifikasi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=739;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `surat_keluar`
--
ALTER TABLE `surat_keluar`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `surat_masuk`
--
ALTER TABLE `surat_masuk`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `surat_tugas`
--
ALTER TABLE `surat_tugas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `employees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `employee_surat_tugas`
--
ALTER TABLE `employee_surat_tugas`
  ADD CONSTRAINT `employee_surat_tugas_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `employee_surat_tugas_surat_tugas_id_foreign` FOREIGN KEY (`surat_tugas_id`) REFERENCES `surat_tugas` (`id`) ON DELETE CASCADE;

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

--
-- Constraints for table `surat_keluar`
--
ALTER TABLE `surat_keluar`
  ADD CONSTRAINT `surat_keluar_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `surat_masuk`
--
ALTER TABLE `surat_masuk`
  ADD CONSTRAINT `surat_masuk_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `surat_tugas`
--
ALTER TABLE `surat_tugas`
  ADD CONSTRAINT `surat_tugas_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
