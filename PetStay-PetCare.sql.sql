-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Des 2026 pada 16.38
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `petcare_db`
--
CREATE DATABASE IF NOT EXISTS `petcare_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `petcare_db`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `hewan`
--

CREATE TABLE `hewan` (
  `id` int(11) NOT NULL,
  `pemilik_id` int(11) NOT NULL,
  `nama_hewan` varchar(100) NOT NULL,
  `jenis_hewan` varchar(50) NOT NULL,
  `ras` varchar(80) DEFAULT '-',
  `jenis_kelamin` enum('Jantan','Betina') NOT NULL,
  `umur_bulan` int(11) NOT NULL DEFAULT 0,
  `berat_kg` decimal(5,2) NOT NULL DEFAULT 0.00,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `hewan`
--

INSERT INTO `hewan` (`id`, `pemilik_id`, `nama_hewan`, `jenis_hewan`, `ras`, `jenis_kelamin`, `umur_bulan`, `berat_kg`, `foto`, `created_at`) VALUES
(1, 1, 'Mochi', 'Kucing', 'Scottish Fold', 'Betina', 14, 4.20, NULL, '2026-12-01 17:14:17'),
(2, 1, 'Bruno', 'Anjing', 'Golden Retriever', 'Jantan', 24, 28.50, NULL, '2026-12-01 17:14:17'),
(3, 2, 'Snowy', 'Kelinci', 'Holland Lop', 'Betina', 10, 1.85, NULL, '2026-12-01 17:14:17'),
(4, 3, 'Kiko', 'Kucing', 'Domestik', 'Jantan', 8, 3.60, NULL, '2026-12-01 17:14:17'),
(5, 3, 'gema', 'anjing', 'golden', 'Jantan', 6, 3.52, 'pet_1796145610_d71a65be.jpeg', '2026-12-01 17:20:10');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pemilik`
--

