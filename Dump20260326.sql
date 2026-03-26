CREATE DATABASE  IF NOT EXISTS `ride_sharing` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ride_sharing`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: ride_sharing
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `driver_profiles`
--

DROP TABLE IF EXISTS `driver_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `driver_profiles` (
  `driver_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `license_number` varchar(50) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT '0.00',
  `availability_status` enum('available','busy') DEFAULT 'available',
  PRIMARY KEY (`driver_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `driver_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `driver_profiles`
--

LOCK TABLES `driver_profiles` WRITE;
/*!40000 ALTER TABLE `driver_profiles` DISABLE KEYS */;
INSERT INTO `driver_profiles` VALUES (1,2,'LIC123',4.70,'available'),(2,4,'LIC456',5.00,'available'),(3,6,'LIC789',3.00,'busy'),(4,8,'LIC321',4.00,'available'),(5,10,'LIC654',3.90,'busy');
/*!40000 ALTER TABLE `driver_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `ride_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_method` enum('cash','card','wallet') DEFAULT NULL,
  `payment_status` enum('pending','completed') DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `payment_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  KEY `ride_id` (`ride_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`ride_id`) REFERENCES `rides` (`ride_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,250.00,'wallet','completed','TXN123','2026-03-26 04:19:09'),(2,2,350.00,'cash','completed','TXN456','2026-03-26 04:19:09'),(4,1,250.00,'cash','pending','TXN1','2026-03-26 09:18:36');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ratings`
--

DROP TABLE IF EXISTS `ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ratings` (
  `rating_id` int NOT NULL AUTO_INCREMENT,
  `ride_id` int DEFAULT NULL,
  `rider_id` int DEFAULT NULL,
  `driver_id` int DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `feedback` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`rating_id`),
  KEY `ride_id` (`ride_id`),
  CONSTRAINT `ratings_ibfk_1` FOREIGN KEY (`ride_id`) REFERENCES `rides` (`ride_id`),
  CONSTRAINT `ratings_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratings`
--

LOCK TABLES `ratings` WRITE;
/*!40000 ALTER TABLE `ratings` DISABLE KEYS */;
INSERT INTO `ratings` VALUES (1,1,1,1,5,'Excellent service!','2026-03-26 04:19:28'),(2,2,3,2,5,'Good service','2026-03-26 04:19:28'),(4,1,1,1,5,'Excellent','2026-03-26 09:18:36');
/*!40000 ALTER TABLE `ratings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rides`
--

DROP TABLE IF EXISTS `rides`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rides` (
  `ride_id` int NOT NULL AUTO_INCREMENT,
  `rider_id` int DEFAULT NULL,
  `driver_id` int DEFAULT NULL,
  `pickup_lat` decimal(10,7) DEFAULT NULL,
  `pickup_lng` decimal(10,7) DEFAULT NULL,
  `drop_lat` decimal(10,7) DEFAULT NULL,
  `drop_lng` decimal(10,7) DEFAULT NULL,
  `status` enum('requested','ongoing','completed','cancelled') DEFAULT NULL,
  `fare` decimal(10,2) DEFAULT NULL,
  `distance_km` decimal(5,2) DEFAULT NULL,
  `requested_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `completed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`ride_id`),
  KEY `idx_rides_rider` (`rider_id`),
  KEY `idx_rides_driver` (`driver_id`),
  CONSTRAINT `rides_ibfk_1` FOREIGN KEY (`rider_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `rides_ibfk_2` FOREIGN KEY (`driver_id`) REFERENCES `driver_profiles` (`driver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rides`
--

LOCK TABLES `rides` WRITE;
/*!40000 ALTER TABLE `rides` DISABLE KEYS */;
INSERT INTO `rides` VALUES (1,1,1,12.9716000,77.5946000,12.2958000,76.6394000,'ongoing',250.00,10.50,'2026-03-26 04:18:46','2026-03-26 09:18:36'),(2,3,2,13.0827000,80.2707000,12.9716000,77.5946000,'completed',300.00,15.00,'2026-03-26 04:18:46','2026-03-26 09:26:03'),(3,5,2,19.0760000,72.8777000,18.5204000,73.8567000,'requested',500.00,12.00,'2026-03-26 04:18:46',NULL),(4,1,NULL,12.9000000,77.5000000,12.8000000,77.6000000,'requested',200.00,10.00,'2026-03-26 09:18:36',NULL);
/*!40000 ALTER TABLE `rides` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `role` enum('rider','driver','admin') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=342 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'John Doe','john@example.com','pass123@','9998887777','rider','2026-03-26 04:17:39'),(2,'Alice Smith','alice@example.com','pass123!','2222222222','driver','2026-03-26 04:17:39'),(3,'Bob Lee','bob@example.com','pass123#','3333333333','driver','2026-03-26 04:17:39'),(4,'Charlie Kim','charlie@example.com','pass123$','4444444444','driver','2026-03-26 04:17:39'),(5,'David Roy','david@example.com','pass123#$','5555555555','rider','2026-03-26 04:17:39'),(6,'Emma Stone','emma@example.com','pass123&^','6666666666','driver','2026-03-26 04:17:39'),(7,'Frank Hall','frank@example.com','pass123*%','7777777777','rider','2026-03-26 04:17:39'),(8,'Grace Lee','grace@example.com','pass123!@','8888888888','driver','2026-03-26 04:17:39'),(9,'Henry Ford','henry@example.com','pass123@#','9999999999','rider','2026-03-26 04:17:39'),(10,'Ivy Chen','ivy@example.com','pass123$%','1010101010','driver','2026-03-26 04:17:39'),(171,'Aarav Sharma','aarav1@gmail.com','hash1','9876543201','rider','2026-03-26 08:44:27'),(172,'Vivaan Reddy','vivaan2@gmail.com','hash2','9876543202','driver','2026-03-26 08:44:27'),(173,'Aditya Verma','aditya3@gmail.com','hash3','9876543203','rider','2026-03-26 08:44:27'),(174,'Sai Kumar','sai4@gmail.com','hash4','9876543204','driver','2026-03-26 08:44:27'),(175,'Krishna Rao','krishna5@gmail.com','hash5','9876543205','admin','2026-03-26 08:44:27'),(176,'Arjun Singh','arjun6@gmail.com','hash6','9876543206','rider','2026-03-26 08:44:27'),(177,'Rahul Das','rahul7@gmail.com','hash7','9876543207','driver','2026-03-26 08:44:27'),(178,'Karthik R','karthik8@gmail.com','hash8','9876543208','rider','2026-03-26 08:44:27'),(179,'Manoj Kumar','manoj9@gmail.com','hash9','9876543209','driver','2026-03-26 08:44:27'),(180,'Ravi Teja','ravi10@gmail.com','hash10','9876543210','rider','2026-03-26 08:44:27'),(181,'Suresh Babu','suresh11@gmail.com','hash11','9876543211','driver','2026-03-26 08:44:27'),(182,'Mahesh Reddy','mahesh12@gmail.com','hash12','9876543212','rider','2026-03-26 08:44:27'),(183,'Naresh Yadav','naresh13@gmail.com','hash13','9876543213','driver','2026-03-26 08:44:27'),(184,'Pavan Kalyan','pavan14@gmail.com','hash14','9876543214','admin','2026-03-26 08:44:27'),(185,'Lokesh Kumar','lokesh15@gmail.com','hash15','9876543215','rider','2026-03-26 08:44:27'),(186,'Harish Kumar','harish16@gmail.com','hash16','9876543216','driver','2026-03-26 08:44:27'),(187,'Deepak Singh','deepak17@gmail.com','hash17','9876543217','rider','2026-03-26 08:44:27'),(188,'Anil Kumar','anil18@gmail.com','hash18','9876543218','driver','2026-03-26 08:44:27'),(189,'Vijay Kumar','vijay19@gmail.com','hash19','9876543219','rider','2026-03-26 08:44:27'),(190,'Rajesh Khanna','rajesh20@gmail.com','hash20','9876543220','driver','2026-03-26 08:44:27'),(191,'Surya Prakash','surya21@gmail.com','hash21','9876543221','rider','2026-03-26 08:44:27'),(192,'Gopal Krishna','gopal22@gmail.com','hash22','9876543222','driver','2026-03-26 08:44:27'),(193,'Vinay Kumar','vinay23@gmail.com','hash23','9876543223','rider','2026-03-26 08:44:27'),(194,'Teja Varma','teja24@gmail.com','hash24','9876543224','driver','2026-03-26 08:44:27'),(195,'Chandu Reddy','chandu25@gmail.com','hash25','9876543225','rider','2026-03-26 08:44:27'),(196,'Ajay Kumar','ajay26@gmail.com','hash26','9876543226','driver','2026-03-26 08:44:27'),(197,'Kiran Kumar','kiran27@gmail.com','hash27','9876543227','rider','2026-03-26 08:44:27'),(198,'Ramesh Kumar','ramesh28@gmail.com','hash28','9876543228','driver','2026-03-26 08:44:27'),(199,'Bharath Kumar','bharath29@gmail.com','hash29','9876543229','rider','2026-03-26 08:44:27'),(200,'Nikhil Reddy','nikhil30@gmail.com','hash30','9876543230','driver','2026-03-26 08:44:27'),(201,'Ashok Kumar','ashok31@gmail.com','hash31','9876543231','rider','2026-03-26 08:44:27'),(202,'Tarun Kumar','tarun32@gmail.com','hash32','9876543232','driver','2026-03-26 08:44:27'),(203,'Praveen Kumar','praveen33@gmail.com','hash33','9876543233','rider','2026-03-26 08:44:27'),(204,'Rohit Sharma','rohit34@gmail.com','hash34','9876543234','driver','2026-03-26 08:44:27'),(205,'Varun Kumar','varun35@gmail.com','hash35','9876543235','rider','2026-03-26 08:44:27'),(206,'Sunil Kumar','sunil36@gmail.com','hash36','9876543236','driver','2026-03-26 08:44:27'),(207,'Ganesh Kumar','ganesh37@gmail.com','hash37','9876543237','rider','2026-03-26 08:44:27'),(208,'Dinesh Kumar','dinesh38@gmail.com','hash38','9876543238','driver','2026-03-26 08:44:27'),(209,'Sandeep Kumar','sandeep39@gmail.com','hash39','9876543239','rider','2026-03-26 08:44:27'),(210,'Mohan Kumar','mohan40@gmail.com','hash40','9876543240','driver','2026-03-26 08:44:27'),(211,'Raghu Kumar','raghu41@gmail.com','hash41','9876543241','rider','2026-03-26 08:44:27'),(212,'Vamsi Krishna','vamsi42@gmail.com','hash42','9876543242','driver','2026-03-26 08:44:27'),(213,'Srinivas Rao','srinivas43@gmail.com','hash43','9876543243','rider','2026-03-26 08:44:27'),(214,'Jagadeesh Kumar','jagadeesh44@gmail.com','hash44','9876543244','driver','2026-03-26 08:44:27'),(215,'Kishore Kumar','kishore45@gmail.com','hash45','9876543245','rider','2026-03-26 08:44:27'),(216,'Murali Krishna','murali46@gmail.com','hash46','9876543246','driver','2026-03-26 08:44:27'),(217,'Raghav Reddy','raghav47@gmail.com','hash47','9876543247','rider','2026-03-26 08:44:27'),(218,'Santosh Kumar','santosh48@gmail.com','hash48','9876543248','driver','2026-03-26 08:44:27'),(219,'Naveen Kumar','naveen49@gmail.com','hash49','9876543249','rider','2026-03-26 08:44:27'),(220,'Uday Kumar','uday50@gmail.com','hash50','9876543250','driver','2026-03-26 08:44:27'),(221,'Harsha Vardhan','harsha51@gmail.com','hash51','9876543251','rider','2026-03-26 08:44:27'),(222,'Charan Teja','charan52@gmail.com','hash52','9876543252','driver','2026-03-26 08:44:27'),(223,'Sai Charan','saicharan53@gmail.com','hash53','9876543253','rider','2026-03-26 08:44:27'),(224,'Abhishek Kumar','abhishek54@gmail.com','hash54','9876543254','driver','2026-03-26 08:44:27'),(225,'Kunal Sharma','kunal55@gmail.com','hash55','9876543255','rider','2026-03-26 08:44:27'),(226,'Amit Kumar','amit56@gmail.com','hash56','9876543256','driver','2026-03-26 08:44:27'),(227,'Raj Kumar','raj57@gmail.com','hash57','9876543257','rider','2026-03-26 08:44:27'),(228,'Sumit Kumar','sumit58@gmail.com','hash58','9876543258','driver','2026-03-26 08:44:27'),(229,'Neeraj Kumar','neeraj59@gmail.com','hash59','9876543259','rider','2026-03-26 08:44:27'),(230,'Pankaj Kumar','pankaj60@gmail.com','hash60','9876543260','driver','2026-03-26 08:44:27'),(231,'Vikram Kumar','vikram61@gmail.com','hash61','9876543261','rider','2026-03-26 08:44:27'),(232,'Rajat Kumar','rajat62@gmail.com','hash62','9876543262','driver','2026-03-26 08:44:27'),(233,'Sahil Kumar','sahil63@gmail.com','hash63','9876543263','rider','2026-03-26 08:44:27'),(234,'Manish Kumar','manish64@gmail.com','hash64','9876543264','driver','2026-03-26 08:44:27'),(235,'Ankit Kumar','ankit65@gmail.com','hash65','9876543265','rider','2026-03-26 08:44:27'),(236,'Kapil Kumar','kapil66@gmail.com','hash66','9876543266','driver','2026-03-26 08:44:27'),(237,'Yogesh Kumar','yogesh67@gmail.com','hash67','9876543267','rider','2026-03-26 08:44:27'),(238,'Ritesh Kumar','ritesh68@gmail.com','hash68','9876543268','driver','2026-03-26 08:44:27'),(239,'Hemant Kumar','hemant69@gmail.com','hash69','9876543269','rider','2026-03-26 08:44:27'),(240,'Alok Kumar','alok70@gmail.com','hash70','9876543270','admin','2026-03-26 08:44:27'),(241,'User1','user1@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(242,'User2','user2@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(243,'User3','user3@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(244,'User4','user4@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(245,'User5','user5@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(246,'User6','user6@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(247,'User7','user7@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(248,'User8','user8@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(249,'User9','user9@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(250,'User10','user10@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(251,'User11','user11@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(252,'User12','user12@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(253,'User13','user13@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(254,'User14','user14@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(255,'User15','user15@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(256,'User16','user16@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(257,'User17','user17@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(258,'User18','user18@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(259,'User19','user19@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(260,'User20','user20@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(261,'User21','user21@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(262,'User22','user22@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(263,'User23','user23@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(264,'User24','user24@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(265,'User25','user25@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(266,'User26','user26@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(267,'User27','user27@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(268,'User28','user28@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(269,'User29','user29@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(270,'User30','user30@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(271,'User31','user31@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(272,'User32','user32@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(273,'User33','user33@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(274,'User34','user34@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(275,'User35','user35@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(276,'User36','user36@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(277,'User37','user37@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(278,'User38','user38@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(279,'User39','user39@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(280,'User40','user40@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(281,'User41','user41@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(282,'User42','user42@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(283,'User43','user43@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(284,'User44','user44@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(285,'User45','user45@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(286,'User46','user46@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(287,'User47','user47@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(288,'User48','user48@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(289,'User49','user49@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(290,'User50','user50@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(291,'User51','user51@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(292,'User52','user52@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(293,'User53','user53@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(294,'User54','user54@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(295,'User55','user55@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(296,'User56','user56@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(297,'User57','user57@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(298,'User58','user58@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(299,'User59','user59@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(300,'User60','user60@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(301,'User61','user61@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(302,'User62','user62@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(303,'User63','user63@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(304,'User64','user64@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(305,'User65','user65@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(306,'User66','user66@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(307,'User67','user67@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(308,'User68','user68@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(309,'User69','user69@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(310,'User70','user70@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(311,'User71','user71@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(312,'User72','user72@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(313,'User73','user73@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(314,'User74','user74@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(315,'User75','user75@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(316,'User76','user76@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(317,'User77','user77@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(318,'User78','user78@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(319,'User79','user79@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(320,'User80','user80@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(321,'User81','user81@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(322,'User82','user82@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(323,'User83','user83@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(324,'User84','user84@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(325,'User85','user85@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(326,'User86','user86@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(327,'User87','user87@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(328,'User88','user88@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(329,'User89','user89@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(330,'User90','user90@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(331,'User91','user91@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(332,'User92','user92@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(333,'User93','user93@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(334,'User94','user94@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(335,'User95','user95@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(336,'User96','user96@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(337,'User97','user97@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(338,'User98','user98@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(339,'User99','user99@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(340,'User100','user100@mail.com','pass','9999999999','rider','2026-03-26 08:46:56'),(341,'Test User','test@mail.com','pass123','9999999999','rider','2026-03-26 09:18:36');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicles`
--

DROP TABLE IF EXISTS `vehicles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicles` (
  `vehicle_id` int NOT NULL AUTO_INCREMENT,
  `driver_id` int DEFAULT NULL,
  `vehicle_type` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `plate_number` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`vehicle_id`),
  KEY `driver_id` (`driver_id`),
  CONSTRAINT `vehicles_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `driver_profiles` (`driver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicles`
--

LOCK TABLES `vehicles` WRITE;
/*!40000 ALTER TABLE `vehicles` DISABLE KEYS */;
INSERT INTO `vehicles` VALUES (1,1,'Car','Toyota Camry','NEW1234'),(2,2,'Car','Honda City','XYZ789'),(3,3,'Bike','Yamaha','BIKE001'),(4,2,'Car','Hyundai','CAR456');
/*!40000 ALTER TABLE `vehicles` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-26 22:16:37
