CREATE DATABASE  IF NOT EXISTS `magaaral_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `magaaral_db`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: magaaral_db
-- ------------------------------------------------------
-- Server version	8.0.44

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

--
-- Table structure for table `result_details`
--

DROP TABLE IF EXISTS `result_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `result_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `result_id` int NOT NULL,
  `question_id` int NOT NULL,
  `user_answer` varchar(255) NOT NULL,
  `correct_answer` varchar(255) NOT NULL,
  `is_correct` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `result_id` (`result_id`),
  KEY `question_id` (`question_id`),
  CONSTRAINT `result_details_ibfk_1` FOREIGN KEY (`result_id`) REFERENCES `results` (`id`) ON DELETE CASCADE,
  CONSTRAINT `result_details_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `result_details`
--

LOCK TABLES `result_details` WRITE;
/*!40000 ALTER TABLE `result_details` DISABLE KEYS */;
INSERT INTO `result_details` VALUES (1,1,1,'C','C',1),(2,1,2,'D','D',1),(3,1,3,'B','B',1),(4,1,4,'C','C',1),(5,1,60,'C','C',1),(6,1,61,'C','C',1),(7,1,62,'A','A',1),(8,1,63,'C','C',1),(9,1,64,'B','B',1),(10,1,65,'B','B',1),(11,1,66,'A','A',1),(12,1,67,'C','C',1),(13,1,68,'C','C',1),(14,1,69,'A','A',1),(15,1,70,'C','C',1),(16,1,71,'C','C',1),(17,1,72,'C','C',1),(18,1,73,'C','C',1),(19,1,74,'B','B',1),(20,1,75,'A','A',1),(21,2,40,'B','B',1),(22,2,41,'B','B',1),(23,2,42,'B','C',0),(24,2,43,'D','C',0),(25,2,44,'D','B',0),(26,2,45,'C','B',0),(27,2,46,'C','A',0),(28,2,47,'C','B',0),(29,2,48,'C','C',1),(30,2,49,'A','A',1),(31,2,50,'C','B',0),(32,2,51,'A','C',0),(33,2,52,'B','D',0),(34,2,53,'B','C',0),(35,2,54,'A','B',0),(36,2,55,'B','B',1),(37,2,56,'B','C',0),(38,2,57,'C','C',1),(39,2,58,'B','D',0),(40,2,59,'B','A',0);
/*!40000 ALTER TABLE `result_details` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-18 17:58:24
