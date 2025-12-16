-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 16, 2025 at 10:57 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `peternakan`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int UNSIGNED NOT NULL,
  `username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'admin', 'admin', '$2y$10$judqnMcKcB5QGW2kpi99v.w0/c8RlF8sc6frBq9uzPNH2HC6r1iX.', '2025-10-10 02:34:30'),
(2, 'minjo', 'minjo@gmail.com', '$2y$10$qX6Sl02xhUgTg4AXjTkebuVY79Hzi.N2Zp8mZl0gB6Vrfj8sx1Q.a', '2025-10-10 02:35:07'),
(3, 'hihu', 'hihu@gmail.com', '$2y$10$dnczWPhurG8Pt3FuThSo6.gKqWByfVoFGF8FZSY.XXZhuzcZDkfmS', '2025-10-10 07:03:35'),
(4, 'ipus', 'ipus@gmail.com', '$2y$10$c7DWECTIgnTW62Qj/vmVfOzPLWrhXh//Uz/mFsDLIKFePsuyjXYaO', '2025-10-10 07:27:27'),
(5, 'amin', 'amin@gmail.com', '$2y$10$sR5CLKNswpTTC1Ilxj8ydOoqmfTCGKW/C1Oeb4HVAh9QxIQK.VEM2', '2025-10-21 02:28:40');

-- --------------------------------------------------------

--
-- Table structure for table `artikel`
--

CREATE TABLE `artikel` (
  `id_artikel` int NOT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `isi_artikel` text,
  `penulis` varchar(100) DEFAULT NULL,
  `id_kategori` int DEFAULT NULL,
  `tanggal_publikasi` datetime DEFAULT CURRENT_TIMESTAMP,
  `jumlah_dilihat` int DEFAULT '0',
  `gambar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `artikel`
--

INSERT INTO `artikel` (`id_artikel`, `judul`, `isi_artikel`, `penulis`, `id_kategori`, `tanggal_publikasi`, `jumlah_dilihat`, `gambar`) VALUES
(8, 'KEGIATAN EDUKASI BAGI PETERNAK SAPI SEBAGAI UPAYA PENANGGULANGAN WABAH DI KABUPATEN MERAUKE', '1760020549_artikel_KEGIATAN_EDUKASI_BAGI_PETERNAK_SAPI_SEBAGAI_UPAYA_.pdf', 'Mitra Mahajana', 13, '2025-10-09 21:35:49', 8, '1760020549_gambar_Gemini_Generated_Image_d7gct7d7gct7d7gc.png'),
(9, 'EDUKASI MANAJEMEN PEMELIHARAAN TERNAK KAMBING BAGI PETERNAK DI NUSA TENGGARA TIMUR', '1760020720_artikel_EDUKASI_MANAJEMEN_PEMELIHARAAN_TERNAK_KAMBING_BAGI.pdf', 'Jurnal Masyarakat Mandiri', 12, '2025-10-09 21:38:40', 50, '1760020720_gambar_1.png'),
(10, 'POTENSI PETERNAK DAN STRUKTUR POPULASI KERBAU', '1760021137_artikel_13994_32410_1_PB.pdf', 'Harmoko, Usman dan Zainal', 14, '2025-10-09 21:45:37', 18, '1760021137_gambar_Gemini_Generated_Image_i09av2i09av2i09a.png');

-- --------------------------------------------------------

--
-- Table structure for table `jawaban`
--

