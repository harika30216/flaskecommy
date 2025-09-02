-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommy
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminemail` varchar(50) NOT NULL,
  `adminname` varchar(50) NOT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `address` text NOT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  `dp` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`adminemail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES ('sweety10200202@gmail.com','harika',_binary '$2b$12$B7o6mStqS90nbICrIMBXa.Dd6M22mZaXpZzQUif3zjEl4wbhMcrZu','mangalgiri, vijayawada','on','F7pW3g.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `category` enum('Home Appliances','Electronics','Fashion','Grocery','Sports') DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int unsigned NOT NULL DEFAULT '1',
  `added_by` varchar(50) DEFAULT NULL,
  `create_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `imagename` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminemail`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '@Lá÷Å©\ìfx∏ï\\\r','MAGGI 2-Minute Instant Noodles','NSTANT MASALA NOODLES: Relish your favorite masala taste with MAGGI 2-Minute Instant Noodles\r\nGOODNESS OF IRON: Each serving (70 g) of MAGGI Masala Noodles provides 15% of the daily iron requirement','Grocery',175.00,4578,'sweety10200202@gmail.com','2025-08-25 17:17:17','W9cU1f.jpg'),(_binary '¶hÇ—Åß\ìfx∏ï\\\r','BPL 690 L Frost-Free Side-by-Side Refrigerator','Maintain an even temperature with the multi-airflow system. Each shelf has vents that circulate cool air throughout the refrigerator, keeping food fresh and the refrigerator odourless no matter how many times you open the door.','Home Appliances',71000.00,567,'sweety10200202@gmail.com','2025-08-25 17:05:49','T3gB4b.jpg'),(_binary '\⁄˝\Õ‘Åß\ìfx∏ï\\\r','iphone-12','The iPhone 12 is a sleek smartphone featuring a 6.1-inch Super Retina XDR OLED display, A14 Bionic chip, dual 12MP cameras (wide & ultra-wide), 5G support, and MagSafe charging, all packed in a durable Ceramic Shield design.','Electronics',56000.00,73,'sweety10200202@gmail.com','2025-08-25 17:07:18','G2lU4o.jpg'),(_binary '\›WrµÅ™\ìfx∏ï\\\r','Diva Fashion 5 Pcs Combo Latest Stylish ','These latest stylish western chain necklaces are popular with girls and women. You can give the necklace as a gift for your wife, girlfriend, or mother on special occasions; they will also love these chain pendant necklaces.','Fashion',299.00,5589,'sweety10200202@gmail.com','2025-08-25 17:28:50','O2rG4g.jpg'),(_binary '\‡§FfÅ©\ìfx∏ï\\\r','Badminton Racket with 3 Pieces Feather Shuttles with Full-Cover Set','It is for playing level beginner\r\nIntermediate level players\r\nContains: Pack of 2 badminton Rackets, 1 badminton cover + 1 Feather Shuttle box (Pack of 3) Aluminium frame Material Aluminium','Sports',474.00,4230,'sweety10200202@gmail.com','2025-08-25 17:21:46','M4xR6w.jpg');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` varchar(50) NOT NULL,
  `order_name` longtext,
  `total_amount` decimal(10,4) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `payment_by` binary(16) DEFAULT NULL,
  `order_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `itemid` (`itemid`),
  KEY `payment_by` (`payment_by`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`payment_by`) REFERENCES `users` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `address` text,
  `gender` enum('male','female') DEFAULT NULL,
  `password` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (_binary 'ƒ≤π~R\û7x∏ï\\\r','harini','sweety10200202@gmail.com','mangalgiri','female',_binary '$2b$12$QEs/7NVX0RzKvJ7uTsqnfun/tQBcNtZ6WWtqfexyaB0Owrlrn/0Vu');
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

-- Dump completed on 2025-09-02 11:11:38
