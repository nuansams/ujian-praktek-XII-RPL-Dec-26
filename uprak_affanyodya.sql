-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Waktu pembuatan: 02 Des 2026 pada 14.07
-- Versi server: 10.11.19-MariaDB-0+deb12u1
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `uprak_affanyodya`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `absensi`
--

CREATE TABLE `absensi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `waktu` time NOT NULL,
  `status` enum('hadir','sakit','izin','alpa') NOT NULL,
  `keterangan` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `absensi`
--

INSERT INTO `absensi` (`id`, `user_id`, `tanggal`, `waktu`, `status`, `keterangan`, `foto`, `created_at`, `updated_at`) VALUES
(2, 2, '2026-11-25', '21:10:36', 'hadir', NULL, 'absensi/nFMRe6aqAMdb8skC2Eoqxd7oF1wekGjEzD05D15L.jpg', '2026-11-25 07:10:36', '2026-11-25 07:10:36'),
(26, 5, '2026-11-27', '14:23:58', 'sakit', NULL, NULL, '2026-11-27 00:23:58', '2026-11-27 00:23:58'),
(27, 2, '2026-11-27', '14:28:20', 'hadir', NULL, 'absensi/jAxnKASl5vxc5TaZJHXs5YGekBrRaLLhOza6xWYT.jpg', '2026-11-27 00:28:20', '2026-11-27 00:28:20'),
(28, 8, '2026-11-27', '14:48:37', 'hadir', NULL, 'absensi/w62glZodren6kSZGMvZzSbI7I2TGfP74eehBoP0V.jpg', '2026-11-27 00:48:37', '2026-11-27 00:48:37'),
(31, 4, '2026-11-27', '10:46:02', 'izin', 'males', NULL, '2026-11-27 03:46:02', '2026-11-27 03:46:02'),
(32, 6, '2026-11-27', '08:00:00', 'alpa', 'Belum melakukan absensi sampai batas waktu.', NULL, '2026-11-27 04:49:24', '2026-11-27 04:49:24'),
(38, 6, '2026-11-28', '02:21:24', 'izin', 'males ah', NULL, '2026-11-27 19:21:24', '2026-11-27 19:21:24'),
(39, 2, '2026-11-30', '15:00:00', 'alpa', 'Belum melakukan absensi sampai batas waktu.', NULL, '2026-11-30 06:37:40', '2026-11-30 06:37:40'),
(40, 4, '2026-11-30', '15:00:00', 'alpa', 'Belum melakukan absensi sampai batas waktu.', NULL, '2026-11-30 06:37:40', '2026-11-30 06:37:40'),
(41, 5, '2026-11-30', '15:00:00', 'alpa', 'Belum melakukan absensi sampai batas waktu.', NULL, '2026-11-30 06:37:40', '2026-11-30 06:37:40'),
(42, 6, '2026-11-30', '15:00:00', 'alpa', 'Belum melakukan absensi sampai batas waktu.', NULL, '2026-11-30 06:37:40', '2026-11-30 06:37:40'),
(43, 8, '2026-11-30', '15:00:00', 'alpa', 'Belum melakukan absensi sampai batas waktu.', NULL, '2026-11-30 06:37:40', '2026-11-30 06:37:40'),
(55, 2, '2026-12-01', '22:23:23', 'hadir', NULL, 'absensi/GuTgyzJVLE44VfjMr1nRdRshnNmjkeSLwSCAzQuZ.jpg', '2026-12-01 08:23:23', '2026-12-01 08:23:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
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
-- Struktur dari tabel `hari_libur`
--

CREATE TABLE `hari_libur` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `nama` varchar(255) NOT NULL,
  `jenis` varchar(255) NOT NULL DEFAULT 'sekolah',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `hari_libur`
--

INSERT INTO `hari_libur` (`id`, `tanggal`, `nama`, `jenis`, `created_at`, `updated_at`) VALUES
(1, '2026-01-01', 'Tahun Baru 2026', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(2, '2026-01-16', 'Isra Mikraj Nabi Muhammad SAW', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(3, '2026-02-17', 'Tahun Baru Imlek', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(4, '2026-03-19', 'Hari Suci Nyepi', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(5, '2026-03-21', 'Idulfitri 1447 H', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(6, '2026-03-22', 'Idulfitri 1447 H', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(7, '2026-04-03', 'Wafat Yesus Kristus', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(8, '2026-04-05', 'Kebangkitan Yesus Kristus', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(9, '2026-05-01', 'Hari Buruh Internasional', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(10, '2026-05-14', 'Kenaikan Yesus Kristus', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(11, '2026-05-27', 'Iduladha 1447 H', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(12, '2026-05-31', 'Hari Raya Waisak', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(13, '2026-06-01', 'Hari Lahir Pancasila', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(14, '2026-06-16', 'Tahun Baru Islam 1448 H', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(15, '2026-08-17', 'Hari Kemerdekaan RI', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(16, '2026-08-25', 'Maulid Nabi Muhammad SAW', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(17, '2026-12-25', 'Hari Raya Natal', 'nasional', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(18, '2026-02-16', 'Cuti Bersama Tahun Baru Imlek', 'cuti_bersama', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(19, '2026-03-18', 'Cuti Bersama Nyepi', 'cuti_bersama', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(20, '2026-03-20', 'Cuti Bersama Idulfitri', 'cuti_bersama', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(21, '2026-03-23', 'Cuti Bersama Idulfitri', 'cuti_bersama', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(22, '2026-03-24', 'Cuti Bersama Idulfitri', 'cuti_bersama', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(23, '2026-05-15', 'Cuti Bersama Kenaikan Yesus Kristus', 'cuti_bersama', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(24, '2026-05-28', 'Cuti Bersama Iduladha', 'cuti_bersama', '2026-11-30 07:12:47', '2026-11-30 07:12:47'),
(25, '2026-12-24', 'Cuti Bersama Natal', 'cuti_bersama', '2026-11-30 07:12:47', '2026-11-30 07:12:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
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
-- Struktur dari tabel `job_batches`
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
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_27_031908_create_absensi_table', 1),
(5, '2026_11_27_065937_create_pengaturan_absensis_table', 2),
(6, '2026_11_27_095541_create_pengajuans_table', 3),
(7, '2026_11_27_102629_add_tanggal_to_pengajuans_table', 4),
(8, '2026_11_28_022451_add_kelas_to_user_table', 5),
(9, '2026_11_30_140234_create_hari_liburs_table', 6);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengajuans`
--