CREATE TABLE `jawaban` (
  `id_jawaban` int NOT NULL,
  `id_pertanyaan` int DEFAULT NULL,
  `id_penjawab` int DEFAULT NULL,
  `isi_jawaban` text,
  `tanggal_jawab` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jawaban`
--

INSERT INTO `jawaban` (`id_jawaban`, `id_pertanyaan`, `id_penjawab`, `isi_jawaban`, `tanggal_jawab`) VALUES
(40, 59, 15, 'sari roti', '2025-10-21 09:43:29'),
(41, 60, 15, 'tramadol', '2025-10-21 09:44:02'),
(42, 61, 15, 'kontreksin', '2025-10-21 13:12:38'),
(43, 62, 15, 'kontreksin', '2025-10-21 14:11:06'),
(44, 63, 5, 'haiiii', '2025-10-29 13:09:53'),
(45, 64, 5, 'kjaksdhiahidwd', '2025-10-29 13:36:49'),
(46, 65, 5, 'adwdawd', '2025-10-29 13:36:51'),
(47, 66, 5, '3f2f2f', '2025-10-29 13:36:54'),
(48, 67, 5, 'awdawdadqwfewfwef2333212', '2025-10-29 13:45:43'),
(49, 68, 5, 'nungguin ya \r\n', '2025-10-29 18:47:51'),
(50, 69, 16, 'ya mangan dedek', '2025-12-16 17:56:28');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_artikel`
--

CREATE TABLE `kategori_artikel` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_artikel`
--

INSERT INTO `kategori_artikel` (`id_kategori`, `nama_kategori`) VALUES
(12, 'kambing'),
(13, 'sapi'),
(14, 'kerbau');

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id_notifikasi` int NOT NULL,
  `id_user` int NOT NULL,
  `pesan` varchar(255) NOT NULL,
  `link` varchar(255) DEFAULT '#',
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notifikasi`
--

INSERT INTO `notifikasi` (`id_notifikasi`, `id_user`, `pesan`, `link`, `is_read`, `created_at`) VALUES
(1, 4, 'Hai , pertanyaan Anda sudah dijawab oleh admin.', '../page/notifikasi/index.php', 1, '2025-10-09 10:40:51'),
(2, 4, 'Hai , pertanyaan Anda sudah dijawab oleh admin.', '../page/notifikasi/index.php', 1, '2025-10-09 11:07:24'),
(3, 4, 'Hai , pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 1, '2025-10-09 11:08:07'),
(4, 4, 'Hai , pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 1, '2025-10-09 11:28:21'),
(5, 6, 'Hai udin, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-09 12:54:13'),
(6, 4, 'Hai , pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 1, '2025-10-09 12:56:08'),
(7, 6, 'Hai udin, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-09 12:59:03'),
(8, 7, 'Hai saipudin, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-09 13:14:03'),
(9, 4, 'Hai , pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 1, '2025-10-09 13:19:48'),
(10, 7, 'Hai saipudin, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-09 14:48:34'),
(11, 14, 'Hai as, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 1, '2025-10-10 03:22:18'),
(12, 14, 'Hai as, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-10 06:04:58'),
(13, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:16'),
(14, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:16'),
(15, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:17'),
(16, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:18'),
(17, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:18'),
(18, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:19'),
(19, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:19'),
(20, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:19'),
(21, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:19'),
(22, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:19'),
(23, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:20'),
(24, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:20'),
(25, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:20'),
(26, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:20'),
(27, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:20'),
(28, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:21'),
(29, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:21'),
(30, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:21'),
(31, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:21'),
(32, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:21'),
(33, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:21'),
(34, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:22'),
(35, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:22'),
(36, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:22'),
(37, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:22'),
(38, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:22'),
(39, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:23'),
(40, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:23'),
(41, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:23'),
(42, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:23'),
(43, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:23'),
(44, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:23'),
(45, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:24'),
(46, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:24'),
(47, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:27'),
(48, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:27'),
(49, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:28'),
(50, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:28'),
(51, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:28'),
(52, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:31'),
(53, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:31'),
(54, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:31'),
(55, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:31'),
(56, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:32'),
(57, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:32'),
(58, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:37'),
(59, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:37'),
(60, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:38'),
(61, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:38'),
(62, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:47'),
(63, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:49'),
(64, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:31:56'),
(65, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:03'),
(66, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:03'),
(67, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:03'),
(68, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:04'),
(69, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:04'),
(70, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:04'),
(71, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:04'),
(72, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:04'),
(73, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:08'),
(74, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:32:08'),
(75, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:08'),
(76, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:08'),
(77, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:09'),
(78, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:09'),
(79, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:09'),
(80, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:09'),
(81, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:09'),
(82, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:09'),
(83, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:10'),
(84, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:10'),
(85, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:10'),
(86, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=70', 0, '2025-10-10 06:32:10'),
(87, 14, 'Pertanyaan Anda sudah dijawab', '../section/notifikasi/index.php?id_pertanyaan', 0, '2025-10-10 06:33:13'),
(88, 14, 'Pertanyaan Anda sudah dijawab', '../section/notifikasi/index.php?id_pertanyaan', 0, '2025-10-10 06:33:13'),
(89, 14, 'Pertanyaan Anda sudah dijawab', '../section/notifikasi/index.php?id_pertanyaan', 0, '2025-10-10 06:33:14'),
(90, 14, 'Pertanyaan Anda sudah dijawab', '../section/notifikasi/index.php?id_pertanyaan', 0, '2025-10-10 06:33:19'),
(91, 14, 'Pertanyaan Anda sudah dijawab', '../section/notifikasi/index.php?id_pertanyaan', 0, '2025-10-10 06:33:19'),
(92, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/index.php?id_pertanyaan', 0, '2025-10-10 06:33:20'),
(93, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/index.php?id_pertanyaan', 0, '2025-10-10 06:33:23'),
(94, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/index.php?id_pertanyaan', 0, '2025-10-10 06:33:26'),
(95, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan', 0, '2025-10-10 06:33:32'),
(96, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan', 0, '2025-10-10 06:33:32'),
(97, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan', 0, '2025-10-10 06:33:33'),
(98, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=', 0, '2025-10-10 06:33:42'),
(99, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=', 0, '2025-10-10 06:33:42'),
(100, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan', 0, '2025-10-10 06:33:49'),
(101, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan', 0, '2025-10-10 06:33:49'),
(102, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan', 0, '2025-10-10 06:33:52'),
(103, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:34:48'),
(104, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:34:48'),
(105, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:34:48'),
(106, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan=123', 0, '2025-10-10 06:34:48'),
(107, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan', 0, '2025-10-10 06:35:22'),
(108, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php?id_pertanyaan', 0, '2025-10-10 06:35:22'),
(109, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:22'),
(110, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:24'),
(111, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:24'),
(112, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:25'),
(113, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:29'),
(114, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:32'),
(115, 14, 'Pertanyaan Anda sudah dijawab', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:35'),
(116, 14, '', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:47'),
(117, 14, '', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:47'),
(118, 14, '', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:47'),
(119, 14, '', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:48'),
(120, 14, '', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:48'),
(121, 14, '', './section/notifikasi/detail.php', 0, '2025-10-10 06:35:48'),
(122, 14, '', '', 0, '2025-10-10 06:35:59'),
(123, 14, '', '', 0, '2025-10-10 06:35:59'),
(124, 14, '', '', 0, '2025-10-10 06:35:59'),
(125, 14, '', '', 0, '2025-10-10 06:36:00'),
(126, 14, '', '', 0, '2025-10-10 06:36:00'),
(127, 14, '', '', 0, '2025-10-10 06:36:00'),
(128, 14, '', '', 0, '2025-10-10 06:36:00'),
(129, 14, '', '', 0, '2025-10-10 06:36:00'),
(130, 14, '', '', 0, '2025-10-10 06:36:01'),
(131, 14, '', '', 0, '2025-10-10 06:36:01'),
(132, 14, '', '', 0, '2025-10-10 06:36:01'),
(133, 14, 'Hai as, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-10 06:37:08'),
(134, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-10 07:03:01'),
(135, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-10 07:03:57'),
(136, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-10 07:28:11'),
(137, 14, 'Hai as, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-10 07:44:10'),
(138, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-16 04:15:00'),
(139, 15, 'Hai sukri, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-21 02:43:29'),
(140, 15, 'Hai sukri, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-21 02:44:02'),
(141, 15, 'Hai sukri, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-21 06:12:38'),
(142, 15, 'Hai sukri, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-21 07:11:06'),
(143, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-29 06:09:53'),
(144, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-29 06:36:49'),
(145, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-29 06:36:51'),
(146, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-29 06:36:54'),
(147, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-29 06:45:43'),
(148, 5, 'Hai minjo, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-10-29 11:47:51'),
(149, 16, 'Hai ireng1234, pertanyaan Anda sudah dijawab.', '../page/notifikasi/index.php', 0, '2025-12-16 10:56:28');

-- --------------------------------------------------------

--
-- Table structure for table `pertanyaan`
--

CREATE TABLE `pertanyaan` (
  `id_pertanyaan` int NOT NULL,
  `id_pengguna` int DEFAULT NULL,
  `subjek` varchar(255) DEFAULT NULL,
  `isi_pertanyaan` text,
  `tanggal_tanya` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` enum('Menunggu Jawaban','Sudah Dijawab') DEFAULT 'Menunggu Jawaban'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pertanyaan`
--

INSERT INTO `pertanyaan` (`id_pertanyaan`, `id_pengguna`, `subjek`, `isi_pertanyaan`, `tanggal_tanya`, `status`) VALUES
(59, 15, 'tanya obat', 'obat apa agar sapi cepat gemuk\r\n', '2025-10-21 09:43:11', 'Sudah Dijawab'),
(60, 15, 'tanya obat', 'obat apa agar sapi cepat gemuk\r\n', '2025-10-21 09:43:49', 'Sudah Dijawab'),
(61, 15, 'obat apa yah', 'obat sakit perut kuda', '2025-10-21 13:12:26', 'Sudah Dijawab'),
(62, 15, 'tanya obat', 'obat agar sapi gemuk', '2025-10-21 14:10:50', 'Sudah Dijawab'),
(63, 5, 'tanya obat', 'hihu', '2025-10-29 13:09:32', 'Sudah Dijawab'),
(64, 5, 'tanya obat', 'asasda', '2025-10-29 13:34:43', 'Sudah Dijawab'),
(65, 5, 'tanya obat', '23e332e32e', '2025-10-29 13:34:49', 'Sudah Dijawab'),
(66, 5, 'tanya obat', 'loraemarejbfa\r\n', '2025-10-29 13:36:37', 'Sudah Dijawab'),
(67, 5, 'tanya obat', 'loraemarejbfa\r\nwefwefw', '2025-10-29 13:45:25', 'Sudah Dijawab'),
(68, 5, 'wef', 'qwefwqefqwefqwef', '2025-10-29 13:46:16', 'Sudah Dijawab'),
(69, 16, 'tanya aja penting', 'agar sapi gemuk giaimana ya \r\n', '2025-12-16 17:56:14', 'Sudah Dijawab');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `tanggal_gabung` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `nama_lengkap`, `email`, `tanggal_gabung`) VALUES
(4, 'admin', '$2y$10$8.HghIfSZNA0VSIYM0pfJuMIv3/Rn6Yrhy1uVAptVIs3X2JGsmKaO', NULL, 'admin@gmail.com', '2025-10-05 09:09:29'),
(5, 'minjo', '$2y$10$y3z82bn5MK8I/CSN9ObFJeCUY6rYhR1wsEKOrmDY60sStH0OlLBsq', 'minjo', 'minjo@gmail.com', '2025-10-06 10:56:36'),
(6, 'udin', '$2y$10$5PrjyhIrd3ZmAlbmxdGIRe4P1pi2aCdH6VYoBOBrwQIuwPNLmkg9.', 'udin', 'udin@gmail.com', '2025-10-09 19:50:50'),
(7, 'saipudin', '$2y$10$ndzrOSfEclcTu8g6B0lYg.hke1f4IQcXYgLUUGB4GlbFnphGnVYzG', 'saipudin', 'saipudin@gmail.com', '2025-10-09 20:13:27'),
(8, 'cakalang', '$2y$10$Glnq7Pmh2tDhGaOD96UPIuJv2uwHU2qWQSJDFz4mocN9rGA/6TTRG', NULL, 'cakalang@gmail.com', '2025-10-09 20:17:23'),
(9, 'inul', '$2y$10$/8NWf/qBKx1HIWZtxI/Wv.j.9BneoHKMPr4TcBFkl7Tgmc3mjmgNe', NULL, 'inul@gmail.com', '2025-10-10 08:20:42'),
(10, 'nano', '$2y$10$cL34/97fE5OK1OeJ5uAmKukWh3/FcAHLGEC0H05TAJJGTV6LjTyaC', 'nano', 'nano@gmail.com', '2025-10-10 08:24:05'),
(11, 'adminn', '$2y$10$jsLsm/20qj4s//iymmxdJ.uaOTYaWMdTWiPQV01bbBTPhyzZs3.2K', NULL, 'adminn@gmail.com', '2025-10-10 08:26:09'),
(12, NULL, '$2y$10$LC6SXwWMi//PD4aJDKInJOyVcAmdPKYmFro033SeA06xE3.Eo7sCy', 'jomin', 'jomin@gmail.com', '2025-10-10 08:29:46'),
(13, NULL, '$2y$10$he6z3vVQhSpvohju9vYO8ud7wOEILT7TF8v3nL8z2.VCxvCICLRlC', 'up', 'up@gmail.com', '2025-10-10 09:44:44'),
(14, 'as', '$2y$10$kOBRGhsyo8myh9EtXAAFA.kUlpJ4umPspyMag/10GGbTxneomymx6', 'as', 'as@gmail.com', '2025-10-10 09:48:37'),
(15, 'sukri', '$2y$10$O0CiV6SVLy7pvUkiqEwJ2uOQOS430XBlYZlNwsgoceoUYIFzhWuWO', 'sukri', 'sukri@gmail.com', '2025-10-21 09:42:34'),
(16, 'ireng1234', '$2y$10$NpuVt3OlCbhaAwWp3fHwVuA6n/ZgqCINf4ykRvNYaRmxs8cKqGqEK', 'ireng1234', 'ireng1234@gmail.com', '2025-12-16 17:55:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `artikel`
--
ALTER TABLE `artikel`
  ADD PRIMARY KEY (`id_artikel`),
  ADD KEY `nama_kategori` (`id_kategori`);

--
-- Indexes for table `jawaban`
--
ALTER TABLE `jawaban`
  ADD PRIMARY KEY (`id_jawaban`),
  ADD KEY `id_pertanyaan` (`id_pertanyaan`),
  ADD KEY `id_penjawab` (`id_penjawab`);

--
-- Indexes for table `kategori_artikel`
--
ALTER TABLE `kategori_artikel`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id_notifikasi`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `pertanyaan`
--
ALTER TABLE `pertanyaan`
  ADD PRIMARY KEY (`id_pertanyaan`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `artikel`
--
ALTER TABLE `artikel`
  MODIFY `id_artikel` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jawaban`
--
ALTER TABLE `jawaban`
  MODIFY `id_jawaban` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `kategori_artikel`
--
ALTER TABLE `kategori_artikel`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id_notifikasi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=150;

--
-- AUTO_INCREMENT for table `pertanyaan`
--
ALTER TABLE `pertanyaan`
  MODIFY `id_pertanyaan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `artikel`
--
ALTER TABLE `artikel`
  ADD CONSTRAINT `fk_artikel_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_artikel` (`id_kategori`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `jawaban`
--
ALTER TABLE `jawaban`
  ADD CONSTRAINT `jawaban_ibfk_1` FOREIGN KEY (`id_pertanyaan`) REFERENCES `pertanyaan` (`id_pertanyaan`),
  ADD CONSTRAINT `jawaban_ibfk_2` FOREIGN KEY (`id_penjawab`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `notifikasi_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `pertanyaan`
--
ALTER TABLE `pertanyaan`
  ADD CONSTRAINT `pertanyaan_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `users` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
