-- MySQL dump 10.13  Distrib 8.0.17, for Win64 (x86_64)
--
-- Host: localhost    Database: petitions_db
-- ------------------------------------------------------
-- Server version	8.0.17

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
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `Id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT,
  `ParentCategoryId` tinyint(3) unsigned DEFAULT NULL,
  `Name` varchar(50) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `fk_category_parent` (`ParentCategoryId`),
  CONSTRAINT `fk_category_parent` FOREIGN KEY (`ParentCategoryId`) REFERENCES `category` (`Id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,NULL,'Транспорт та дороги','Питання громадського транспорту та дорожньої інфраструктури'),(2,1,'Громадський транспорт','Маршрути, розклад та оновлення транспорту'),(3,NULL,'Благоустрій міста','Парки, сквери, освітлення та чистота');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `officialresponse`
--

DROP TABLE IF EXISTS `officialresponse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `officialresponse` (
  `Id` smallint(5) unsigned NOT NULL AUTO_INCREMENT,
  `PetitionId` smallint(5) unsigned NOT NULL,
  `AdminId` mediumint(8) unsigned NOT NULL,
  `AuthorityName` varchar(100) NOT NULL,
  `ResponseText` varchar(4000) NOT NULL,
  `ResponseDate` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `fk_response_petition` (`PetitionId`),
  KEY `fk_response_admin` (`AdminId`),
  CONSTRAINT `fk_response_admin` FOREIGN KEY (`AdminId`) REFERENCES `user` (`Id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_response_petition` FOREIGN KEY (`PetitionId`) REFERENCES `petition` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `officialresponse`
--

LOCK TABLES `officialresponse` WRITE;
/*!40000 ALTER TABLE `officialresponse` DISABLE KEYS */;
/*!40000 ALTER TABLE `officialresponse` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `officialresponse_AI` AFTER INSERT ON `officialresponse` FOR EACH ROW BEGIN
    DECLARE answered_status_id TINYINT UNSIGNED;
    SELECT `Id` INTO answered_status_id
    FROM `PetitionStatus`
    WHERE `Name` = 'Опубліковано відповідь'
    LIMIT 1;
    IF answered_status_id IS NOT NULL THEN
        UPDATE `Petition`
        SET `StatusId` = answered_status_id
        WHERE `Id` = NEW.`PetitionId`;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `officialresponse_AD` AFTER DELETE ON `officialresponse` FOR EACH ROW BEGIN
    DECLARE review_status_id TINYINT UNSIGNED;
    SELECT `Id` INTO review_status_id
    FROM `PetitionStatus`
    WHERE `Name` = 'На розгляді'
    LIMIT 1;
    IF review_status_id IS NOT NULL THEN
        UPDATE `Petition`
        SET `StatusId` = review_status_id
        WHERE `Id` = OLD.`PetitionId`;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `petition`
--

DROP TABLE IF EXISTS `petition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `petition` (
  `Id` smallint(5) unsigned NOT NULL AUTO_INCREMENT,
  `UserId` mediumint(8) unsigned NOT NULL,
  `StatusId` tinyint(3) unsigned NOT NULL,
  `SettingId` tinyint(3) unsigned NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Content` varchar(4000) NOT NULL,
  `CreatedAt` datetime NOT NULL,
  `EndDate` datetime NOT NULL,
  `VotesCount` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`),
  KEY `fk_petition_user` (`UserId`),
  KEY `fk_petition_status` (`StatusId`),
  KEY `fk_petition_setting` (`SettingId`),
  KEY `idx_petition_title` (`Title`) USING BTREE,
  KEY `petition_duration_ix` (`CreatedAt`,`EndDate`) USING BTREE,
  CONSTRAINT `fk_petition_setting` FOREIGN KEY (`SettingId`) REFERENCES `systemsetting` (`Id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_petition_status` FOREIGN KEY (`StatusId`) REFERENCES `petitionstatus` (`Id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_petition_user` FOREIGN KEY (`UserId`) REFERENCES `user` (`Id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `petition`
--

LOCK TABLES `petition` WRITE;
/*!40000 ALTER TABLE `petition` DISABLE KEYS */;
INSERT INTO `petition` VALUES (1,2,1,1,'Встановлення додаткового освітлення у центральному парку','Просимо встановити LED-ліхтарі вздовж головних алей парку.','2026-10-01 10:00:00','2026-12-30 10:00:00',3),(2,3,2,1,'Запуск нового тролейбусного маршруту до спального району','Необхідно покращити транспортне сполучення у години пік.','2026-09-01 12:00:00','2026-11-30 12:00:00',2);
/*!40000 ALTER TABLE `petition` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `petition_BI` BEFORE INSERT ON `petition` FOR EACH ROW BEGIN
    DECLARE dur_days SMALLINT UNSIGNED;
    SELECT `DurationDays` INTO dur_days
    FROM `SystemSetting`
    WHERE `Id` = NEW.`SettingId`;
    SET NEW.`EndDate` = DATE_ADD(NEW.`CreatedAt`, INTERVAL dur_days DAY);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `petition_BU` BEFORE UPDATE ON `petition` FOR EACH ROW BEGIN
    DECLARE dur_days SMALLINT UNSIGNED;
    SELECT `DurationDays` INTO dur_days
    FROM `SystemSetting`
    WHERE `Id` = NEW.`SettingId`;
    SET NEW.`EndDate` = DATE_ADD(NEW.`CreatedAt`, INTERVAL dur_days DAY);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `petition_log`
--

DROP TABLE IF EXISTS `petition_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `petition_log` (
  `Petition_Log_Id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PetitionId` smallint(5) unsigned NOT NULL,
  `StatusId` tinyint(3) unsigned NOT NULL,
  `VotesCount` int(10) unsigned NOT NULL,
  `ModifiedTime` datetime NOT NULL,
  `ModifierId` mediumint(8) unsigned DEFAULT NULL,
  PRIMARY KEY (`Petition_Log_Id`),
  KEY `fk_Petition_Log_Petition` (`PetitionId`),
  CONSTRAINT `fk_Petition_Log_Petition` FOREIGN KEY (`PetitionId`) REFERENCES `petition` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `petition_log`
--

LOCK TABLES `petition_log` WRITE;
/*!40000 ALTER TABLE `petition_log` DISABLE KEYS */;
INSERT INTO `petition_log` VALUES (1,1,1,3,'2026-12-07 12:14:15',1);
/*!40000 ALTER TABLE `petition_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `petition_view`
--

DROP TABLE IF EXISTS `petition_view`;
/*!50001 DROP VIEW IF EXISTS `petition_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `petition_view` AS SELECT 
 1 AS `PetitionId`,
 1 AS `Title`,
 1 AS `AuthorSurname`,
 1 AS `AuthorName`,
 1 AS `AuthorEmail`,
 1 AS `CategoryName`,
 1 AS `StatusName`,
 1 AS `VotesCount`,
 1 AS `RequiredVotes`,
 1 AS `CreatedAt`,
 1 AS `EndDate`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `petitioncategory`
--

DROP TABLE IF EXISTS `petitioncategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `petitioncategory` (
  `PetitionId` smallint(5) unsigned NOT NULL,
  `CategoryId` tinyint(3) unsigned NOT NULL,
  PRIMARY KEY (`PetitionId`,`CategoryId`),
  KEY `fk_pc_category` (`CategoryId`),
  CONSTRAINT `fk_pc_category` FOREIGN KEY (`CategoryId`) REFERENCES `category` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pc_petition` FOREIGN KEY (`PetitionId`) REFERENCES `petition` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `petitioncategory`
--

LOCK TABLES `petitioncategory` WRITE;
/*!40000 ALTER TABLE `petitioncategory` DISABLE KEYS */;
INSERT INTO `petitioncategory` VALUES (2,2),(1,3);
/*!40000 ALTER TABLE `petitioncategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `petitionstatus`
--

DROP TABLE IF EXISTS `petitionstatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `petitionstatus` (
  `Id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `petitionstatus`
--

LOCK TABLES `petitionstatus` WRITE;
/*!40000 ALTER TABLE `petitionstatus` DISABLE KEYS */;
INSERT INTO `petitionstatus` VALUES (1,'Триває збір підписів','Петиція відкрита для голосування громадян'),(2,'На розгляді','Петиція набрала необхідну кількість голосів та передана до міської ради'),(3,'Опубліковано відповідь','Орган міського управління надав офіційну відповідь');
/*!40000 ALTER TABLE `petitionstatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemsetting`
--

DROP TABLE IF EXISTS `systemsetting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `systemsetting` (
  `Id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT,
  `AdminId` mediumint(8) unsigned NOT NULL,
  `RequiredVotes` int(10) unsigned NOT NULL,
  `DurationDays` smallint(5) unsigned NOT NULL,
  `UpdatedAt` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `fk_setting_admin` (`AdminId`),
  CONSTRAINT `fk_setting_admin` FOREIGN KEY (`AdminId`) REFERENCES `user` (`Id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemsetting`
--

LOCK TABLES `systemsetting` WRITE;
/*!40000 ALTER TABLE `systemsetting` DISABLE KEYS */;
INSERT INTO `systemsetting` VALUES (1,1,1000,90,'2026-01-15 10:00:00');
/*!40000 ALTER TABLE `systemsetting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `Id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(30) NOT NULL,
  `Surname` varchar(30) NOT NULL,
  `Email` varchar(50) NOT NULL,
  `PhoneNumber` varchar(100) DEFAULT NULL,
  `Role` varchar(20) NOT NULL,
  `RegistrationDate` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `email_ix` (`Email`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Олександр','Коваленко','kovalenko@gmail.com','+380951112233','Admin','2026-01-10 09:00:00'),(2,'Марія','Шевченко','shevchenko@gmail.com','+380672223344','User','2026-02-14 11:30:00'),(3,'Дмитро','Бондаренко','bondarenko@gmail.com','+380933334455','User','2026-03-05 14:15:00'),(4,'Анна','Ткаченко','tkachenko@gmail.com','+380504445566','User','2026-03-20 16:45:00');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vote`
--

DROP TABLE IF EXISTS `vote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vote` (
  `Id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PetitionId` smallint(5) unsigned NOT NULL,
  `UserId` mediumint(8) unsigned NOT NULL,
  `VoteDate` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `vote_unique_user_petition_ix` (`PetitionId`,`UserId`) USING BTREE,
  KEY `fk_vote_user` (`UserId`),
  CONSTRAINT `fk_vote_petition` FOREIGN KEY (`PetitionId`) REFERENCES `petition` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_vote_user` FOREIGN KEY (`UserId`) REFERENCES `user` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vote`
--

LOCK TABLES `vote` WRITE;
/*!40000 ALTER TABLE `vote` DISABLE KEYS */;
INSERT INTO `vote` VALUES (1,1,2,'2026-10-01 10:05:00'),(2,1,3,'2026-10-02 14:20:00'),(3,1,4,'2026-10-03 18:10:00'),(4,2,3,'2026-09-01 12:10:00'),(5,2,4,'2026-09-02 09:40:00');
/*!40000 ALTER TABLE `vote` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `vote_BI` BEFORE INSERT ON `vote` FOR EACH ROW BEGIN
    DECLARE petition_end_date DATETIME;
    SELECT `EndDate` INTO petition_end_date
    FROM `Petition`
    WHERE `Id` = NEW.`PetitionId`;
    IF NEW.`VoteDate` > petition_end_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Термін збору підписів для цієї петиції вже завершився';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `vote_AI` AFTER INSERT ON `vote` FOR EACH ROW BEGIN
    DECLARE total_votes INT UNSIGNED;
    SELECT COUNT(`Id`) INTO total_votes
    FROM `Vote`
    WHERE `PetitionId` = NEW.`PetitionId`;
    UPDATE `Petition`
    SET `VotesCount` = total_votes
    WHERE `Id` = NEW.`PetitionId`;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `vote_AU` AFTER UPDATE ON `vote` FOR EACH ROW BEGIN
    DECLARE new_votes INT UNSIGNED;
    DECLARE old_votes INT UNSIGNED;
    SELECT COUNT(`Id`) INTO new_votes
    FROM `Vote`
    WHERE `PetitionId` = NEW.`PetitionId`;
    UPDATE `Petition`
    SET `VotesCount` = new_votes
    WHERE `Id` = NEW.`PetitionId`;
    IF OLD.`PetitionId` <> NEW.`PetitionId` THEN
        SELECT COUNT(`Id`) INTO old_votes
        FROM `Vote`
        WHERE `PetitionId` = OLD.`PetitionId`;
        UPDATE `Petition`
        SET `VotesCount` = old_votes
        WHERE `Id` = OLD.`PetitionId`;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `vote_AD` AFTER DELETE ON `vote` FOR EACH ROW BEGIN
    DECLARE total_votes INT UNSIGNED;
    SELECT COUNT(`Id`) INTO total_votes
    FROM `Vote`
    WHERE `PetitionId` = OLD.`PetitionId`;
    UPDATE `Petition`
    SET `VotesCount` = total_votes
    WHERE `Id` = OLD.`PetitionId`;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `vote_pt`
--

DROP TABLE IF EXISTS `vote_pt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vote_pt` (
  `Id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PetitionId` smallint(5) unsigned NOT NULL,
  `UserId` mediumint(8) unsigned NOT NULL,
  `VoteDate` datetime NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
/*!50100 PARTITION BY RANGE (`Id`)
(PARTITION p0 VALUES LESS THAN (150000) ENGINE = InnoDB,
 PARTITION p1 VALUES LESS THAN (300000) ENGINE = InnoDB,
 PARTITION p2 VALUES LESS THAN (500001) ENGINE = InnoDB,
 PARTITION p3 VALUES LESS THAN MAXVALUE ENGINE = InnoDB) */;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vote_pt`
--

LOCK TABLES `vote_pt` WRITE;
/*!40000 ALTER TABLE `vote_pt` DISABLE KEYS */;
INSERT INTO `vote_pt` VALUES (1,1,2,'2026-10-01 10:05:00'),(2,1,3,'2026-10-02 14:20:00'),(3,1,4,'2026-10-03 18:10:00'),(4,2,3,'2026-09-01 12:10:00'),(5,2,4,'2026-09-02 09:40:00');
/*!40000 ALTER TABLE `vote_pt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'petitions_db'
--
/*!50003 DROP FUNCTION IF EXISTS `Get_Petition_Progress` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `Get_Petition_Progress`(p_PetitionId SMALLINT UNSIGNED) RETURNS decimal(5,2)
    READS SQL DATA
BEGIN
    DECLARE v_votes INT UNSIGNED;
    DECLARE v_required INT UNSIGNED;

    SELECT `Petition`.`VotesCount`, `SystemSetting`.`RequiredVotes`
    INTO v_votes, v_required
    FROM `Petition`
    INNER JOIN `SystemSetting` ON `Petition`.`SettingId` = `SystemSetting`.`Id`
    WHERE `Petition`.`Id` = p_PetitionId;

    IF v_required IS NULL OR v_required = 0 THEN
        RETURN 0.00;
    END IF;

    IF v_votes >= v_required THEN
        RETURN 100.00;
    END IF;

    RETURN ROUND((v_votes / v_required) * 100, 2);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Get_Petitions_By_Status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `Get_Petitions_By_Status`(
    IN p_StatusName VARCHAR(50) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci
)
BEGIN
    SELECT
        `Petition`.`Id`,
        `Petition`.`Title`,
        CONCAT(`User`.`Surname`, ' ', `User`.`Name`) AS Author,
        `Petition`.`VotesCount`,
        `SystemSetting`.`RequiredVotes`,
        `Petition`.`CreatedAt`,
        `Petition`.`EndDate`
    FROM `Petition`
    INNER JOIN `User` ON `Petition`.`UserId` = `User`.`Id`
    INNER JOIN `PetitionStatus` ON `Petition`.`StatusId` = `PetitionStatus`.`Id`
    INNER JOIN `SystemSetting` ON `Petition`.`SettingId` = `SystemSetting`.`Id`
    WHERE `PetitionStatus`.`Name` = p_StatusName;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Insert_Petition_Log` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `Insert_Petition_Log`(
    IN p_PetitionId SMALLINT UNSIGNED,
    IN p_ModifierId MEDIUMINT UNSIGNED
)
BEGIN
    DECLARE v_StatusId TINYINT UNSIGNED;
    DECLARE v_VotesCount INT UNSIGNED;

    SELECT `StatusId`, `VotesCount`
    INTO v_StatusId, v_VotesCount
    FROM `Petition`
    WHERE `Id` = p_PetitionId;

    INSERT INTO `Petition_log` (`PetitionId`, `StatusId`, `VotesCount`, `ModifiedTime`, `ModifierId`)
    VALUES (p_PetitionId, v_StatusId, v_VotesCount, NOW(), p_ModifierId);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `phone_decrypt` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `phone_decrypt`(IN `enc_key` VARCHAR(50))
BEGIN
    UPDATE `User`
    SET `PhoneNumber` = CAST(AES_DECRYPT(UNHEX(`PhoneNumber`), `enc_key`) AS CHAR)
    WHERE `Id` > 0;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `phone_encrypt` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `phone_encrypt`(IN `enc_key` VARCHAR(50))
BEGIN
    UPDATE `User`
    SET `PhoneNumber` = HEX(AES_ENCRYPT(`PhoneNumber`, `enc_key`))
    WHERE `Id` > 0;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `petition_view`
--

/*!50001 DROP VIEW IF EXISTS `petition_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `petition_view` AS select `petition`.`Id` AS `PetitionId`,`petition`.`Title` AS `Title`,`user`.`Surname` AS `AuthorSurname`,`user`.`Name` AS `AuthorName`,`user`.`Email` AS `AuthorEmail`,`category`.`Name` AS `CategoryName`,`petitionstatus`.`Name` AS `StatusName`,`petition`.`VotesCount` AS `VotesCount`,`systemsetting`.`RequiredVotes` AS `RequiredVotes`,`petition`.`CreatedAt` AS `CreatedAt`,`petition`.`EndDate` AS `EndDate` from (((((`petition` join `user` on((`petition`.`UserId` = `user`.`Id`))) join `petitionstatus` on((`petition`.`StatusId` = `petitionstatus`.`Id`))) join `systemsetting` on((`petition`.`SettingId` = `systemsetting`.`Id`))) join `petitioncategory` on((`petition`.`Id` = `petitioncategory`.`PetitionId`))) join `category` on((`petitioncategory`.`CategoryId` = `category`.`Id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21 23:00:01