CREATE TABLE `pengajuans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `jenis` enum('izin','sakit') NOT NULL,
  `tanggal` date DEFAULT NULL,
  `alasan` text NOT NULL,
  `bukti` varchar(255) DEFAULT NULL,
  `status` enum('menunggu','disetujui','ditolak') NOT NULL DEFAULT 'menunggu',
  `catatan_admin` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pengajuans`
--

INSERT INTO `pengajuans` (`id`, `user_id`, `jenis`, `tanggal`, `alasan`, `bukti`, `status`, `catatan_admin`, `created_at`, `updated_at`) VALUES
(1, 2, 'izin', '2026-11-27', 'males sekolah', 'bukti-pengajuan/3A2I02BTB404H50R4ZhmltTcsXJH3cNNyz2TDgaO.jpg', 'ditolak', NULL, '2026-11-27 03:08:20', '2026-11-27 03:09:06'),
(2, 6, 'izin', '2026-11-27', 'mau rebahan di rumah', 'bukti-pengajuan/h2sUnWVsZyVGlyfUOPrgUTVbt108kcX3hPyNBILj.jpg', 'disetujui', NULL, '2026-11-27 03:17:11', '2026-11-27 03:17:44'),
(3, 4, 'izin', '2026-11-27', 'males', 'bukti-pengajuan/EuJ6sPMVlBHEwM1FRmSYnMxNtHRrK8sBxIBRfXYJ.jpg', 'disetujui', NULL, '2026-11-27 03:45:16', '2026-11-27 03:46:02'),
(4, 6, 'izin', '2026-11-28', 'males ah', 'bukti-pengajuan/lyGTk6w42aqvmJ10p09mSvkUSvNJSSMGcGj3BCeN.jpg', 'disetujui', NULL, '2026-11-27 19:20:37', '2026-11-27 19:21:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengaturan_absensi`
--

CREATE TABLE `pengaturan_absensi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batas_waktu` time NOT NULL DEFAULT '08:00:00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pengaturan_absensi`
--

INSERT INTO `pengaturan_absensi` (`id`, `batas_waktu`, `created_at`, `updated_at`) VALUES
(1, '23:00:00', '2026-11-27 00:13:44', '2026-12-01 08:11:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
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
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('81oR2ddzDCI4X0vPE1urY4hn8k5hFMJuTwqdqxqy', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVVWUXh2ZzVpNldUUDJDSkduamdzU3k1S0FmZGtBVklXNk1lVTdCZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796045222),
('j6iDTwskUE4eXIAaGvMfnBRQ2CPeHxC6qPrWGWld', 1, '127.0.0.1', 'Mozilla/5.0 (X11; CrOS x86_64 14541.0.0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaVR1UU1ySXJoazFuVW1zMFNrdjg2TU1vR0xZNkFkSW1ZcjVVY3ZNaSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9hYnNlbnNpLzU1L2ZvdG8iO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1796138619),
('jCAwFXiU7AqXt1kRDZC0RwIk39Xka0tHlr3byMrm', 1, '127.0.0.1', 'Mozilla/5.0 (X11; CrOS x86_64 14541.0.0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTGpRYkw2OXd3YVpNY2N5Nnc2NHNDWk1YdmJVbkR0V3QyRkZrRFAyZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9kYXRhLXNpc3dhIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1796052570);

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nis` varchar(20) DEFAULT NULL,
  `kelas` varchar(255) DEFAULT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('siswa','admin') NOT NULL DEFAULT 'siswa',
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id`, `nis`, `kelas`, `nama_lengkap`, `username`, `password`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, 'Administrator', 'admin001', '$2y$12$3OHEH5KbWgWnKEH62K8A1.UZokpHS1m9CftcGU7XLxrm8zEm9Wau2', 'admin', 'aktif', NULL, '2026-11-25 03:54:01'),
(2, '2026001', 'XII RPL', 'Affan Yodya', 'affan001', '$2y$12$fJFcmsyUdAVcAvism9HQTeLtqEkZlVXWlmUbLGedfWAqPddwkO8TO', 'siswa', 'aktif', NULL, '2026-11-25 03:51:19'),
(4, '2026002', 'XII RPL', 'Muhammad Ramdhani', 'ramdhani002', '$2y$12$O80d1MIPDTtxJ4LGVXZ99eW/lspJT8S4YAtqbAkFVuqKEHWwZapCu', 'siswa', 'aktif', NULL, '2026-11-25 03:51:19'),
(5, '2026003', 'XII RPL', 'Yodya Affan', 'yodya003', '$2y$12$A61kEWvgq/0E.FgVDP8zhuzfBo.msVgntzQ1vGkyytrrMUWlMwbjy', 'siswa', 'aktif', NULL, '2026-11-25 03:51:20'),
(6, '2026004', 'XII RPL', 'Nisa Ramadani', 'nisa004', '$2y$12$jcJapSKfMy9wEewlOzAQAOD4IndQ7uSu71d9flnr//dGPEd1kzCiK', 'siswa', 'aktif', NULL, '2026-11-25 03:51:20'),
(8, '2026005', 'XII RPL', 'Ramadani Nisa', 'ramadani005', '$2y$12$7EJMa0SN3uaybOBnDeKps.hAjmuVkY979guyEGDyOBEEJiWfypQzO', 'siswa', 'aktif', '2026-11-26 20:57:11', '2026-11-26 20:57:11'),
(9, NULL, NULL, 'Istaqim Mulkhoir', 'admin002', '$2y$12$yhtSmQXtNbedzxUkylAWAegnCj.nZPCCPkeryxbjrBiBcx2tcX88O', 'admin', 'aktif', '2026-11-27 02:45:08', '2026-11-27 02:45:08');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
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
-- Indeks untuk tabel `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_absensi_harian` (`user_id`,`tanggal`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `hari_libur`
--
ALTER TABLE `hari_libur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hari_libur_tanggal_unique` (`tanggal`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `pengajuans`
--
ALTER TABLE `pengajuans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengajuans_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `pengaturan_absensi`
--
ALTER TABLE `pengaturan_absensi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `nis` (`nis`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `hari_libur`
--
ALTER TABLE `hari_libur`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `pengajuans`
--
ALTER TABLE `pengajuans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `pengaturan_absensi`
--
ALTER TABLE `pengaturan_absensi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `fk_absensi_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengajuans`
--
ALTER TABLE `pengajuans`
  ADD CONSTRAINT `pengajuans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
