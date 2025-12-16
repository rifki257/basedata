-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 16, 2025 at 11:16 AM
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
-- Database: `uk3_cuci_kendaraan`
--

-- --------------------------------------------------------

--
-- Table structure for table `jenis_kendaraan`
--

CREATE TABLE `jenis_kendaraan` (
  `id` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jenis_kendaraan`
--

INSERT INTO `jenis_kendaraan` (`id`, `nama`, `created_at`) VALUES
(1, 'Mobil', '2025-10-22 22:16:42'),
(2, 'Motor', '2025-10-22 22:16:42');

-- --------------------------------------------------------

--
-- Table structure for table `laporan`
--

CREATE TABLE `laporan` (
  `id` int NOT NULL,
  `id_transaksi` int DEFAULT NULL,
  `jenis_laporan` varchar(50) DEFAULT NULL,
  `total_pendapatan` decimal(12,2) DEFAULT NULL,
  `tanggal_laporan` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `layanan`
--

CREATE TABLE `layanan` (
  `id` int NOT NULL,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nama_layanan` varchar(100) NOT NULL,
  `harga` decimal(10,2) NOT NULL,
  `id_jenis_kendaraan` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `layanan`
--

INSERT INTO `layanan` (`id`, `foto`, `nama_layanan`, `harga`, `id_jenis_kendaraan`) VALUES
(2, 'layanan_1763435147_691be28b5968a.jpg', 'Cuci Motor', 12000.00, 2),
(3, 'layanan_1763434725_691be0e53fcab.jpg', 'Cuci Mobil', 30000.00, 1),
(5, 'layanan_1764040322_69251e825988b.png', 'Paket 250ccup', 300000.00, 2),
(6, 'layanan_1764040869_692520a50e55a.png', 'Paket basic', 600000.00, 2);

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jabatan` varchar(50) DEFAULT NULL,
  `no_telepon` varchar(15) DEFAULT NULL,
  `alamat` text,
  `user_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id`, `nama`, `jabatan`, `no_telepon`, `alamat`, `user_id`) VALUES
(10, 'Ahmad Wijaya', 'Supervisor', '081234567890', 'Jl. Merdeka No. 123, Jakarta', 1),
(11, 'Siti Rahayu', 'Kasir', '081298765432', 'Jl. Sudirman No. 45, Jakarta', 2),
(12, 'Budi Santoso', 'Pencuci Kendaraan', '081345678901', 'Jl. Thamrin No. 67, Jakarta', 3),
(13, 'Dewi Lestari', 'Customer Service', '081356789012', 'Jl. Gatot Subroto No. 89, Jakarta', 4),
(14, 'Rudi Hermawan', 'Pencuci Kendaraan', '081367890123', 'Jl. Asia Afrika No. 101, Jakarta', 5);

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `no_telepon` varchar(15) DEFAULT NULL,
  `alamat` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id`, `nama`, `no_telepon`, `alamat`, `created_at`) VALUES
(2, 'Faiq', '123123', 'Batu', '2025-10-23 03:11:06'),
(3, 'Dimas', '4423123', 'Sleman', '2025-11-18 06:20:00'),
(4, 'sueb', '080309723', 'gang mangu', '2025-11-21 12:30:21');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int NOT NULL,
  `id_pelanggan` int DEFAULT NULL,
  `id_pegawai` int DEFAULT NULL,
  `id_layanan` int DEFAULT NULL,
  `total_bayar` decimal(10,2) NOT NULL,
  `status_cuci` enum('proses','selesai') DEFAULT 'proses',
  `tanggal_masuk` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `tanggal_selesai` timestamp NULL DEFAULT NULL,
  `status` enum('PROSES','SELESAI') NOT NULL DEFAULT 'PROSES'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id`, `id_pelanggan`, `id_pegawai`, `id_layanan`, `total_bayar`, `status_cuci`, `tanggal_masuk`, `tanggal_selesai`, `status`) VALUES
(5, 2, 11, 3, 30000.00, 'selesai', '2025-10-23 07:02:11', '2025-10-23 07:02:18', 'PROSES'),
(6, 2, 14, 3, 30000.00, 'selesai', '2025-11-18 02:06:46', '2025-11-18 02:34:59', 'PROSES'),
(7, 2, 10, 3, 30000.00, 'selesai', '2025-11-18 02:38:45', '2025-11-18 02:42:54', 'PROSES'),
(8, 2, 11, 3, 30000.00, 'selesai', '2025-11-18 06:09:48', '2025-11-18 06:10:02', 'PROSES'),
(9, 2, 10, 2, 12000.00, 'selesai', '2025-11-18 06:14:39', '2025-11-18 06:17:03', 'PROSES'),
(10, 3, 10, 2, 12000.00, 'selesai', '2025-11-20 12:03:00', NULL, 'PROSES'),
(11, 3, 11, 2, 12000.00, 'selesai', '2025-11-20 12:11:45', NULL, 'PROSES'),
(12, 2, 11, 2, 12000.00, 'proses', '2025-11-20 12:12:01', NULL, 'PROSES'),
(13, 4, 13, 3, 30000.00, 'proses', '2025-11-21 12:30:35', NULL, 'PROSES');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','kasir','pegawai') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$T37JcUoEKodZPcteIrJ8XuyRRRAQBCisB0GJsaCVjc6jiq3G7ilie', 'admin', '2025-10-22 17:42:16'),
(2, 'pegawai', '$2y$10$E9qZoot5TWIbzjvzkLcwZOx6eR/rAnG7DD0r2U7Wc6aLpIkgOdLXm', 'pegawai', '2025-10-22 17:42:38'),
(3, 'kasir', '$2y$10$gjcy37AmyBHRUktWP4gBS.wBtqjUZWcbFUUwsHymNDVxkGZ49pxRq', 'kasir', '2025-10-22 17:44:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jenis_kendaraan`
--
ALTER TABLE `jenis_kendaraan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laporan`
--
ALTER TABLE `laporan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_transaksi` (`id_transaksi`);

--
-- Indexes for table `layanan`
--
ALTER TABLE `layanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_jenis_kendaraan` (`id_jenis_kendaraan`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_pelanggan` (`id_pelanggan`),
  ADD KEY `id_pegawai` (`id_pegawai`),
  ADD KEY `id_layanan` (`id_layanan`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jenis_kendaraan`
--
ALTER TABLE `jenis_kendaraan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `laporan`
--
ALTER TABLE `laporan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `layanan`
--
ALTER TABLE `layanan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `laporan`
--
ALTER TABLE `laporan`
  ADD CONSTRAINT `laporan_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id`);

--
-- Constraints for table `layanan`
--
ALTER TABLE `layanan`
  ADD CONSTRAINT `layanan_ibfk_1` FOREIGN KEY (`id_jenis_kendaraan`) REFERENCES `jenis_kendaraan` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
