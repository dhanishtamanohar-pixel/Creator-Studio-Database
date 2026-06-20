-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: creatorstudiodb
-- ------------------------------------------------------
-- Server version	9.7.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '305c86d4-6944-11f1-92ee-0a0027000009:1-27';

--
-- Table structure for table `adplacements`
--

DROP TABLE IF EXISTS `adplacements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adplacements` (
  `PlacementID` int NOT NULL AUTO_INCREMENT,
  `EpisodeID` int NOT NULL,
  `SponsorID` int NOT NULL,
  `AdCost` decimal(8,2) NOT NULL,
  `AdPosition` varchar(20) NOT NULL DEFAULT 'Mid-Roll',
  PRIMARY KEY (`PlacementID`),
  KEY `EpisodeID` (`EpisodeID`),
  KEY `SponsorID` (`SponsorID`),
  CONSTRAINT `adplacements_ibfk_1` FOREIGN KEY (`EpisodeID`) REFERENCES `episodes` (`EpisodeID`) ON DELETE CASCADE,
  CONSTRAINT `adplacements_ibfk_2` FOREIGN KEY (`SponsorID`) REFERENCES `sponsors` (`SponsorID`) ON DELETE CASCADE,
  CONSTRAINT `chk_adcost` CHECK ((`AdCost` >= 0.00)),
  CONSTRAINT `chk_position` CHECK ((`AdPosition` in (_utf8mb4'Pre-Roll',_utf8mb4'Mid-Roll',_utf8mb4'Post-Roll')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adplacements`
--

LOCK TABLES `adplacements` WRITE;
/*!40000 ALTER TABLE `adplacements` DISABLE KEYS */;
INSERT INTO `adplacements` VALUES (1,1,1,1500.00,'Pre-Roll'),(2,1,3,800.00,'Pre-Roll'),(3,2,2,1200.00,'Mid-Roll'),(4,3,3,2000.00,'Pre-Roll');
/*!40000 ALTER TABLE `adplacements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contentcategories`
--

DROP TABLE IF EXISTS `contentcategories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contentcategories` (
  `CategoryID` int NOT NULL AUTO_INCREMENT,
  `CategoryName` varchar(100) NOT NULL,
  `TargetAudience` varchar(100) NOT NULL,
  PRIMARY KEY (`CategoryID`),
  UNIQUE KEY `CategoryName` (`CategoryName`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contentcategories`
--

LOCK TABLES `contentcategories` WRITE;
/*!40000 ALTER TABLE `contentcategories` DISABLE KEYS */;
INSERT INTO `contentcategories` VALUES (1,'Cybersecurity Insights','IT Professionals & Enthusiasts'),(2,'Mindful Mornings','Health & Wellness Seekers'),(3,'The Tech Frontier','Early Adopters & Developers');
/*!40000 ALTER TABLE `contentcategories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `creators`
--

DROP TABLE IF EXISTS `creators`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `creators` (
  `CreatorID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `Email` varchar(150) NOT NULL,
  `JoinDate` date NOT NULL,
  PRIMARY KEY (`CreatorID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `creators`
--

LOCK TABLES `creators` WRITE;
/*!40000 ALTER TABLE `creators` DISABLE KEYS */;
INSERT INTO `creators` VALUES (1,'Julian','Vance','julian.v@creatorstudio.local','2025-01-15'),(2,'Clara','Torres','clara.t@creatorstudio.local','2025-03-22'),(3,'Elias','Hadi','elias.h@creatorstudio.local','2025-06-10');
/*!40000 ALTER TABLE `creators` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `episodes`
--

DROP TABLE IF EXISTS `episodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `episodes` (
  `EpisodeID` int NOT NULL AUTO_INCREMENT,
  `Title` varchar(200) NOT NULL,
  `ReleaseDate` date NOT NULL,
  `DurationMinutes` int NOT NULL,
  `CategoryID` int DEFAULT NULL,
  `CreatorID` int DEFAULT NULL,
  PRIMARY KEY (`EpisodeID`),
  KEY `CategoryID` (`CategoryID`),
  KEY `CreatorID` (`CreatorID`),
  CONSTRAINT `episodes_ibfk_1` FOREIGN KEY (`CategoryID`) REFERENCES `contentcategories` (`CategoryID`) ON DELETE SET NULL,
  CONSTRAINT `episodes_ibfk_2` FOREIGN KEY (`CreatorID`) REFERENCES `creators` (`CreatorID`) ON DELETE CASCADE,
  CONSTRAINT `chk_duration` CHECK ((`DurationMinutes` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `episodes`
--

LOCK TABLES `episodes` WRITE;
/*!40000 ALTER TABLE `episodes` DISABLE KEYS */;
INSERT INTO `episodes` VALUES (1,'Zero-Day Threats Explained','2026-06-10',45,1,1),(2,'Building a Resilient Mindset','2026-06-12',30,2,2),(3,'The Future of Quantum Computing','2026-06-15',55,3,3);
/*!40000 ALTER TABLE `episodes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sponsors`
--

DROP TABLE IF EXISTS `sponsors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sponsors` (
  `SponsorID` int NOT NULL AUTO_INCREMENT,
  `BrandName` varchar(100) NOT NULL,
  `ContactPerson` varchar(100) NOT NULL,
  `IndustryType` varchar(100) NOT NULL,
  PRIMARY KEY (`SponsorID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sponsors`
--

LOCK TABLES `sponsors` WRITE;
/*!40000 ALTER TABLE `sponsors` DISABLE KEYS */;
INSERT INTO `sponsors` VALUES (1,'QuantumVPN','Derek Hale','Cybersecurity'),(2,'Zenith Greens','Maya Lin','Health & Nutrition'),(3,'CodeAcademy Pro','Sam Rivers','EdTech');
/*!40000 ALTER TABLE `sponsors` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-19 11:06:57
