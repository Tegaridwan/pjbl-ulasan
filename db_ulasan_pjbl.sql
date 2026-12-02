-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Generation Time: Dec 02, 2026 at 06:54 AM
-- Server version: 13.0.2-MariaDB-ubu2604
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_ulasan_pjbl`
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
-- Table structure for table `kategoris`
--

CREATE TABLE `kategoris` (
  `Id_Kategori` bigint(20) UNSIGNED NOT NULL,
  `Nama_Kategori` varchar(255) NOT NULL,
  `Deskripsi_Kategori` varchar(255) DEFAULT NULL,
  `jumlah_produk` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategoris`
--

INSERT INTO `kategoris` (`Id_Kategori`, `Nama_Kategori`, `Deskripsi_Kategori`, `jumlah_produk`, `created_at`, `updated_at`) VALUES
(1, 'Kuliner & Makanan', 'Toko makanan, minuman, dan kuliner', 435, '2026-10-20 21:45:47', '2026-10-20 21:59:48'),
(2, 'Peralatan & Bahan Bangunan', 'Toko Peralatan kerja, Bahan bangunan', NULL, '2026-10-20 21:54:06', '2026-10-20 21:54:06'),
(3, 'Peralatan & Bahan Bangunan', 'Toko Peralatan kerja, Bahan bangunan', NULL, '2026-10-20 21:54:20', '2026-10-20 21:54:20'),
(4, 'Alat Masak & Bahan Makanan', 'Toko Peralatan Makan, dan Bahan-Bahan dapur', NULL, '2026-10-20 21:54:34', '2026-10-20 21:54:34'),
(5, 'Baju & Semacamnya', 'Toko Peralatan sehari-hari, dan Bahan-Bahan dapur', NULL, '2026-10-20 21:54:50', '2026-10-20 21:54:50'),
(7, 'afeqe', 'dwfeafafe', 1234, '2026-10-20 21:58:19', '2026-10-20 21:58:30');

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
(4, '2026_10_03_062250_create_penjual_table', 1),
(5, '2026_10_03_062303_create_ulasan_table', 1),
(6, '2026_10_14_055840_create_respon_table', 2),
(7, '2026_11_11_024421_create_personal_access_tokens_table', 2);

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
-- Table structure for table `penjual`
--

