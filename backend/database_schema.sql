CREATE DATABASE  IF NOT EXISTS `catering_uts_awp` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `catering_uts_awp`;
-- MariaDB dump 10.19  Distrib 10.4.28-MariaDB, for osx10.10 (x86_64)
--
-- Host: 127.0.0.1    Database: tmp_sanitize
-- ------------------------------------------------------
-- Server version	10.4.28-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `status` enum('Baru','Sudah Dibaca','Selesai') DEFAULT 'Baru',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_categories`
--

DROP TABLE IF EXISTS `menu_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_categories`
--

LOCK TABLES `menu_categories` WRITE;
/*!40000 ALTER TABLE `menu_categories` DISABLE KEYS */;
INSERT INTO `menu_categories` VALUES (1,'Makanan Utama','2025-10-17 14:56:17'),(2,'Makanan Nusantara','2025-10-17 14:56:17'),(3,'Makanan Kuah','2025-10-17 14:56:17'),(4,'Snack & Kue','2025-10-17 14:56:17'),(5,'Minuman','2025-10-17 14:56:17');
/*!40000 ALTER TABLE `menu_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` int(11) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `is_featured` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `menu_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
INSERT INTO `menu_items` VALUES (1,1,'Nasi Putih','Nasi putih pulen',5000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242211/kateringku-menu/hqpkzsvlb9d2xojpstsh.jpg',1,1,'2025-10-20 18:30:00','2025-12-20 14:50:11'),(3,1,'Tempe Goreng','Tempe goreng tepung renyah',3000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242231/kateringku-menu/x1ytmw4b35biy4nihmok.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:50:32'),(4,1,'Tahu Goreng','Tahu susu goreng',3000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242258/kateringku-menu/yfxcqndxvr4txocmnlex.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:50:58'),(5,1,'Kentang Mustofa','Kering kentang pedas manis',8000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242267/kateringku-menu/fgguzueuferc0eu1uflz.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:51:08'),(6,1,'Ayam Semur','Ayam semur kecap manis',18000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242280/kateringku-menu/c87ou9wvklrcbll6qhzy.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:51:21'),(7,1,'Mie Telur','Mie goreng telur spesial',12000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242291/kateringku-menu/muvphaqp0mzirqyteifu.webp',1,0,'2025-10-20 18:30:00','2025-12-20 14:51:31'),(8,1,'Tumis Kangkung','Tumis kangkung bawang putih',10000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242301/kateringku-menu/dsztignlafmirqwvzlws.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:51:42'),(9,1,'Tahu Bakso','Tahu bakso kukus',7000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242311/kateringku-menu/lbw5dhkbcryugcxllcuw.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:51:52'),(10,1,'Perkedel','Perkedel kentang kornet',5000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242320/kateringku-menu/lxnvohumsbhlwduej0fd.webp',1,0,'2025-10-20 18:30:00','2025-12-20 14:52:01'),(11,2,'Rendang','Rendang daging sapi Padang',25000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1764813643/kateringku-menu/p0ifce9tdseepbuiieha.jpg',1,1,'2025-10-20 18:30:00','2025-12-04 02:00:44'),(12,2,'Soto Betawi','Soto Betawi santan susu',30000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242354/kateringku-menu/m4rzfp3ba4mjkx04ubka.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:52:35'),(13,2,'Rawon','Rawon daging sapi kluwek',32000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242368/kateringku-menu/hpn4yzlbfiztelejdkl7.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:52:49'),(14,2,'Nasi Liwet','Nasi liwet komplit ayam suwir',28000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242380/kateringku-menu/bccn1gbjxblgbp6dvnjn.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:53:01'),(15,2,'Gudeg','Gudeg nangka muda Jogja',27000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242391/kateringku-menu/iyckld1zpeaue6trnsr6.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:53:11'),(16,2,'Ayam Rica-Rica','Ayam bumbu rica-rica pedas',26000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242409/kateringku-menu/egfma41tu4kuv8hvonux.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:53:29'),(17,2,'Ayam Pop','Ayam pop khas Padang',25000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242424/kateringku-menu/xxclwewwca4grtarzr87.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:53:45'),(18,2,'Ayam Taliwang','Ayam bakar Taliwang Lombok',30000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242531/kateringku-menu/ecgavxycqwzmthlffde3.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:55:31'),(19,2,'Soto Kudus','Soto Kudus ayam suwir',22000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242463/kateringku-menu/lxusgtz6mippntq5bfqk.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:54:23'),(20,2,'Coto Makassar','Coto Makassar daging jeroan',35000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242550/kateringku-menu/svvhvr52k8ps30qxyv3f.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:55:51'),(21,3,'Sop Iga','Sop iga sapi empuk',45000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242575/kateringku-menu/tmdl6dadixt3rckgjq8l.jpg',1,1,'2025-10-20 18:30:00','2025-12-20 14:56:15'),(22,3,'Soto Ayam','Soto ayam bening segar',20000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242590/kateringku-menu/i79jib9uidejppr5kd8s.avif',1,0,'2025-10-20 18:30:00','2025-12-20 14:56:30'),(23,3,'Sop Buntut','Sop buntut klasik',50000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242604/kateringku-menu/uvxz2uvqnaul2mmwwcua.avif',1,0,'2025-10-20 18:30:00','2025-12-20 14:56:45'),(24,3,'Opor Ayam','Opor ayam bumbu kuning',28000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242618/kateringku-menu/urnkp5msgxyit5o3qw5l.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:56:58'),(25,3,'Gulai Kambing','Gulai daging kambing',40000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242630/kateringku-menu/gky5kwc13vm9v5swbdaf.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:57:11'),(26,3,'Sayur Lodeh','Sayur lodeh santan gurih',15000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242655/kateringku-menu/q4dj5rvxknjgxrfmnmmu.avif',1,0,'2025-10-20 18:30:00','2025-12-20 14:57:35'),(27,3,'Soto Ceker','Soto Ceker Betawi',18000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242749/kateringku-menu/ndqqcgaftgx7xt8i4ifg.webp',1,0,'2025-10-20 18:30:00','2025-12-20 14:59:09'),(28,3,'Soto Ceker','Soto ceker ayam pedas',18000,'https://placehold.co/600x400/ECF0F1/black?text=Soto+Ceker',0,0,'2025-10-20 18:30:00','2025-12-20 14:59:35'),(29,3,'Sop Bakso','Sop bakso sapi sayuran',20000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242789/kateringku-menu/ssulg15yqhq3914mc5va.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 14:59:49'),(30,3,'Sayur Labu','Sayur labu siam santan',13000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242802/kateringku-menu/mu4dupf4w61ozq5thasa.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:00:03'),(31,4,'Gorengan','Aneka gorengan (bakwan, tempe)',2000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242830/kateringku-menu/od79jiqml1y3r6ukzsgn.jpg',1,1,'2025-10-20 18:30:00','2025-12-20 15:00:30'),(32,4,'Klepon','Klepon isi gula merah',10000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242844/kateringku-menu/addve3hctxn0tu2ri8jk.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:00:44'),(33,4,'Serabi','Serabi kuah kinca',12000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242855/kateringku-menu/kcofia4ycxwybibxdt4e.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:00:55'),(34,4,'Martabak Mini','Martabak manis mini aneka topping',8000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242869/kateringku-menu/i6pjozwc2f69abcsfetr.avif',1,0,'2025-10-20 18:30:00','2025-12-20 15:01:09'),(35,4,'Dadar Gulung','Dadar gulung isi kelapa',5000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242879/kateringku-menu/j5axl6hftcibxm3r45iu.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:01:20'),(36,4,'Sosis Solo','Sosis solo basah',7000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242890/kateringku-menu/b8q1qj6j8emksig6e1kx.avif',1,0,'2025-10-20 18:30:00','2025-12-20 15:01:31'),(37,4,'Combro & Misro','Combro pedas & Misro manis',5000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242907/kateringku-menu/eh4716twq1asxzthrz7y.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:01:48'),(38,4,'Lemper Ayam','Lemper isi ayam cincang',6000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242918/kateringku-menu/f7vmj8thcrafsc1kldui.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:01:58'),(39,4,'Kue Lapis Legit','Kue lapis legit',9000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242958/kateringku-menu/kiqns0y68kad0xmglbcz.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:02:38'),(40,4,'Brownies Coklat','Potongan brownies coklat panggang',15000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242968/kateringku-menu/ltk8xx73nxquhi8prhe0.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:02:49'),(41,5,'Air Putih','Air mineral kemasan',3000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766242987/kateringku-menu/aaipcasc2ifjm3hqjqzj.jpg',1,1,'2025-10-20 18:30:00','2025-12-20 15:03:08'),(42,5,'Es Teh Manis','Es teh manis segar',8000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243001/kateringku-menu/pwdy3jlgmfvvrhwj7b85.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:03:21'),(43,5,'Kopi Susu','Kopi susu gula aren',18000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243011/kateringku-menu/wsayyzqbyksv1peuhjcs.avif',1,0,'2025-10-20 18:30:00','2025-12-20 15:03:31'),(44,5,'Kopi Tubruk','Kopi hitam tubruk',10000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243023/kateringku-menu/qhhhh6cnguhp6zwrd25k.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:03:44'),(45,5,'Latte','Kopi dengan susu tanpa gula',15000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243067/kateringku-menu/y68feid1gebvzdai01xc.avif',1,0,'2025-10-20 18:30:00','2025-12-20 15:04:28'),(46,5,'Es Jeruk','Es jeruk peras murni',12000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243079/kateringku-menu/nczqwvyrd7mc4y5rb8ab.webp',1,0,'2025-10-20 18:30:00','2025-12-20 15:04:39'),(47,5,'Jus Alpukat','Jus alpukat kental',18000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243090/kateringku-menu/vhckkk7n6t5am4qa8rok.webp',1,0,'2025-10-20 18:30:00','2025-12-20 15:04:50'),(48,5,'Es Kopyor','Es kopyor sirup cocopandan',20000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243103/kateringku-menu/jnndmekyn5xngktkflta.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:05:03'),(49,5,'Susu Coklat','Susu coklat hangat/dingin',12000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243114/kateringku-menu/txcm2nyoa1kjjnhsnmrb.jpg',1,0,'2025-10-20 18:30:00','2025-12-20 15:05:15'),(50,5,'Susu Plain','Susu putih hangat/dingin',10000,'https://res.cloudinary.com/dgcjaspq7/image/upload/v1766243124/kateringku-menu/tuzmyevyf5zpapsc82i1.webp',1,0,'2025-10-20 18:30:00','2025-12-20 15:05:25');
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `order_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `menu_item_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `menu_item_id` (`menu_item_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=169 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,2,5000),(3,1,42,2,8000),(10,3,21,1,45000),(11,3,23,1,50000),(12,3,41,2,3000),(13,3,1,1,5000),(14,4,12,1,30000),(20,6,47,1,18000),(21,6,40,1,15000),(22,6,46,1,12000),(30,9,25,1,40000),(31,9,13,1,32000),(32,9,42,1,8000),(33,10,19,1,22000),(34,10,30,1,13000),(35,10,49,1,12000),(36,10,1,1,5000),(42,12,11,1,25000),(49,15,23,3,50000),(51,17,10,6,5000),(52,18,5,1,8000),(53,18,9,1,7000),(54,18,26,1,15000),(55,18,41,3,3000),(60,20,14,2,28000),(66,23,21,2,45000),(69,26,17,1,25000),(70,26,27,1,12000),(71,26,42,1,8000),(72,26,1,1,5000),(73,26,31,1,2000),(80,29,23,1,50000),(81,29,21,1,45000),(82,29,1,3,5000),(84,31,25,2,40000),(85,32,12,2,30000),(90,35,10,2,5000),(92,35,3,2,3000),(93,35,4,2,3000),(94,35,42,1,8000),(95,35,41,1,3000),(99,37,20,1,35000),(100,38,36,10,7000),(106,41,16,1,26000),(107,41,24,1,28000),(108,41,46,2,12000),(113,43,6,1,18000),(114,43,11,1,25000),(115,43,42,1,8000),(116,43,41,1,3000),(117,43,31,1,2000),(118,44,15,1,27000),(128,47,1,10,5000),(129,47,41,2,3000),(130,47,31,2,2000),(132,49,47,1,18000),(133,49,43,1,18000),(134,49,31,1,2000),(135,50,17,2,25000),(136,50,1,2,5000),(137,50,42,2,8000),(153,59,3,1,3000),(154,59,4,1,3000);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_code` varchar(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_phone` varchar(20) NOT NULL,
  `customer_address` text NOT NULL,
  `total_amount` int(11) NOT NULL,
  `payment_method` enum('transfer_bank','qris','cash') NOT NULL DEFAULT 'transfer_bank',
  `status` enum('Pesanan Diterima','Sedang Dimasak','Dalam Pengantaran','Selesai','Dibatalkan') DEFAULT 'Pesanan Diterima',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_code` (`order_code`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'KTG-20250115-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',43000,'transfer_bank','Selesai','2025-01-15 03:00:00','2025-01-15 05:30:00'),(3,'KTG-20250205-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',105000,'transfer_bank','Selesai','2025-02-05 02:15:00','2025-02-05 04:00:00'),(4,'KTG-20250210-001',2,'Pelanggan Tamu','081111111111','Kantor ABC, Jl. Sudirman',30000,'transfer_bank','Selesai','2025-02-10 07:00:00','2025-02-10 08:30:00'),(6,'KTG-20250315-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',45000,'transfer_bank','Selesai','2025-03-15 03:30:00','2025-03-15 05:00:00'),(9,'KTG-20250410-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',80000,'transfer_bank','Selesai','2025-04-10 04:00:00','2025-04-10 05:30:00'),(10,'KTG-20250425-001',2,'Andi','083333333333','Perumahan Cendana, Blok A1',52000,'transfer_bank','Selesai','2025-04-25 11:30:00','2025-04-25 12:30:00'),(12,'KTG-20250515-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',25000,'transfer_bank','Selesai','2025-05-15 06:00:00','2025-05-15 07:00:00'),(15,'KTG-20250610-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',150000,'transfer_bank','Selesai','2025-06-10 12:00:00','2025-06-10 13:30:00'),(17,'KTG-20250630-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',30000,'transfer_bank','Selesai','2025-06-30 07:30:00','2025-06-30 08:30:00'),(18,'KTG-20250705-001',2,'Deni','085555555555','Kost Mawar, Kamar 12',39000,'transfer_bank','Selesai','2025-07-05 05:00:00','2025-07-05 06:00:00'),(20,'KTG-20250725-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',56000,'transfer_bank','Selesai','2025-07-25 04:00:00','2025-07-25 05:00:00'),(23,'KTG-20250817-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',90000,'transfer_bank','Selesai','2025-08-17 03:00:00','2025-08-17 04:30:00'),(25,'KTG-20250901-001',2,'Fajar','087777777777','Jl. Kenanga No. 8',60000,'transfer_bank','Selesai','2025-09-01 04:00:00','2025-09-01 05:00:00'),(26,'KTG-20250905-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',52000,'transfer_bank','Selesai','2025-09-05 07:00:00','2025-09-05 08:00:00'),(29,'KTG-20250920-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',110000,'transfer_bank','Selesai','2025-09-20 03:30:00','2025-09-20 05:00:00'),(31,'KTG-20250928-001',2,'Hadi','089999999999','Jl. Pahlawan Seribu',80000,'transfer_bank','Selesai','2025-09-28 04:00:00','2025-09-28 05:00:00'),(32,'KTG-20250930-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',60000,'transfer_bank','Selesai','2025-09-30 06:00:00','2025-09-30 07:00:00'),(35,'KTG-20251003-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',46000,'transfer_bank','Selesai','2025-10-03 03:00:00','2025-10-03 04:00:00'),(37,'KTG-20251005-001',2,'Joko','081233334444','Universitas Pradita',35000,'transfer_bank','Selesai','2025-10-05 09:00:00','2025-10-05 10:00:00'),(38,'KTG-20251006-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',70000,'transfer_bank','Selesai','2025-10-06 04:30:00','2025-10-06 05:30:00'),(41,'KTG-20251010-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',78000,'transfer_bank','Sedang Dimasak','2025-10-10 02:00:00','2025-10-10 02:15:00'),(43,'KTG-20251012-001',2,'Lina','081277778888','Jl. BSD Raya Utama',55000,'transfer_bank','Sedang Dimasak','2025-10-12 07:00:00','2025-10-12 07:05:00'),(44,'KTG-20251013-001',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',27000,'transfer_bank','Sedang Dimasak','2025-10-13 03:30:00','2025-10-13 03:35:00'),(47,'KTG-20251018-002',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',60000,'transfer_bank','Dalam Pengantaran','2025-10-18 08:00:00','2025-10-18 08:30:00'),(49,'KTG-20251019-002',2,'Nina','081311112222','QBig BSD',38000,'transfer_bank','Dalam Pengantaran','2025-10-19 07:30:00','2025-10-19 08:00:00'),(50,'KTG-20251019-003',2,'Pelanggan Budi','081234567890','Jl. UMN No. 1, Gading Serpong, Tangerang',76000,'transfer_bank','Dalam Pengantaran','2025-10-19 12:00:00','2025-10-19 12:30:00'),(59,'KTG-20251220-9695',5,'admin','66868','yrtcyffghjy',6000,'transfer_bank','Pesanan Diterima','2025-12-20 15:06:59','2025-12-20 15:06:59');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `role` enum('admin','customer') NOT NULL DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin Katering','admin@kateringku.com','$2b$10$abcdefghijklmnopqrstuv',NULL,'','admin','2025-10-17 14:56:17','2025-10-17 14:56:17'),(2,'Pelanggan Budi','budi@example.com','$2b$10$wxyzabcdefghijklmnop',NULL,'','customer','2025-10-17 14:56:17','2025-10-17 14:56:17'),(5,'admin','admin@admin.com','$2b$10$/DvrNdtWciztfAjQdCRBOu9ow3bqqlh0MpLyJavK1ZtD8mreb.Xka',NULL,NULL,'admin','2025-10-19 10:12:31','2025-10-19 14:57:56');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
