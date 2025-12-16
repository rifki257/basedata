-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 16, 2025 at 10:54 AM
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
-- Database: `sistem_lelang`
--

-- --------------------------------------------------------

--
-- Table structure for table `history_lelang`
--

CREATE TABLE `history_lelang` (
  `id_history` int NOT NULL,
  `id_lelang` int DEFAULT NULL,
  `id_barang` int DEFAULT NULL,
  `id_user` int DEFAULT NULL,
  `penawaran_harga` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `waktu_penawaran` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_pemenang` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `history_lelang`
--

INSERT INTO `history_lelang` (`id_history`, `id_lelang`, `id_barang`, `id_user`, `penawaran_harga`, `created_at`, `waktu_penawaran`, `id_pemenang`) VALUES
(50, NULL, 37, 13, 122000000, '2025-12-16 09:55:57', '2025-12-16 09:55:57', NULL),
(51, NULL, 37, 13, 123000000, '2025-12-16 09:56:09', '2025-12-16 09:56:09', NULL),
(52, NULL, 37, 13, 155000000, '2025-12-16 10:09:30', '2025-12-16 10:09:30', NULL),
(53, NULL, 38, 13, 70000000, '2025-12-16 10:50:05', '2025-12-16 10:50:05', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sosmed`
--

CREATE TABLE `sosmed` (
  `id` int NOT NULL,
  `link` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sosmed`
--

INSERT INTO `sosmed` (`id`, `link`) VALUES
(9, 'https://www.facebook.com/?locale=id_ID');

-- --------------------------------------------------------

--
-- Table structure for table `tb_barang`
--

CREATE TABLE `tb_barang` (
  `id_barang` int NOT NULL,
  `img` varchar(255) DEFAULT NULL,
  `nama_barang` varchar(25) DEFAULT NULL,
  `harga_awal` bigint NOT NULL,
  `tahun` year DEFAULT NULL,
  `transmisi` enum('Manual','Matic') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `seat` enum('1-2','4-5','7+') DEFAULT NULL,
  `deskripsi_barang` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status_lelang` tinyint(1) NOT NULL DEFAULT '0',
  `filter` enum('Motor','Car') NOT NULL,
  `end_time` datetime DEFAULT NULL,
  `start_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_barang`
--

INSERT INTO `tb_barang` (`id_barang`, `img`, `nama_barang`, `harga_awal`, `tahun`, `transmisi`, `seat`, `deskripsi_barang`, `created_at`, `status_lelang`, `filter`, `end_time`, `start_time`) VALUES
(37, '[\"1764039498_0.jpg\"]', 'm1', 120000000, '2021', 'Manual', '4-5', 'mobil peninggalan firaun', '2025-11-25 02:58:18', 1, 'Car', '2025-12-16 10:20:20', NULL),
(38, '[\"1765878175_0.png\"]', 'panci', 60000000, '2021', 'Manual', '4-5', 'asd', '2025-12-16 09:42:55', 1, 'Motor', '2025-12-16 10:54:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_lelang`
--

CREATE TABLE `tb_lelang` (
  `id_lelang` int NOT NULL,
  `id_barang` int DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_user` int DEFAULT NULL,
  `id_petugas` int DEFAULT NULL,
  `status` enum('dibuka','ditutup') DEFAULT NULL,
  `status_lelang` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_lelang`
--

INSERT INTO `tb_lelang` (`id_lelang`, `id_barang`, `end_time`, `created_at`, `id_user`, `id_petugas`, `status`, `status_lelang`) VALUES
(9, 37, NULL, '2025-12-16 09:57:06', 13, 29, NULL, 1),
(10, 37, NULL, '2025-12-16 10:18:03', 13, 29, NULL, 1),
(11, 37, NULL, '2025-12-16 10:18:11', 13, 29, NULL, 1),
(12, 37, NULL, '2025-12-16 10:18:42', 13, 29, NULL, 1),
(13, 37, NULL, '2025-12-16 10:37:58', 13, 29, NULL, 1),
(14, 37, NULL, '2025-12-16 10:51:26', 13, 28, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tb_masyarakat`
--

CREATE TABLE `tb_masyarakat` (
  `id_user` int NOT NULL,
  `nama_lengkap` varchar(25) DEFAULT NULL,
  `username` varchar(25) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `telp` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_masyarakat`
--

INSERT INTO `tb_masyarakat` (`id_user`, `nama_lengkap`, `username`, `email`, `password`, `telp`) VALUES
(11, 'asep', 'asep123', 'asep@gmail.com', '$2y$10$CU0OhthvsyYFO.Q.Xw8ccOrlQ35WCl7OR2zyQx3JFdykKH1uMeimK', '123'),
(12, 'Budi Santoso', 'budi123', 'budi@example.com', '123456', '08123456789'),
(13, 'ireng', 'ireng', 'ireng@gmail.com', '$2y$10$uOQKZZfBVkpvoojTq4XeY.9sU8Hang7CaRP/BKBdvQ55tl2AJgLgq', '1028786732332');

-- --------------------------------------------------------

--
-- Table structure for table `tb_petugas`
--

CREATE TABLE `tb_petugas` (
  `id_petugas` int NOT NULL,
  `nama_petugas` varchar(25) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `role` enum('admin','petugas') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_petugas`
--

INSERT INTO `tb_petugas` (`id_petugas`, `nama_petugas`, `email`, `password`, `role`) VALUES
(26, 'q', 'q@gmail.com', '$2y$10$cDqaZIE53dG62wXHFKj3X.M06TQGTe01uKP/vcoanqE9PKN4gBl/2', 'admin'),
(27, 'a', 'a@gmail.com', '$2y$10$BSYODXciajRh2uEBam1Ea.K7eYjiGy2S6qg3hDGMUK6dLwrYyvFy6', 'petugas'),
(28, 'asep', 'asep@gmail.com', '$2y$10$ZWPmJHy2NzMG3bIETazQqO9Fgh.tfwvcu.o3A0sI5B1ic4ioaeUbu', 'admin'),
(29, 'saep', 'saep@gmail.com', '$2y$10$h6Z3RGumfKdM6n43Azgdue5iEGyzwNmKHoImSqngnGFNr2jZ3hAKS', 'petugas');

-- --------------------------------------------------------

--
-- Table structure for table `tb_user`
--

CREATE TABLE `tb_user` (
  `id_user` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `no_telp` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_user`
--

INSERT INTO `tb_user` (`id_user`, `nama`, `no_telp`, `created_at`) VALUES
(1, 'yanto', '232', '2025-09-19 02:39:58'),
(2, 'yanto', '232', '2025-09-19 02:41:08'),
(3, 'yanto', '32', '2025-09-19 02:43:07'),
(4, 'yanto', '2', '2025-09-19 03:01:05');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `history_lelang`
--
ALTER TABLE `history_lelang`
  ADD PRIMARY KEY (`id_history`),
  ADD KEY `id_lelang` (`id_lelang`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `sosmed`
--
ALTER TABLE `sosmed`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_barang`
--
ALTER TABLE `tb_barang`
  ADD PRIMARY KEY (`id_barang`);

--
-- Indexes for table `tb_lelang`
--
ALTER TABLE `tb_lelang`
  ADD PRIMARY KEY (`id_lelang`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_petugas` (`id_petugas`);

--
-- Indexes for table `tb_masyarakat`
--
ALTER TABLE `tb_masyarakat`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `tb_petugas`
--
ALTER TABLE `tb_petugas`
  ADD PRIMARY KEY (`id_petugas`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `history_lelang`
--
ALTER TABLE `history_lelang`
  MODIFY `id_history` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `sosmed`
--
ALTER TABLE `sosmed`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tb_barang`
--
ALTER TABLE `tb_barang`
  MODIFY `id_barang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `tb_lelang`
--
ALTER TABLE `tb_lelang`
  MODIFY `id_lelang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tb_masyarakat`
--
ALTER TABLE `tb_masyarakat`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tb_petugas`
--
ALTER TABLE `tb_petugas`
  MODIFY `id_petugas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `history_lelang`
--
ALTER TABLE `history_lelang`
  ADD CONSTRAINT `history_lelang_ibfk_1` FOREIGN KEY (`id_lelang`) REFERENCES `tb_lelang` (`id_lelang`),
  ADD CONSTRAINT `history_lelang_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `tb_barang` (`id_barang`),
  ADD CONSTRAINT `history_lelang_ibfk_3` FOREIGN KEY (`id_user`) REFERENCES `tb_masyarakat` (`id_user`);

--
-- Constraints for table `tb_lelang`
--
ALTER TABLE `tb_lelang`
  ADD CONSTRAINT `tb_lelang_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `tb_barang` (`id_barang`),
  ADD CONSTRAINT `tb_lelang_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `tb_masyarakat` (`id_user`),
  ADD CONSTRAINT `tb_lelang_ibfk_3` FOREIGN KEY (`id_petugas`) REFERENCES `tb_petugas` (`id_petugas`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
