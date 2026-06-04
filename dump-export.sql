CREATE DATABASE  IF NOT EXISTS `georisk` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `georisk`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: georisk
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
-- Table structure for table `animal`
--

DROP TABLE IF EXISTS `animal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `animal` (
  `animal_id` int NOT NULL,
  `species` varchar(50) NOT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `health_status` varchar(50) DEFAULT NULL,
  `tag_id` varchar(30) DEFAULT NULL,
  `previous_location` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`animal_id`),
  UNIQUE KEY `tag_id` (`tag_id`),
  CONSTRAINT `animal_chk_1` CHECK ((`gender` in (_utf8mb4'Male',_utf8mb4'Female',_utf8mb4'Unknown')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal`
--

LOCK TABLES `animal` WRITE;
/*!40000 ALTER TABLE `animal` DISABLE KEYS */;
INSERT INTO `animal` VALUES (1,'Tiger',8,'Male','Healthy','T001','Zone A'),(2,'Elephant',25,'Female','Injured','E002','Zone B'),(3,'Leopard',6,'Male','Healthy','L003','Zone C'),(4,'Tiger',10,'Female','Critical','T004','Zone D'),(5,'Deer',4,'Female','Healthy','D005','Zone E'),(6,'Tiger',7,'Male','Healthy','T006','Zone F'),(7,'Elephant',30,'Male','Healthy','E007','Zone G'),(8,'Leopard',5,'Female','Injured','L008','Zone H'),(9,'Deer',3,'Male','Healthy','D009','Zone I'),(10,'Tiger',9,'Male','Injured','T010','Zone J'),(11,'Elephant',40,'Female','Healthy','E011','Zone K'),(12,'Leopard',4,'Male','Healthy','L012','Zone L'),(13,'Tiger',6,'Female','Healthy','T013','Zone M'),(14,'Deer',2,'Female','Critical','D014','Zone N'),(15,'Elephant',28,'Male','Healthy','E015','Zone O'),(16,'Leopard',7,'Female','Injured','L016','Zone P'),(17,'Tiger',11,'Male','Healthy','T017','Zone Q'),(18,'Deer',5,'Male','Healthy','D018','Zone R'),(19,'Elephant',35,'Female','Critical','E019','Zone S'),(20,'Leopard',6,'Male','Healthy','L020','Zone T'),(21,'Tiger',8,'Male','Healthy','T021','Zone U'),(22,'Elephant',32,'Female','Healthy','E022','Zone V'),(23,'Leopard',5,'Male','Injured','L023','Zone W'),(24,'Deer',4,'Female','Healthy','D024','Zone X'),(25,'Tiger',9,'Male','Critical','T025','Zone Y');
/*!40000 ALTER TABLE `animal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `animal_incident`
--

DROP TABLE IF EXISTS `animal_incident`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `animal_incident` (
  `animal_id` int NOT NULL,
  `incident_id` int NOT NULL,
  PRIMARY KEY (`animal_id`,`incident_id`),
  KEY `incident_id` (`incident_id`),
  CONSTRAINT `animal_incident_ibfk_1` FOREIGN KEY (`animal_id`) REFERENCES `animal` (`animal_id`),
  CONSTRAINT `animal_incident_ibfk_2` FOREIGN KEY (`incident_id`) REFERENCES `wildlife_incident` (`incident_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal_incident`
--

LOCK TABLES `animal_incident` WRITE;
/*!40000 ALTER TABLE `animal_incident` DISABLE KEYS */;
INSERT INTO `animal_incident` VALUES (1,1),(21,1),(2,2),(22,2),(3,3),(23,3),(4,4),(24,4),(5,5),(25,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20);
/*!40000 ALTER TABLE `animal_incident` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `environmental_factors`
--

DROP TABLE IF EXISTS `environmental_factors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `environmental_factors` (
  `factor_id` int NOT NULL,
  `temp` decimal(5,2) DEFAULT NULL,
  `rainfall` decimal(6,2) DEFAULT NULL,
  `vegetation_index` decimal(4,3) DEFAULT NULL,
  `water_source_distance` decimal(7,2) DEFAULT NULL,
  `latitude` decimal(9,6) DEFAULT NULL,
  `longitude` decimal(9,6) DEFAULT NULL,
  `incident_date` date DEFAULT NULL,
  PRIMARY KEY (`factor_id`),
  CONSTRAINT `environmental_factors_chk_1` CHECK ((`latitude` between -(90) and 90)),
  CONSTRAINT `environmental_factors_chk_2` CHECK ((`longitude` between -(180) and 180))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `environmental_factors`
--

LOCK TABLES `environmental_factors` WRITE;
/*!40000 ALTER TABLE `environmental_factors` DISABLE KEYS */;
INSERT INTO `environmental_factors` VALUES (1,32.50,120.50,0.456,2.30,27.120000,76.120000,'2024-04-10'),(2,30.20,98.40,0.389,1.80,27.220000,76.220000,'2024-04-11'),(3,28.70,150.20,0.512,3.10,27.320000,76.320000,'2024-04-12'),(4,35.10,80.30,0.298,0.90,27.420000,76.420000,'2024-04-13'),(5,33.00,110.00,0.420,2.00,27.520000,76.520000,'2024-04-14'),(6,31.20,105.00,0.400,2.10,27.600000,76.600000,'2024-04-15'),(7,29.80,115.30,0.450,2.50,27.610000,76.610000,'2024-04-16'),(8,34.50,90.20,0.310,1.20,27.620000,76.620000,'2024-04-17'),(9,33.30,130.40,0.500,3.00,27.720000,76.720000,'2024-04-18'),(10,32.10,100.10,0.390,2.00,27.820000,76.820000,'2024-04-19'),(11,30.00,110.00,0.420,2.20,27.920000,76.920000,'2024-04-20'),(12,28.50,140.00,0.510,3.20,28.020000,77.020000,'2024-04-21'),(13,35.00,85.00,0.300,1.00,28.120000,77.120000,'2024-04-22'),(14,33.70,120.00,0.460,2.60,28.220000,77.220000,'2024-04-23'),(15,31.90,95.00,0.380,1.90,28.320000,77.320000,'2024-04-24'),(16,32.00,100.00,0.400,2.00,28.420000,77.420000,'2024-04-25'),(17,30.50,110.00,0.420,2.20,28.520000,77.520000,'2024-04-26'),(18,29.00,130.00,0.480,2.80,28.620000,77.620000,'2024-04-27'),(19,34.00,90.00,0.310,1.10,28.720000,77.720000,'2024-04-28'),(20,33.20,120.00,0.460,2.50,28.820000,77.820000,'2024-04-29');
/*!40000 ALTER TABLE `environmental_factors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `human_settlement`
--

DROP TABLE IF EXISTS `human_settlement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `human_settlement` (
  `settlement_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) DEFAULT NULL,
  `latitude` decimal(9,6) DEFAULT NULL,
  `longitude` decimal(9,6) DEFAULT NULL,
  `population` int DEFAULT NULL,
  PRIMARY KEY (`settlement_id`),
  CONSTRAINT `human_settlement_chk_1` CHECK ((`population` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `human_settlement`
--

LOCK TABLES `human_settlement` WRITE;
/*!40000 ALTER TABLE `human_settlement` DISABLE KEYS */;
INSERT INTO `human_settlement` VALUES (1,'Village A','Rural',27.123456,76.123456,1200),(2,'Village B','Rural',27.223456,76.223456,900),(3,'Resort X','Urban',27.323456,76.323456,300),(4,'Town Y','Urban',27.423456,76.423456,2000),(5,'Village C','Rural',27.523456,76.523456,800),(6,'Village D','Rural',27.623456,76.623456,700),(7,'Village E','Rural',27.723456,76.723456,600),(8,'Town Z','Urban',27.823456,76.823456,2500),(9,'Resort Y','Urban',27.923456,76.923456,400),(10,'Village F','Rural',28.023456,77.023456,1000),(11,'Village G','Rural',28.123456,77.123456,850),(12,'Town W','Urban',28.223456,77.223456,3000),(13,'Resort Z','Urban',28.323456,77.323456,350),(14,'Village H','Rural',28.423456,77.423456,950),(15,'Village I','Rural',28.523456,77.523456,780),(16,'Village J','Rural',28.623456,77.623456,650),(17,'Village K','Rural',28.723456,77.723456,720),(18,'Town V','Urban',28.823456,77.823456,2800),(19,'Resort A','Urban',28.923456,77.923456,450),(20,'Village L','Rural',29.023456,78.023456,900);
/*!40000 ALTER TABLE `human_settlement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescueaction`
--

DROP TABLE IF EXISTS `rescueaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rescueaction` (
  `action_id` int NOT NULL,
  `incident_id` int NOT NULL,
  `team_type` varchar(50) DEFAULT NULL,
  `response_time` int DEFAULT NULL,
  `outcome` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`action_id`,`incident_id`),
  KEY `incident_id` (`incident_id`),
  CONSTRAINT `rescueaction_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `wildlife_incident` (`incident_id`) ON DELETE CASCADE,
  CONSTRAINT `rescueaction_chk_1` CHECK ((`response_time` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescueaction`
--

LOCK TABLES `rescueaction` WRITE;
/*!40000 ALTER TABLE `rescueaction` DISABLE KEYS */;
INSERT INTO `rescueaction` VALUES (1,1,'Forest Team',30,'Successful'),(2,2,'Local Team',20,'Resolved'),(3,3,'Forest Team',45,'Critical'),(4,4,'Local Team',25,'Resolved'),(5,5,'Forest Team',35,'Successful'),(6,6,'Local Team',15,'Resolved'),(7,7,'Forest Team',40,'Successful'),(8,8,'Forest Team',50,'Critical'),(9,9,'Forest Team',30,'Successful'),(10,10,'Local Team',20,'Resolved'),(11,11,'Forest Team',50,'Critical'),(12,12,'Local Team',25,'Resolved'),(13,13,'Forest Team',35,'Successful'),(14,14,'Local Team',30,'Resolved'),(15,15,'Forest Team',60,'Critical'),(16,16,'Local Team',20,'Resolved'),(17,17,'Forest Team',40,'Successful'),(18,18,'Local Team',15,'Resolved'),(19,19,'Forest Team',55,'Critical'),(20,20,'Forest Team',45,'Successful'),(21,21,'Forest Team',35,'Successful'),(22,22,'Local Team',20,'Resolved'),(23,23,'Forest Team',50,'Critical'),(24,24,'Local Team',25,'Resolved'),(25,25,'Forest Team',40,'Successful');
/*!40000 ALTER TABLE `rescueaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wildlife_incident`
--

DROP TABLE IF EXISTS `wildlife_incident`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wildlife_incident` (
  `incident_id` int NOT NULL,
  `incident_date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `latitude` decimal(9,6) DEFAULT NULL,
  `longitude` decimal(9,6) DEFAULT NULL,
  `human_casualties` int DEFAULT '0',
  `property_damage` decimal(10,2) DEFAULT NULL,
  `severity_level` varchar(20) DEFAULT NULL,
  `risk_level` varchar(20) DEFAULT NULL,
  `conflict_type` varchar(50) DEFAULT NULL,
  `settlement_id` int DEFAULT NULL,
  `factor_id` int DEFAULT NULL,
  PRIMARY KEY (`incident_id`),
  KEY `settlement_id` (`settlement_id`),
  KEY `factor_id` (`factor_id`),
  CONSTRAINT `wildlife_incident_ibfk_1` FOREIGN KEY (`settlement_id`) REFERENCES `human_settlement` (`settlement_id`),
  CONSTRAINT `wildlife_incident_ibfk_2` FOREIGN KEY (`factor_id`) REFERENCES `environmental_factors` (`factor_id`),
  CONSTRAINT `wildlife_incident_chk_1` CHECK ((`human_casualties` >= 0)),
  CONSTRAINT `wildlife_incident_chk_2` CHECK ((`property_damage` >= 0)),
  CONSTRAINT `wildlife_incident_chk_3` CHECK ((`severity_level` in (_utf8mb4'Low',_utf8mb4'Medium',_utf8mb4'High'))),
  CONSTRAINT `wildlife_incident_chk_4` CHECK ((`risk_level` in (_utf8mb4'Low',_utf8mb4'Medium',_utf8mb4'High')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wildlife_incident`
--

LOCK TABLES `wildlife_incident` WRITE;
/*!40000 ALTER TABLE `wildlife_incident` DISABLE KEYS */;
INSERT INTO `wildlife_incident` VALUES (1,'2024-04-10','10:30:00',27.120000,76.120000,1,5000.00,'High','High','Attack',1,1),(2,'2024-04-11','12:15:00',27.220000,76.220000,0,2000.00,'Medium','Medium','Sighting',2,2),(3,'2024-04-12','15:45:00',27.320000,76.320000,2,8000.00,'High','High','Attack',3,3),(4,'2024-04-13','18:00:00',27.420000,76.420000,0,1500.00,'Low','Low','Crop Damage',4,4),(5,'2024-04-14','20:20:00',27.520000,76.520000,1,3000.00,'Medium','Medium','Property Damage',5,5),(6,'2024-04-15','09:10:00',27.600000,76.600000,0,1000.00,'Low','Low','Sighting',1,1),(7,'2024-04-16','14:25:00',27.610000,76.610000,1,4000.00,'Medium','Medium','Attack',2,2),(8,'2024-04-17','19:40:00',27.620000,76.620000,2,9000.00,'High','High','Attack',3,3),(9,'2024-04-18','11:00:00',27.720000,76.720000,1,4500.00,'Medium','Medium','Attack',6,6),(10,'2024-04-19','13:30:00',27.820000,76.820000,0,1200.00,'Low','Low','Sighting',7,7),(11,'2024-04-20','16:45:00',27.920000,76.920000,2,7000.00,'High','High','Attack',8,8),(12,'2024-04-21','19:10:00',28.020000,77.020000,1,3500.00,'Medium','Medium','Crop Damage',9,9),(13,'2024-04-22','21:00:00',28.120000,77.120000,0,900.00,'Low','Low','Sighting',10,10),(14,'2024-04-23','10:20:00',28.220000,77.220000,1,4200.00,'Medium','Medium','Attack',11,11),(15,'2024-04-24','14:00:00',28.320000,77.320000,2,9500.00,'High','High','Attack',12,12),(16,'2024-04-25','17:30:00',28.420000,77.420000,0,2000.00,'Low','Low','Property Damage',13,13),(17,'2024-04-26','20:10:00',28.520000,77.520000,1,3000.00,'Medium','Medium','Attack',14,14),(18,'2024-04-27','09:50:00',27.650000,76.650000,0,800.00,'Low','Low','Sighting',15,15),(19,'2024-04-28','12:40:00',27.660000,76.660000,2,10000.00,'High','High','Attack',1,1),(20,'2024-04-29','18:25:00',27.670000,76.670000,1,5000.00,'Medium','Medium','Attack',2,2),(21,'2024-04-30','10:00:00',28.420000,77.420000,1,4000.00,'Medium','Medium','Attack',16,16),(22,'2024-05-01','12:30:00',28.520000,77.520000,0,1500.00,'Low','Low','Sighting',17,17),(23,'2024-05-02','15:00:00',28.620000,77.620000,2,8500.00,'High','High','Attack',18,18),(24,'2024-05-03','18:20:00',28.720000,77.720000,1,3000.00,'Medium','Medium','Crop Damage',19,19),(25,'2024-05-04','20:45:00',28.820000,77.820000,0,1000.00,'Low','Low','Sighting',20,20);
/*!40000 ALTER TABLE `wildlife_incident` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-20 10:59:22
