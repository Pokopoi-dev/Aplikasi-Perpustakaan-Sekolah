-- MySQL dump 10.13  Distrib 8.0.18, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: perpustakaan
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'bangbangor25@admin.com','$2y$12$gk0kJky1.bK5GCbcDdPMDuUSM1.8gqgfrgFLQeeV82D7ADq2MY0lS','2026-03-26 15:05:55','2026-03-26 15:05:55');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `buku`
--

DROP TABLE IF EXISTS `buku`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buku` (
  `kode_buku` varchar(20) NOT NULL,
  `nama_buku` varchar(255) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `genre` varchar(255) DEFAULT NULL,
  `penulis` varchar(255) DEFAULT NULL,
  `tahun_terbit` year(4) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`kode_buku`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buku`
--

LOCK TABLES `buku` WRITE;
/*!40000 ALTER TABLE `buku` DISABLE KEYS */;
INSERT INTO `buku` VALUES ('IG001','Bahasa Indonesia Kelas XI','buku/XzPqDIVnDxBTbMBu6LbKpcJshYM35fAtoCuCvOTC.jpg','Pelajaran Umum','Erlangga',2023,'Buku Kompeten Berbahasa Indonesia untuk SMA/MA ini dirancang untuk memfasilitasi peserta didik agar memiliki kompetensi literasi sesuai dengan Capaian Pembelajaran Kurikulum Merdeka. Kurikulum ini memosisikan bahasa Indonesia sebagai instrumen dasar pembelajaran literasi dan kompetensi berbahasa. Di dalam buku ini, tersaji model pembelajaran sederhana berbasis kegiatan untuk mengasah keterampilan berbahasa reseptif (menyimak, membaca, dan memirsa) serta keterampilan berbahasa produktif (berbicara, mempresentasikan, dan menulis). Pada saat yang sama, peserta didik juga akan dipandu secara praktis dalam penguasaan beragam tipe teks dan teks multimodal (lisan, tulis, visual, audio, dan audiovisual) yang ditemui dalam kehidupan sehari-hari.',10,'2026-03-26 15:10:13','2026-03-26 15:10:13'),('IG002','The Partisan Life of Abraham Lincoln','buku/xzJAFLcZd0UXvIPzopMx1m4bhEdlwgzj5uinc3JB.jpg','Biografi','Matthew Pinsker',2026,'We know Lincoln as the eloquent, compassionate leader of a nation torn by civil war. But he had another, less visible side, equally central to his character and leadership: Lincoln was a master of party politics. Schooled as a Whig in the rough-and-tumble of Illinois electioneering in the 1830s, Lincoln skillfully navigated treacherous partisan crosscurrents and helped build the Republican party into a viable force. His decades of experience as a party leader proved invaluable to him as president and commander in chief during the Civil War.',1,'2026-03-26 15:11:24','2026-03-26 15:11:24'),('IG003','Cleopatra','buku/Ouv9p6ozUJWnKGIKxYwOUADxMsc9RGPIdlW4rYjw.jpg','Sejarah','Saara El-Arifi',2026,'You know my name.\r\nBut you do not know me.\r\nYour historians call me seductress, but I was ever in love\'s thrall.\r\nYour playwrights speak of witchcraft, but my talents came from the gods themselves.\r\nYour poets sing of my blood-lust, but I was always protecting my children.\r\n\r\nHow wilfully they refuse to concede that a woman could be powerful, strategic, divinely blessed to rule.\r\nDeath will silence me no longer.\r\nThis is not the story of how I died. But how I lived.',1,'2026-03-26 15:13:43','2026-03-26 15:13:43'),('IG004','Matematika Kelas XII','buku/MIap9lALuPBm3lvQUNkrigmYje1cJnvk1zGhsrcu.jpg','Pelajaran Umum','Erlangga',2023,'Buku Matematika SMA/MA ini ditujukan bagi peserta didik SMA dan MA yang ingin memahami Matematika secara lebih mendalam. Buku ini menyajikan materi esensial, kegiatan, dan soal-soal yang akan membantu peserta didik mencapai hasil pembelajaran secara holistik, baik dari aspek kompetensi kognitif maupun nonkognitif untuk mewujudkan Profil Pelajar Pancasila.',10,'2026-03-26 15:15:00','2026-03-26 15:15:00'),('IG005','Seni Budaya Kelas XII','buku/MIcXeqe3tDFTSUiuxfHlZ2cZmGT1CidpHUxSAd4u.jpg','Pelajaran Umum','Erlangga',2023,'Buku Seni Budaya untuk SMA dan MA ini disusun berlandaskan Kurikulum 2013 Revisi. Buku ini mencakup empat macam seni, yaitu seni rupa, seni musik, seni tari, dan seni teater. Dengan mempelajari buku ini, peserta didik diharapkan mampu menerapkan nilai-nilai kesenian dalam kehidupan sehari-hari.',10,'2026-03-26 15:16:08','2026-03-26 15:16:08'),('IG006','Luka Cita','buku/MtgYNYJP0qMXmR0p6KA9nI5LxwxIXWsfl2le4AKe.jpg','Novel','Valerie Patkar',2021,'Lukacita adalah novel yang ditulis oleh seorang penulis wanita muda yang populer di Indonesia, bernama Valerie Patkar. Lukacita ini merupakan novel kelima yang sebelumnya diterbitkan di wattpad, layaknya karya Valerie yang lain berhasil menarik hati banyak orang hingga resmi dirilis dalam bentuk buku oleh penerbit Bhuana Ilmu Populer. Novel yang sudah dibaca lebih dari 1 juta orang di wattpad ini bercerita tentang dua orang pemimpi yang dikhianati oleh cita-cita mereka sendiri.',1,'2026-03-26 15:17:51','2026-03-26 15:17:51'),('IG007','Laut Bercerita','buku/SwEQUBPGmuvz04igtjRozKl14BjGlKNtXwOufnGu.jpg','Novel','Leila S. Chudori',2017,'Buku ini terdiri atas dua bagian. Bagian pertama mengambil sudut pandang seorang mahasiswa aktivis bernama Laut, menceritakan bagaimana Laut dan kawan-kawannya menyusun rencana, berpindah-pindah dalam pelarian, hingga tertangkap oleh pasukan rahasia. Sedangkan bagian kedua dikisahkan oleh Asmara, adik Laut. Bagian kedua mewakili perasaan keluarga korban penghilangan paksa, bagaimana pencarian mereka terhadap kerabat mereka yang tak pernah kembali.',1,'2026-03-26 15:20:01','2026-03-26 15:20:01'),('IG008','Akuntansi Keuangan Menengah','buku/4S876vKO2uFEpEPJ4n1GJHX2cSaBlZZeyN0cuiPu.png','Pelajaran Kejuruan','Bumi Aksara',2019,'Buku ini ditulis sebagai salah satu sumber belajar siswa SMK/MAK kelas XI untuk mempelajari dan memperdalam materi Akuntansi Keuangan. Selain itu, buku ini ditulis secara umum dalam rangka ikut serta mencerdaskan bangsa Indonesia menjelang era globalisasi dalam perkembangan ilmu pengetahuan dan teknologi. Buku ini disusun berdasarkan Peraturan Direktur Jenderal Pendidikan Dasar dan Menengah Kementerian Pendidikan dan Kebudayaan Nomor 464/D.D5/KR/2018 tentang Kompetensi Inti dan Kompetensi Dasar Mata Pelajaran Muatan Nasional (A), Muatan Kewilayahan (B), Dasar Bidang Keahlian (C1), Dasar Program Keahlian (C2), dan Kompetensi Keahlian (C3).',5,'2026-03-26 15:22:49','2026-03-26 15:22:49'),('IG009','Produk Kreatif dan Kewirausahaan','buku/jkapfOfmdGcVvT4j8pDKla3CwjcK9eSuGrT3atnF.png','Pelajaran Umum','Bumi Aksara',2019,'Buku ini ditulis sebagai salah satu sumber belajar siswa SMK/MAK kelas XI untuk mempelajari dan memperdalam materi Produk Kreatif dan Kewirausahaan (Bisnis dan Pemasaran) Selain itu, buku ini ditulis secara umum dalam rangka ikut serta mencerdaskan bangsa Indonesia di era globalisasi dalam perkembangan ilmu pengetahuan dan teknologi. Buku ini disusun berdasarkan Peraturan Direktur Jenderal Pendidikan Dasar dan Menengah Kementerian Pendidikan dan Kebudayaan Nomor 464/D.D5/KR/2018 tentang Kompetensi Inti dan Kompetensi Dasar Mata Pelajaran Muatan Nasional (A), Muatan Kewilayahan (B), Dasar Bidang Keahlian (C1), Dasar Program Keahlian (C2), dan Kompetensi Keahlian (C3).',5,'2026-03-26 15:25:11','2026-03-26 15:25:11'),('IG010','Dare to Dream Big','buku/JfkmqHghDDE0jpXL68KXARmIrnTSVNoCtN4cCUQ2.jpg','Biografi','Merry Riana',2016,'Miss Merry Riana berhasil mendapatkan 1 juta dolar pertamanya hanya dalam waktu 4 tahun setelah kelulusannya dari NTU Singapura.\r\nBagaimana Ms Merry Riana yang lahir dari keluarga yang biasa saja dan malah berhutang SGD 40.000 saat kuliah di Singapura kini bisa menjadi seorang yang memiliki pencapaian yang luar biasa?\r\nMungkin Anda bertanya-tanya…\r\n“Bagaimana mungkin Merry dapat mencapai 1 juta dolar pertamanya di usia 26 tahun?”\r\nIni adalah pertanyaan yang sering ditanyakan banyak orang',1,'2026-03-26 15:28:47','2026-03-26 15:28:47');
/*!40000 ALTER TABLE `buku` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kritik`
--

DROP TABLE IF EXISTS `kritik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kritik` (
  `id_kritik` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) NOT NULL,
  `kelas` enum('X','XI','XII') NOT NULL,
  `jurusan` varchar(255) NOT NULL,
  `kontak` varchar(13) NOT NULL,
  `pesan` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_kritik`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kritik`
--

LOCK TABLES `kritik` WRITE;
/*!40000 ALTER TABLE `kritik` DISABLE KEYS */;
INSERT INTO `kritik` VALUES (2,'Baba','XI','Rekayasa Perangkat Lunak','089726351234','asdadasdasda','2026-04-06 15:55:12','2026-04-06 15:55:12');
/*!40000 ALTER TABLE `kritik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `agama` enum('Islam','Kristen','Katolik','Budha','Hindu','Konghuchu') NOT NULL,
  `kelas` enum('X','XI','XII') NOT NULL,
  `jurusan` varchar(255) NOT NULL,
  `alamat` text NOT NULL,
  `no_telp` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `members_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (1,'Ursula Silalahi','Perempuan','Kristen','X','Bisnis Daring dan Pemasaran','Jl. Panjang Pendek, RT: 009/RW: 02 No.21','081827361829','Ursula12','$2y$12$yjcxxDFY0USVAxYtIj.92er2l8E.CBWcagdh9S6dCc4hvR3P6eIW.','2026-03-26 15:07:14','2026-03-26 15:07:14'),(2,'Martinus Si Pasak Pagar','Laki-laki','Katolik','XI','Akuntansi Keuangan dan Lembaga','Jl. Kesono Kemari, RT: 001/RW: 02 No. 29','0896723648123','Martinus112','$2y$12$6dKZynJIreX2VQsUFazUR.VJhHa.QK2Ig6kuuwNoM2SfmnfzQMUVm','2026-03-26 15:08:13','2026-03-26 15:08:13');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_03_24_163844_create_admins_table',1),(5,'2026_03_24_180421_create_members_table',1),(6,'2026_03_24_202401_create_buku_table',1),(7,'2026_03_25_183224_create_kritik_table',1),(8,'2026_03_26_213046_create_peminjaman_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peminjaman`
--

DROP TABLE IF EXISTS `peminjaman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `peminjaman` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `siswa_id` bigint(20) unsigned NOT NULL,
  `nama_siswa` varchar(255) NOT NULL,
  `kelas` varchar(255) NOT NULL,
  `jurusan` varchar(255) NOT NULL,
  `kode_buku` varchar(255) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `genre` varchar(255) NOT NULL,
  `penulis` varchar(255) NOT NULL,
  `tahun_terbit` varchar(255) NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `waktu_pinjam` time NOT NULL,
  `batas_kembali` date NOT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `denda` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peminjaman`
--

LOCK TABLES `peminjaman` WRITE;
/*!40000 ALTER TABLE `peminjaman` DISABLE KEYS */;
INSERT INTO `peminjaman` VALUES (3,2,'Martinus Si Pasak Pagar','XI','Akuntansi Keuangan dan Lembaga','IG005','Seni Budaya Kelas XII','Pelajaran Umum','Erlangga','2023','2026-04-08','00:23:22','2026-04-15',NULL,NULL,NULL,0);
/*!40000 ALTER TABLE `peminjaman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('SewQRm7LrcfpBCuGz1P6aEfaYW2J1S0wbjL9bG5v',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0','YTo1OntzOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjY6Il90b2tlbiI7czo0MDoiRWpIczlIWGxUMVN0WkJ6WklLYmZ3N1IxNGtZbE5aR0dGZGZxTWR5NSI7czoxMzoiY2FwdGNoYV9sb2dpbiI7czo1OiIydVc1QiI7czoxNDoiY2FwdGNoYV9rcml0aWsiO3M6NToiRjhOWTMiO3M6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjIxOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAiO3M6NToicm91dGUiO047fX0=',1775582633);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'perpustakaan'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-08  0:57:53
