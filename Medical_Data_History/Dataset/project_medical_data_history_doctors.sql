-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 18.136.157.135    Database: project_medical_data_history
-- ------------------------------------------------------
-- Server version	5.7.43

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
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int(11) NOT NULL,
  `first_name` varchar(130) DEFAULT NULL,
  `last_name` varchar(130) DEFAULT NULL,
  `specialty` varchar(125) DEFAULT NULL,
  PRIMARY KEY (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Claude','Walls','Internist'),(2,'Joshua','Green','Cardiologist'),(3,'Miriam','Tregre','General Surgeon'),(4,'James','Russo','Obstetrician/Gynecologist'),(5,'Scott','Hill','Gastroenterologist'),(6,'Tasha','Phillips','Psychiatrist'),(7,'Hazel','Patterson','Oncologist'),(8,'Mickey','Duval','Pediatrician'),(9,'Jon','Nelson','Neurologist'),(10,'Monica','Singleton','Orthopaedic Surgeon'),(11,'Douglas','Brooks','Respirologist'),(12,'Flora','Moore','Cardiovascular Surgeon'),(13,'Angelica','Noe','Nuclear Medicine'),(14,'Tyrone','Smart','Gerontologist'),(15,'Marie','Brinkman','Urologist'),(16,'Irene','Brooks','Gastroenterologist'),(17,'Mary','Walker','Nuclear Medicine'),(18,'Bobbi','Estrada','Gerontologist'),(19,'Stephanie','Cohen','Oncologist'),(20,'Ralph','Wilson','General Surgeon'),(21,'Lisa','Cuddy','Obstetrician/Gynecologist'),(22,'Simon','Santiago','Cardiologist'),(23,'Heather','Beck','Pediatrician'),(24,'Jenny','Pulaski','Neurologist'),(25,'Jeanette','Sites','Psychiatrist'),(26,'Larry','Miller','Cardiovascular Surgeon'),(27,'Donna','Greenwood','Respirologist');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-08 10:48:49