CREATE TABLE `pemilik` (
  `id` int(11) NOT NULL,
  `nama_pemilik` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `no_telepon` varchar(25) NOT NULL,
  `alamat` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pemilik`
--

INSERT INTO `pemilik` (`id`, `nama_pemilik`, `email`, `no_telepon`, `alamat`, `created_at`) VALUES
(1, 'Raka Pratama', 'raka@petcare.test', '081234567890', 'Jl. Melati No. 12, Jakarta Selatan', '2026-12-01 17:14:17'),
(2, 'Nadia Kusuma', 'nadia@petcare.test', '082198765432', 'Jl. Anggrek Raya No. 45, Bandung', '2026-12-01 17:14:17'),
(3, 'Dimas Saputra', 'dimas@petcare.test', '085611223344', 'Jl. Kenanga No. 8, Tangerang', '2026-12-01 17:14:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `riwayat_kesehatan`
--

CREATE TABLE `riwayat_kesehatan` (
  `id` int(11) NOT NULL,
  `hewan_id` int(11) NOT NULL,
  `tanggal_periksa` date NOT NULL,
  `keluhan` text NOT NULL,
  `diagnosis` text NOT NULL,
  `tindakan` text NOT NULL,
  `dokter_hewan` varchar(100) NOT NULL,
  `biaya` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status_kesehatan` enum('Sehat','Dalam Perawatan','Vaksinasi','Sembuh') NOT NULL DEFAULT 'Sehat',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `riwayat_kesehatan`
--

INSERT INTO `riwayat_kesehatan` (`id`, `hewan_id`, `tanggal_periksa`, `keluhan`, `diagnosis`, `tindakan`, `dokter_hewan`, `biaya`, `status_kesehatan`, `created_at`) VALUES
(1, 1, '2026-01-15', 'Vaksinasi tahunan rutin', 'Kondisi fisik prima', 'Pemberian vaksin F4 + obat cacing', 'drh. Anisa Putri', 350000.00, 'Vaksinasi', '2026-12-01 17:14:17'),
(2, 2, '2026-02-04', 'Gatal pada telinga kanan', 'Otitis eksterna ringan', 'Pembersihan telinga & tetes antibiotik', 'drh. Budi Santoso', 275000.00, 'Sembuh', '2026-12-01 17:14:17'),
(3, 3, '2026-02-18', 'Nafsu makan menurun 2 hari', 'Gangguan pencernaan ringan', 'Pemberian probiotik & vitamin B kompleks', 'drh. Anisa Putri', 180000.00, 'Dalam Perawatan', '2026-12-01 17:14:17'),
(4, 4, '2026-03-01', 'Check-up pasca steril', 'Luka operasi kering dan baik', 'Lepas jahitan & salep antiseptik', 'drh. Budi Santoso', 150000.00, 'Sehat', '2026-12-01 17:14:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `role` enum('admin','owner') NOT NULL DEFAULT 'owner',
  `pemilik_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `role`, `pemilik_id`, `created_at`) VALUES
(1, 'Admin Klinik PetCare', 'admin@petcare.test', 'admin', NULL, '2026-12-01 17:14:17'),
(2, 'Raka Pratama', 'raka@petcare.test', 'owner', 1, '2026-12-01 17:14:17'),
(3, 'Nadia Kusuma', 'nadia@petcare.test', 'owner', 2, '2026-12-01 17:14:17'),
(4, 'Dimas Saputra', 'dimas@petcare.test', 'owner', 3, '2026-12-01 17:14:17');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `hewan`
--
ALTER TABLE `hewan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_hewan_pemilik` (`pemilik_id`);

--
-- Indeks untuk tabel `pemilik`
--
ALTER TABLE `pemilik`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `riwayat_kesehatan`
--
ALTER TABLE `riwayat_kesehatan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_riwayat_hewan` (`hewan_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_pemilik` (`pemilik_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `hewan`
--
ALTER TABLE `hewan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `pemilik`
--
ALTER TABLE `pemilik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `riwayat_kesehatan`
--
ALTER TABLE `riwayat_kesehatan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `hewan`
--
ALTER TABLE `hewan`
  ADD CONSTRAINT `fk_hewan_pemilik` FOREIGN KEY (`pemilik_id`) REFERENCES `pemilik` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `riwayat_kesehatan`
--
ALTER TABLE `riwayat_kesehatan`
  ADD CONSTRAINT `fk_riwayat_hewan` FOREIGN KEY (`hewan_id`) REFERENCES `hewan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_pemilik` FOREIGN KEY (`pemilik_id`) REFERENCES `pemilik` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
--
-- Database: `petstay_db`
--
CREATE DATABASE IF NOT EXISTS `petstay_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `petstay_db`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `booking`
--

CREATE TABLE `booking` (
  `id` int(11) NOT NULL,
  `kode_booking` varchar(30) NOT NULL,
  `pemilik_id` int(11) NOT NULL,
  `hewan_id` int(11) NOT NULL,
  `kamar_id` int(11) NOT NULL,
  `tgl_checkin` date NOT NULL,
  `tgl_checkout` date NOT NULL,
  `durasi_malam` int(11) NOT NULL,
  `estimasi_biaya` decimal(12,2) NOT NULL,
  `status` enum('Pending','Confirmed','Checked-in','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
  `catatan_booking` text DEFAULT NULL,
  `waktu_checkin_aktual` datetime DEFAULT NULL,
  `waktu_checkout_aktual` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `booking`
--

INSERT INTO `booking` (`id`, `kode_booking`, `pemilik_id`, `hewan_id`, `kamar_id`, `tgl_checkin`, `tgl_checkout`, `durasi_malam`, `estimasi_biaya`, `status`, `catatan_booking`, `waktu_checkin_aktual`, `waktu_checkout_aktual`, `created_at`) VALUES
(1, 'PST-202612-001', 1, 1, 2, '2026-11-25', '2026-11-28', 3, 600000.00, 'Completed', 'Titip saat dinas luar kota ke Bandung.', '2026-11-25 09:30:00', '2026-11-28 16:00:00', '2026-12-02 07:50:17'),
(2, 'PST-202612-002', 2, 3, 4, '2026-12-01', '2026-12-05', 4, 1400000.00, 'Checked-in', 'Membawa selimut kesayangan Bruno dari rumah.', '2026-12-01 10:15:00', NULL, '2026-12-02 07:50:17'),
(3, 'PST-202612-003', 1, 2, 3, '2026-12-06', '2026-12-09', 3, 450000.00, 'Confirmed', 'Mohon dipastikan pakan bebas ayam.', NULL, NULL, '2026-12-02 07:50:17'),
(4, 'PST-202612-004', 2, 4, 1, '2026-12-10', '2026-12-13', 3, 360000.00, 'Pending', 'Booking liburan akhir pekan.', NULL, NULL, '2026-12-02 07:50:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `hewan`
--

CREATE TABLE `hewan` (
  `id` int(11) NOT NULL,
  `pemilik_id` int(11) NOT NULL,
  `nama_hewan` varchar(100) NOT NULL,
  `jenis` enum('Kucing','Anjing') NOT NULL,
  `ras` varchar(100) NOT NULL,
  `umur` varchar(50) NOT NULL,
  `berat_kg` decimal(5,2) NOT NULL DEFAULT 0.00,
  `status_vaksin` enum('Lengkap','Belum Lengkap') NOT NULL DEFAULT 'Lengkap',
  `catatan_khusus` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `hewan`
--

INSERT INTO `hewan` (`id`, `pemilik_id`, `nama_hewan`, `jenis`, `ras`, `umur`, `berat_kg`, `status_vaksin`, `catatan_khusus`, `foto`, `created_at`) VALUES
(1, 1, 'Mochi', 'Kucing', 'British Shorthair', '2 Tahun', 4.60, 'Lengkap', 'Makan dry food Royal Canin 2x sehari, suka main laser.', NULL, '2026-12-02 07:50:17'),
(2, 1, 'Boba', 'Anjing', 'Pomeranian', '1.5 Tahun', 3.80, 'Lengkap', 'Alergi ayam, wajib pakan salmon. Jalan pagi 15 menit.', NULL, '2026-12-02 07:50:17'),
(3, 2, 'Bruno', 'Anjing', 'Golden Retriever', '3 Tahun', 28.50, 'Lengkap', 'Sangat ramah, butuh area bermain luas dan air minum rutin.', NULL, '2026-12-02 07:50:17'),
(4, 2, 'Luna', 'Kucing', 'Scottish Fold', '1 Tahun', 3.90, 'Lengkap', 'Agak pemalu di hari pertama, butuh litter box tertutup.', NULL, '2026-12-02 07:50:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kamar`
--

CREATE TABLE `kamar` (
  `id` int(11) NOT NULL,
  `kode_kamar` varchar(20) NOT NULL,
  `nama_kamar` varchar(100) NOT NULL,
  `tipe_kamar` enum('Standard','Deluxe','VIP Suite') NOT NULL DEFAULT 'Standard',
  `khusus_jenis` enum('Kucing','Anjing','Semua') NOT NULL DEFAULT 'Semua',
  `harga_per_malam` decimal(12,2) NOT NULL,
  `fasilitas` text NOT NULL,
  `status_kamar` enum('Tersedia','Maintenance') NOT NULL DEFAULT 'Tersedia',
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kamar`
--

INSERT INTO `kamar` (`id`, `kode_kamar`, `nama_kamar`, `tipe_kamar`, `khusus_jenis`, `harga_per_malam`, `fasilitas`, `status_kamar`, `foto`, `created_at`) VALUES
(1, 'CAT-STD-01', 'Cozy Cat Cabin 01', 'Standard', 'Kucing', 120000.00, 'Kandang 2 tingkat, Litter box, Makan 2x, Air mineral, Ventilasi AC', 'Tersedia', NULL, '2026-12-02 07:50:17'),
(2, 'CAT-DLX-02', 'Purrfect Deluxe Suite 02', 'Deluxe', 'Kucing', 200000.00, 'Kamar kaca privat, Scratching post, CCTV 24 jam, Makan 3x, Grooming ringan', 'Tersedia', NULL, '2026-12-02 07:50:17'),
(3, 'DOG-STD-01', 'Comfy Pup Kennel 01', 'Standard', 'Anjing', 150000.00, 'Kandang luas indoor AC, Jalan pagi & sore, Makan 2x, Air bersih', 'Tersedia', NULL, '2026-12-02 07:50:17'),
(4, 'DOG-VIP-01', 'Royal Woof VIP Villa 01', 'VIP Suite', 'Anjing', 350000.00, 'Kamar privat luas, Kasur ortopedi, CCTV live owner, Playtime privat, Laporan foto harian', 'Tersedia', NULL, '2026-12-02 07:50:17'),
(5, 'PET-VIP-02', 'Harmony Penthouse 02', 'VIP Suite', 'Semua', 320000.00, 'Kamar kedap suara, AC inverter, CCTV 24 jam, Aromaterapi pet-safe, Laporan video harian', 'Tersedia', NULL, '2026-12-02 07:50:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pemilik`
--

CREATE TABLE `pemilik` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `nama_pemilik` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `no_hp` varchar(25) NOT NULL,
  `alamat` text NOT NULL,
  `kontak_darurat` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pemilik`
--

INSERT INTO `pemilik` (`id`, `user_id`, `nama_pemilik`, `email`, `no_hp`, `alamat`, `kontak_darurat`, `created_at`) VALUES
(1, 2, 'Nadia Kusuma', 'nadia@petstay.local', '0812-3456-7890', 'Jl. Melati Indah No. 14, BSD City, Tangerang', 'Budi Kusuma (0812-9988-7766)', '2026-12-02 07:50:17'),
(2, 3, 'Raka Pratama', 'raka@petstay.local', '0857-1122-3344', 'Jl. Boulevard Alam Sutera Blok C2, Tangerang', 'Sinta (0857-5566-7788)', '2026-12-02 07:50:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `riwayat_penitipan`
--

CREATE TABLE `riwayat_penitipan` (
  `id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `hewan_id` int(11) NOT NULL,
  `kamar_id` int(11) NOT NULL,
  `tgl_checkin_aktual` datetime NOT NULL,
  `tgl_checkout_aktual` datetime DEFAULT NULL,
  `kondisi_masuk` varchar(255) NOT NULL DEFAULT 'Sehat & Aktif',
  `kondisi_keluar` varchar(255) DEFAULT NULL,
  `catatan_perawatan` text DEFAULT NULL,
  `total_biaya_akhir` decimal(12,2) NOT NULL,
  `petugas_pencatat` varchar(100) NOT NULL DEFAULT 'Admin PetStay',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `riwayat_penitipan`
--

INSERT INTO `riwayat_penitipan` (`id`, `booking_id`, `hewan_id`, `kamar_id`, `tgl_checkin_aktual`, `tgl_checkout_aktual`, `kondisi_masuk`, `kondisi_keluar`, `catatan_perawatan`, `total_biaya_akhir`, `petugas_pencatat`, `created_at`) VALUES
(1, 1, 1, 2, '2026-11-25 09:30:00', '2026-11-28 16:00:00', 'Sehat, nafsu makan baik, bulu bersih', 'Sehat, aktif, berat badan stabil', 'Mochi beradaptasi cepat di Purrfect Deluxe Suite 02. Makan habis rutin pagi dan malam.', 600000.00, 'Admin Operasional PetStay', '2026-12-02 07:50:17'),
(2, 2, 3, 4, '2026-12-01 10:15:00', NULL, 'Sehat, energik, sudah vaksin lengkap', NULL, 'Bruno sedang menginap di Royal Woof VIP Villa 01. Sudah jalan pagi dan bermain di taman.', 1400000.00, 'Admin Operasional PetStay', '2026-12-02 07:50:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `role` enum('admin','owner') NOT NULL DEFAULT 'owner',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `role`, `created_at`) VALUES
(1, 'Admin Operasional PetStay', 'admin@petstay.local', 'admin', '2026-12-02 07:50:17'),
(2, 'Nadia Kusuma', 'nadia@petstay.local', 'owner', '2026-12-02 07:50:17'),
(3, 'Raka Pratama', 'raka@petstay.local', 'owner', '2026-12-02 07:50:17');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_booking` (`kode_booking`),
  ADD KEY `fk_booking_pemilik` (`pemilik_id`),
  ADD KEY `fk_booking_hewan` (`hewan_id`),
  ADD KEY `fk_booking_kamar` (`kamar_id`);

--
-- Indeks untuk tabel `hewan`
--
ALTER TABLE `hewan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_hewan_pemilik` (`pemilik_id`);

--
-- Indeks untuk tabel `kamar`
--
ALTER TABLE `kamar`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_kamar` (`kode_kamar`);

--
-- Indeks untuk tabel `pemilik`
--
ALTER TABLE `pemilik`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_pemilik_user` (`user_id`);

--
-- Indeks untuk tabel `riwayat_penitipan`
--
ALTER TABLE `riwayat_penitipan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_riwayat_booking` (`booking_id`),
  ADD KEY `fk_riwayat_hewan` (`hewan_id`),
  ADD KEY `fk_riwayat_kamar` (`kamar_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `booking`
--
ALTER TABLE `booking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `hewan`
--
ALTER TABLE `hewan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `kamar`
--
ALTER TABLE `kamar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `pemilik`
--
ALTER TABLE `pemilik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `riwayat_penitipan`
--
ALTER TABLE `riwayat_penitipan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `fk_booking_hewan` FOREIGN KEY (`hewan_id`) REFERENCES `hewan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_booking_kamar` FOREIGN KEY (`kamar_id`) REFERENCES `kamar` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_booking_pemilik` FOREIGN KEY (`pemilik_id`) REFERENCES `pemilik` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `hewan`
--
ALTER TABLE `hewan`
  ADD CONSTRAINT `fk_hewan_pemilik` FOREIGN KEY (`pemilik_id`) REFERENCES `pemilik` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pemilik`
--
ALTER TABLE `pemilik`
  ADD CONSTRAINT `fk_pemilik_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `riwayat_penitipan`
--
ALTER TABLE `riwayat_penitipan`
  ADD CONSTRAINT `fk_riwayat_booking` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_riwayat_hewan` FOREIGN KEY (`hewan_id`) REFERENCES `hewan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_riwayat_kamar` FOREIGN KEY (`kamar_id`) REFERENCES `kamar` (`id`) ON UPDATE CASCADE;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data untuk tabel `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"petcare_db\",\"table\":\"admin\"},{\"db\":\"petcare_db\",\"table\":\"pemilik\"},{\"db\":\"petcare_db\",\"table\":\"hewan\"}]');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data untuk tabel `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-12-06 15:37:05', '{\"Console\\/Mode\":\"collapse\",\"lang\":\"id\"}');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indeks untuk tabel `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indeks untuk tabel `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indeks untuk tabel `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indeks untuk tabel `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indeks untuk tabel `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indeks untuk tabel `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indeks untuk tabel `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indeks untuk tabel `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indeks untuk tabel `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indeks untuk tabel `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
