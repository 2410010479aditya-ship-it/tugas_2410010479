-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2026 at 12:57 AM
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
-- Database: `aplikasi_real_count`
--

-- --------------------------------------------------------

--
-- Table structure for table `kabupaten`
--

CREATE TABLE `kabupaten` (
  `kabupaten_id` int(11) NOT NULL,
  `nama_kabupaten` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kabupaten`
--

INSERT INTO `kabupaten` (`kabupaten_id`, `nama_kabupaten`) VALUES
(1, 'Kabupaten Banjar'),
(2, 'Kabupaten Barito Kuala'),
(3, 'Kabupaten Tanah Laut'),
(4, 'Kabupaten Tapin'),
(5, 'Kabupaten Hulu Sungai Selatan');

-- --------------------------------------------------------

--
-- Table structure for table `kecamatan`
--

CREATE TABLE `kecamatan` (
  `kecamatan_id` int(11) NOT NULL,
  `kabupaten_id` int(11) DEFAULT NULL,
  `nama_kecamatan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kecamatan`
--

INSERT INTO `kecamatan` (`kecamatan_id`, `kabupaten_id`, `nama_kecamatan`) VALUES
(1, 1, 'Martapura'),
(2, 1, 'Gambut'),
(3, 2, 'Alalak'),
(4, 3, 'Pelaihari'),
(5, 4, 'Rantau');

-- --------------------------------------------------------

--
-- Table structure for table `kelurahan`
--

CREATE TABLE `kelurahan` (
  `kelurahan_id` int(11) NOT NULL,
  `kecamatan_id` int(11) DEFAULT NULL,
  `nama_kelurahan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelurahan`
--

INSERT INTO `kelurahan` (`kelurahan_id`, `kecamatan_id`, `nama_kelurahan`) VALUES
(1, 1, 'Sungai Paring'),
(2, 1, 'Sekumpul'),
(3, 2, 'Gambut Barat'),
(4, 3, 'Handil Bakti'),
(5, 4, 'Angsau');

-- --------------------------------------------------------

--
-- Table structure for table `level_operator`
--

CREATE TABLE `level_operator` (
  `level_id` int(11) NOT NULL,
  `nama_level` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `level_operator`
--

INSERT INTO `level_operator` (`level_id`, `nama_level`) VALUES
(1, 'Admin Pusat'),
(2, 'Operator Kabupaten'),
(3, 'Operator Kecamatan'),
(4, 'Petugas TPS'),
(5, 'Verifier');

-- --------------------------------------------------------

--
-- Table structure for table `petugas_kpu`
--

CREATE TABLE `petugas_kpu` (
  `petugas_id` int(11) NOT NULL,
  `level_id` int(11) DEFAULT NULL,
  `tps_id` int(11) DEFAULT NULL,
  `id_kecamatan` int(11) DEFAULT NULL,
  `nama` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `petugas_kpu`
--

INSERT INTO `petugas_kpu` (`petugas_id`, `level_id`, `tps_id`, `id_kecamatan`, `nama`) VALUES
(1, 4, 1, 1, 'Ahmad Fauzi'),
(2, 4, 2, 1, 'Siti Rahmah'),
(3, 4, 3, 2, 'Budi Santoso'),
(4, 3, 4, 3, 'Nadia Putri'),
(5, 4, 5, 4, 'Rizky Pratama');

-- --------------------------------------------------------

--
-- Table structure for table `pilihan`
--

CREATE TABLE `pilihan` (
  `pilihan_id` varchar(20) NOT NULL,
  `no_urut` varchar(11) NOT NULL,
  `nama_pilihan` varchar(255) NOT NULL,
  `jumlah_suara` varchar(11) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pilihan`
--

INSERT INTO `pilihan` (`pilihan_id`, `no_urut`, `nama_pilihan`, `jumlah_suara`) VALUES
('1', '1', 'Paslon Nomor 1', '329'),
('10', '10', 'paslon nomor 10', '3290'),
('11', '11', 'aditya', '11'),
('12', '12', 'salma', '12'),
('2', '2', 'Paslon Nomor 2', '381'),
('20', '20', 'aku', '20'),
('3', '3', 'Paslon Nomor 3', '418'),
('30', '30', 'anjay', '30'),
('4', '4', 'Paslon Nomor 4', '449'),
('5', '5', 'Paslon Nomor 5', '490'),
('6', '6', 'Paslon Nomor 6 (Revisi)', '550'),
('99', '99', 'aufa', '99'),
('P06', '6', 'Paslon Nomor 6 (Revisi)', '550');

-- --------------------------------------------------------

--
-- Table structure for table `suara`
--

CREATE TABLE `suara` (
  `id_suara` int(11) NOT NULL,
  `waktu` datetime NOT NULL,
  `pilihan_id` varchar(20) DEFAULT NULL,
  `petugas_id` int(11) DEFAULT NULL,
  `jumlah_suara` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suara`
--

INSERT INTO `suara` (`id_suara`, `waktu`, `pilihan_id`, `petugas_id`, `jumlah_suara`) VALUES
(1, '2026-11-28 08:11:21', '1', 1, 59),
(2, '2026-11-28 08:00:21', '2', 2, 84),
(3, '2026-11-28 07:50:21', '3', 3, 160),
(4, '2026-11-28 08:12:21', '4', 4, 142),
(5, '2026-11-28 07:37:21', '5', 5, 178);

-- --------------------------------------------------------

--
-- Table structure for table `tps`
--

CREATE TABLE `tps` (
  `tps_id` int(11) NOT NULL,
  `kelurahan_id` int(11) DEFAULT NULL,
  `tps_desc` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tps`
--

INSERT INTO `tps` (`tps_id`, `kelurahan_id`, `tps_desc`) VALUES
(1, 1, 'TPS 01 Sungai Paring'),
(2, 2, 'TPS 02 Sekumpul'),
(3, 3, 'TPS 03 Gambut Barat'),
(4, 4, 'TPS 04 Handil Bakti'),
(5, 5, 'TPS 05 Angsau');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `kabupaten`
--
ALTER TABLE `kabupaten`
  ADD PRIMARY KEY (`kabupaten_id`);

--
-- Indexes for table `kecamatan`
--
ALTER TABLE `kecamatan`
  ADD PRIMARY KEY (`kecamatan_id`),
  ADD KEY `kabupaten_id` (`kabupaten_id`);

--
-- Indexes for table `kelurahan`
--
ALTER TABLE `kelurahan`
  ADD PRIMARY KEY (`kelurahan_id`),
  ADD KEY `kecamatan_id` (`kecamatan_id`);

--
-- Indexes for table `level_operator`
--
ALTER TABLE `level_operator`
  ADD PRIMARY KEY (`level_id`);

--
-- Indexes for table `petugas_kpu`
--
ALTER TABLE `petugas_kpu`
  ADD PRIMARY KEY (`petugas_id`),
  ADD KEY `level_id` (`level_id`),
  ADD KEY `tps_id` (`tps_id`),
  ADD KEY `id_kecamatan` (`id_kecamatan`);

--
-- Indexes for table `pilihan`
--
ALTER TABLE `pilihan`
  ADD PRIMARY KEY (`pilihan_id`);

--
-- Indexes for table `suara`
--
ALTER TABLE `suara`
  ADD PRIMARY KEY (`id_suara`),
  ADD KEY `petugas_id` (`petugas_id`),
  ADD KEY `suara_ibfk_1` (`pilihan_id`);

--
-- Indexes for table `tps`
--
ALTER TABLE `tps`
  ADD PRIMARY KEY (`tps_id`),
  ADD KEY `kelurahan_id` (`kelurahan_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `suara`
--
ALTER TABLE `suara`
  MODIFY `id_suara` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `kecamatan`
--
ALTER TABLE `kecamatan`
  ADD CONSTRAINT `kecamatan_ibfk_1` FOREIGN KEY (`kabupaten_id`) REFERENCES `kabupaten` (`kabupaten_id`) ON DELETE CASCADE;

--
-- Constraints for table `kelurahan`
--
ALTER TABLE `kelurahan`
  ADD CONSTRAINT `kelurahan_ibfk_1` FOREIGN KEY (`kecamatan_id`) REFERENCES `kecamatan` (`kecamatan_id`) ON DELETE CASCADE;

--
-- Constraints for table `petugas_kpu`
--
ALTER TABLE `petugas_kpu`
  ADD CONSTRAINT `petugas_kpu_ibfk_1` FOREIGN KEY (`level_id`) REFERENCES `level_operator` (`level_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `petugas_kpu_ibfk_2` FOREIGN KEY (`tps_id`) REFERENCES `tps` (`tps_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `petugas_kpu_ibfk_3` FOREIGN KEY (`id_kecamatan`) REFERENCES `kecamatan` (`kecamatan_id`) ON DELETE SET NULL;

--
-- Constraints for table `suara`
--
ALTER TABLE `suara`
  ADD CONSTRAINT `suara_ibfk_1` FOREIGN KEY (`pilihan_id`) REFERENCES `pilihan` (`pilihan_id`),
  ADD CONSTRAINT `suara_ibfk_2` FOREIGN KEY (`petugas_id`) REFERENCES `petugas_kpu` (`petugas_id`) ON DELETE CASCADE;

--
-- Constraints for table `tps`
--
ALTER TABLE `tps`
  ADD CONSTRAINT `tps_ibfk_1` FOREIGN KEY (`kelurahan_id`) REFERENCES `kelurahan` (`kelurahan_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
