-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2025 at 10:57 AM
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
-- Database: `reservasi_rs`
--

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `id` int(11) NOT NULL,
  `nama_dokter` varchar(100) NOT NULL,
  `spesialis` varchar(100) NOT NULL,
  `poli_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`id`, `nama_dokter`, `spesialis`, `poli_id`) VALUES
(2, 'dr. Saptino Miro, Sp.PD KGEH-FINASIM', 'Penyakit Dalam', 11),
(3, 'dr. Benni Raymond, Sp.BP-RE', 'Bedah Plastik', 8),
(4, 'dr. Dedi Sutia, Sp. N(K), FINA', 'Neurologi Intervensi', 14),
(5, 'dr. Taufik Hidayat, Sp.KK', 'Kulit dan Kelamin', 8),
(6, 'dr. Jefri Henky, Sp.BS, M.Kes', 'Bedah Syaraf', 4),
(7, 'dr. Ardefienti, Sp.S, M.Biomed', 'Syaraf', 12),
(8, ' dr. Muhammad John Abrahim, Sp.Kj', 'Jiwa', 14),
(9, 'dr. Yose Wizano, Sp. An. KAKV', 'Anestesi', 13),
(10, ' dr. Yusri Dianne Jurnalis, Sp.A(K)', 'Anak', 3),
(11, ' dr. Rizka Rosalinda, Sp. PD', ' Penyakit Dalam', 11),
(12, 'Dr. dr. Hj. Hendriati, Sp.M (K)', 'Mata', 9),
(13, 'dr. Yenny Raflis, Sp.KK', 'Kulit dan Kelamin', 8),
(14, 'dr. Tati Khairina, Sp.S, M.Biomed', 'Syaraf', 12);

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_dokter`
--

CREATE TABLE `jadwal_dokter` (
  `id` int(11) NOT NULL,
  `dokter_id` int(11) NOT NULL,
  `hari` varchar(20) NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jadwal_dokter`
--

INSERT INTO `jadwal_dokter` (`id`, `dokter_id`, `hari`, `jam_mulai`, `jam_selesai`) VALUES
(2, 8, 'Rabu', '08:00:00', '12:00:00'),
(3, 10, 'Senin', '14:00:00', '17:00:00'),
(4, 14, 'Selasa', '12:30:00', '16:00:00'),
(5, 8, 'Kamis', '10:00:00', '15:00:00'),
(6, 11, 'Jumat', '13:00:00', '17:00:00'),
(7, 7, 'Senin', '09:00:00', '15:00:00'),
(8, 3, 'Selasa', '14:00:00', '17:30:00'),
(9, 4, 'Kamis', '08:00:00', '12:00:00'),
(10, 12, 'Senin', '13:30:00', '17:30:00'),
(11, 14, 'Kamis', '08:00:00', '14:00:00'),
(12, 5, 'Jumat', '08:00:00', '11:30:00');

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `umur` int(11) NOT NULL,
  `jk` enum('L','P') NOT NULL,
  `alamat` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`id`, `nama`, `umur`, `jk`, `alamat`) VALUES
(2, 'Arkan', 19, '', 'Padnga'),
(3, 'Auva', 21, '', 'Padang');

-- --------------------------------------------------------

--
-- Table structure for table `poli`
--

CREATE TABLE `poli` (
  `id` int(11) NOT NULL,
  `nama_poli` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `poli`
--

INSERT INTO `poli` (`id`, `nama_poli`) VALUES
(3, 'Poliklinik Anak'),
(4, 'Poliklinik Bedah'),
(5, 'Poliklinik Gigi'),
(6, 'Poliklinik Jantung'),
(7, 'Poliklinik Kebidanan & Kandungan'),
(8, 'Poliklinik Kulit & Kelamin'),
(9, 'Poliklinik Mata'),
(10, 'Poliklinik Paru'),
(11, 'Poliklinik Penyakit Dalam'),
(12, 'Poliklinik Syaraf'),
(13, 'Poliklinik THT'),
(14, 'Poliklinik Umum');

-- --------------------------------------------------------

--
-- Table structure for table `reservasi`
--

CREATE TABLE `reservasi` (
  `id` int(11) NOT NULL,
  `pasien_id` int(11) NOT NULL,
  `jadwal_id` int(11) NOT NULL,
  `keluhan` text NOT NULL,
  `tanggal_reservasi` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservasi`
--

INSERT INTO `reservasi` (`id`, `pasien_id`, `jadwal_id`, `keluhan`, `tanggal_reservasi`) VALUES
(1, 3, 5, 'sakit kepala', '2025-11-30'),
(2, 3, 8, 'Kulit gatal', '2025-11-01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `level` enum('admin','user') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `level`) VALUES
(1, 'admin', 'admin', 'admin'),
(2, 'Arkan', '123', 'user'),
(3, 'Auva', '123', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_dokter_poli` (`poli_id`);

--
-- Indexes for table `jadwal_dokter`
--
ALTER TABLE `jadwal_dokter`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_jadwal_dokter` (`dokter_id`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `poli`
--
ALTER TABLE `poli`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reservasi`
--
ALTER TABLE `reservasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_reservasi_pasien` (`pasien_id`),
  ADD KEY `fk_reservasi_jadwal` (`jadwal_id`);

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
-- AUTO_INCREMENT for table `dokter`
--
ALTER TABLE `dokter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `jadwal_dokter`
--
ALTER TABLE `jadwal_dokter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `poli`
--
ALTER TABLE `poli`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `reservasi`
--
ALTER TABLE `reservasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dokter`
--
ALTER TABLE `dokter`
  ADD CONSTRAINT `fk_dokter_poli` FOREIGN KEY (`poli_id`) REFERENCES `poli` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jadwal_dokter`
--
ALTER TABLE `jadwal_dokter`
  ADD CONSTRAINT `fk_jadwal_dokter` FOREIGN KEY (`dokter_id`) REFERENCES `dokter` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pasien`
--
ALTER TABLE `pasien`
  ADD CONSTRAINT `fk_pasien_user` FOREIGN KEY (`id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reservasi`
--
ALTER TABLE `reservasi`
  ADD CONSTRAINT `fk_reservasi_jadwal` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal_dokter` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reservasi_pasien` FOREIGN KEY (`pasien_id`) REFERENCES `pasien` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