CREATE TABLE `penjual` (
  `Id_Penjual` bigint(20) UNSIGNED NOT NULL,
  `Nama_Penjual` varchar(100) NOT NULL,
  `Deskripsi` varchar(255) NOT NULL,
  `Alamat_Penjual` varchar(255) NOT NULL,
  `No_Telp_Penjual` varchar(15) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penjual`
--

INSERT INTO `penjual` (`Id_Penjual`, `Nama_Penjual`, `Deskripsi`, `Alamat_Penjual`, `No_Telp_Penjual`, `created_at`, `updated_at`) VALUES
(1, 'toko barokah', 'toko bangunan', 'kaliabu', '085733401357', '2026-11-12 08:16:03', '2026-11-12 08:16:03'),
(2, 'Warung Pecel Bu Sri', 'Sedia nasi pecel dan sambel khas Madiun', 'Jl. Pahlawan No. 15, Madiun', '081234567890', '2026-11-16 14:20:29', '2026-11-16 14:20:29'),
(3, 'Warung Pecel Bu Sri (Cabang Baru)', 'Sedia nasi pecel, rawon, dan sambel pecel kemasan', 'Jl. Panglima Sudirman No. 20, Madiun', '081234567899', '2026-11-16 15:32:14', '2026-11-23 14:53:41');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 3, 'auth_token', '4dae39369b2d9dc9e0e8f6ffbfde8cba5b446fdba5184b4648e2788f2d329c3b', '[\"*\"]', NULL, NULL, '2026-11-16 14:18:08', '2026-11-16 14:18:08'),
(2, 'App\\Models\\User', 3, 'auth_token', 'd443ab2e6513dc8ee03d50b22d7ec7f639bc46ea73f5e966832757fd211b8474', '[\"*\"]', '2026-11-16 14:28:29', NULL, '2026-11-16 14:19:13', '2026-11-16 14:28:29'),
(4, 'App\\Models\\User', 3, 'auth_token', '8aa9acee84d06a6eaa651f165e8987a3a37664dd061585aa6493a3bbde004fa6', '[\"*\"]', NULL, NULL, '2026-11-16 15:41:10', '2026-11-16 15:41:10'),
(5, 'App\\Models\\User', 3, 'auth_token', '7aa7311eca411c94d3e612e338a9f6c1ef9ba1d69e4945a131c509a9ee971467', '[\"*\"]', NULL, NULL, '2026-11-17 04:29:52', '2026-11-17 04:29:52'),
(6, 'App\\Models\\User', 3, 'auth_token', '056c763dccb6cc8bde94fa4130c804311f8def824af70010cea493b7514fbd8c', '[\"*\"]', NULL, NULL, '2026-11-17 04:39:37', '2026-11-17 04:39:37'),
(7, 'App\\Models\\User', 3, 'auth_token', '7495044762dd12a17ba150edd2182b29a55ad30709715dbb77478dc8da62d9a4', '[\"*\"]', '2026-11-23 14:53:40', NULL, '2026-11-23 14:45:12', '2026-11-23 14:53:40'),
(8, 'App\\Models\\User', 3, 'auth_token', '245f89f505dc41792caf5bd7a4f82fbd4bfc77d1f20671cfdd4fdd41ce842ab8', '[\"*\"]', NULL, NULL, '2026-12-02 03:36:40', '2026-12-02 03:36:40'),
(10, 'App\\Models\\User', 1, 'auth_token', 'e943a857a254a6ce9209517a437b467c22c164e5bd3b77424554835712a8aaaf', '[\"*\"]', NULL, NULL, '2026-12-02 06:26:42', '2026-12-02 06:26:42');

-- --------------------------------------------------------

--
-- Table structure for table `respon`
--

CREATE TABLE `respon` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `Id_Respon` bigint(20) UNSIGNED NOT NULL,
  `Respon` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('ppuQLZUNCi72vqYufXW4P9WiOnMuNn8ctdLX1eN9', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUFGOEJPWkVRUDFIMzRkSWoyek5lQ1hJWTk0SEdzYnpBa2Q1STFUZyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo5OiJkYXNoYm9hcmQiO319', 1791011582);

-- --------------------------------------------------------

--
-- Table structure for table `ulasan`
--

CREATE TABLE `ulasan` (
  `Id_Ulasan` bigint(20) UNSIGNED NOT NULL,
  `Id_Penjual` bigint(20) UNSIGNED NOT NULL,
  `Nama_Pembeli` varchar(100) NOT NULL,
  `Ulasan` varchar(250) NOT NULL,
  `Rating` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ulasan`
--

INSERT INTO `ulasan` (`Id_Ulasan`, `Id_Penjual`, `Nama_Pembeli`, `Ulasan`, `Rating`, `created_at`, `updated_at`) VALUES
(1, 3, 'Andi Pratama', 'Pelayanan ramah dan rasa makanannya mantap!', 5, '2026-11-18 02:03:14', '2026-11-18 02:03:14'),
(2, 3, 'Budi Santoso', 'Pelayanan ramah, pesanan cepat sampai, dan rasanya enak!', 5, '2026-11-23 14:48:45', '2026-11-23 14:48:45'),
(3, 1, 'tegar', 'afwfaw', 5, '2026-12-01 13:34:03', '2026-12-01 13:34:03'),
(4, 2, 'tes', 'dawwd', 5, '2026-12-02 04:33:15', '2026-12-02 04:33:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'penjual',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', 'admin', NULL, '$2y$12$8NA8YFHD4iAXmeQfcdnaX.K9lPwijEJkKzh0RhKDa3p0RJ8aQGeNa', NULL, '2026-10-03 00:01:41', '2026-10-03 00:01:41'),
(2, 'user', 'user@gmail.com', 'penjual', NULL, '$2y$12$7w8IyBQE.FT3kWQP5F9Mg.vEW5zn67uhK08yEGE0jA.J0/UAbfhee', NULL, '2026-10-03 00:12:44', '2026-10-03 00:12:44'),
(3, 'Toko Madiun', 'tokomadiun@gmail.com', 'penjual', NULL, '$2y$12$QOMFY3vSf33QhNiCtThMkeTu3KArF7aEQD1lRJaoR3SKvGZdVN/mK', NULL, '2026-11-16 14:18:08', '2026-11-16 14:18:08');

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
-- Indexes for table `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`Id_Kategori`);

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
-- Indexes for table `penjual`
--
ALTER TABLE `penjual`
  ADD PRIMARY KEY (`Id_Penjual`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `respon`
--
ALTER TABLE `respon`
  ADD PRIMARY KEY (`id`),
  ADD KEY `respon_id_respon_foreign` (`Id_Respon`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `ulasan`
--
ALTER TABLE `ulasan`
  ADD PRIMARY KEY (`Id_Ulasan`),
  ADD KEY `ulasan_id_penjual_foreign` (`Id_Penjual`);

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
-- AUTO_INCREMENT for table `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `Id_Kategori` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `penjual`
--
ALTER TABLE `penjual`
  MODIFY `Id_Penjual` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `respon`
--
ALTER TABLE `respon`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ulasan`
--
ALTER TABLE `ulasan`
  MODIFY `Id_Ulasan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `respon`
--
ALTER TABLE `respon`
  ADD CONSTRAINT `respon_id_respon_foreign` FOREIGN KEY (`Id_Respon`) REFERENCES `ulasan` (`Id_Ulasan`) ON DELETE CASCADE;

--
-- Constraints for table `ulasan`
--
ALTER TABLE `ulasan`
  ADD CONSTRAINT `ulasan_id_penjual_foreign` FOREIGN KEY (`Id_Penjual`) REFERENCES `penjual` (`Id_Penjual`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
