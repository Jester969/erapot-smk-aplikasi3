-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 28 Jan 2026 pada 08.24
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_erapot_smk`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_siswa`
--

CREATE TABLE `tbl_siswa` (
  `id` int(11) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `satuan_pendidikan` varchar(100) DEFAULT NULL,
  `bidang_keahlian` varchar(100) DEFAULT NULL,
  `program_keahlian` varchar(100) DEFAULT NULL,
  `kompetensi_keahlian` varchar(100) DEFAULT NULL,
  `nss` varchar(50) DEFAULT NULL,
  `alamat_sekolah` text DEFAULT NULL,
  `pos` varchar(10) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `npsn` varchar(50) DEFAULT NULL,
  `kecamatan` varchar(50) DEFAULT NULL,
  `kabupaten` varchar(50) DEFAULT NULL,
  `provinsi` varchar(50) DEFAULT NULL,
  `nomor_induk` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_siswa`
--

INSERT INTO `tbl_siswa` (`id`, `nama_lengkap`, `password`, `satuan_pendidikan`, `bidang_keahlian`, `program_keahlian`, `kompetensi_keahlian`, `nss`, `alamat_sekolah`, `pos`, `email`, `npsn`, `kecamatan`, `kabupaten`, `provinsi`, `nomor_induk`) VALUES
(1, 'DELLA NOOR SAFITRI APRILIANI', '12345', 'SMK Negeri 1 Kertak Hanyar', 'Teknologi dan Rekayasa', 'Teknik Informatika', 'Teknik Komputer dan Jaringan', '150321001', 'Jl.A.Yani Km.10 Tatah Amuntai', '70654', 'smknegeri1kertakhanyar@yahoo.co.id', '69755989', 'Kertak Hanyar', 'Banjar', 'Kalimantan Selatan', '13-0096');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tbl_siswa`
--
ALTER TABLE `tbl_siswa`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tbl_siswa`
--
ALTER TABLE `tbl_siswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
