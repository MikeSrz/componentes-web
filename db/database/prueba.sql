-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: almacen
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id_cat` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`id_cat`),
  UNIQUE KEY `UQ_CATNAME` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (112,'CAT1'),(113,'CAT2'),(114,'CAT3'),(115,'CAT4'),(2,'complementos'),(117,'deportes'),(3,'herramientas'),(7,'jardinería'),(111,'otros');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` int NOT NULL,
  `dni` varchar(9) NOT NULL,
  `nombre` varchar(20) DEFAULT NULL,
  `apellido1` varchar(40) DEFAULT NULL,
  `direccion` varchar(50) DEFAULT NULL,
  `tlf` varchar(9) DEFAULT NULL,
  `precio` float DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dni` (`dni`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'44332211F','Paco','Palmas',NULL,NULL,NULL),(2,'34332211F','Pepi','Tacones',NULL,NULL,NULL),(3,'45783211F','Loli','Castañuelas',NULL,NULL,NULL),(4,'5783251B','Lola','Faralai',NULL,NULL,NULL),(111,'11111111C','Maria','Bolinguinis',NULL,NULL,NULL),(777,'11111111B','mario','maranadonex',NULL,NULL,NULL),(888,'11111111A','Marcelo','Mariconez',NULL,NULL,NULL);
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compras`
--

DROP TABLE IF EXISTS `compras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compras` (
  `id_fk` int NOT NULL,
  `cod_fk` int NOT NULL,
  `fecha` timestamp NOT NULL,
  `precio` float DEFAULT NULL,
  `Cantidad` int DEFAULT NULL,
  `reacon_fk` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id_fk`,`cod_fk`,`fecha`),
  KEY `FK_PROD` (`cod_fk`,`reacon_fk`),
  CONSTRAINT `FK_comp_cli` FOREIGN KEY (`id_fk`) REFERENCES `clientes` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_PROD` FOREIGN KEY (`cod_fk`, `reacon_fk`) REFERENCES `productos` (`cod`, `reacondicionado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compras`
--

LOCK TABLES `compras` WRITE;
/*!40000 ALTER TABLE `compras` DISABLE KEYS */;
INSERT INTO `compras` VALUES (1,1,'1981-02-22 23:00:00',11,NULL,NULL),(1,1,'1987-09-22 22:00:00',12,NULL,NULL),(1,5,'1981-12-05 23:00:00',2,NULL,NULL),(2,1,'1981-02-22 23:00:00',18,NULL,NULL),(2,2,'1999-02-12 23:00:00',2,NULL,NULL),(2,4,'1986-02-22 23:00:00',12.34,NULL,NULL),(3,1,'1981-02-22 23:00:00',13,NULL,NULL),(3,2,'1981-02-22 23:00:00',12,NULL,NULL),(3,2,'1989-04-10 22:00:00',4,NULL,NULL),(3,3,'1981-02-22 23:00:00',12,NULL,NULL),(3,5,'1984-02-15 23:00:00',3,NULL,NULL),(111,1,'2025-11-19 19:50:18',NULL,0,NULL),(111,1,'2025-11-20 19:49:37',NULL,4,NULL),(111,1,'2025-11-23 20:50:18',NULL,4,NULL),(111,1,'2025-11-25 22:50:18',NULL,4,NULL),(111,1,'2025-11-28 01:50:18',NULL,4,NULL),(111,1,'2025-12-01 05:50:18',NULL,4,NULL),(111,225,'2025-11-07 23:00:00',NULL,NULL,NULL);
/*!40000 ALTER TABLE `compras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `cod` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) DEFAULT NULL,
  `precio` float DEFAULT '10',
  `stock` int DEFAULT '0',
  `fk_categoria` int NOT NULL,
  `reacondicionado` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`cod`,`reacondicionado`),
  KEY `fk_categoria` (`fk_categoria`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`fk_categoria`) REFERENCES `categoria` (`id_cat`) ON UPDATE CASCADE,
  CONSTRAINT `CHK_PRODUCTOS` CHECK ((`stock` >= 0)),
  CONSTRAINT `CK_PROD` CHECK ((`stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=226 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'castañuelas',2,2,111,0),(1,'castañuelas',3.67,14,111,1),(2,'peinetas',4.7,25,111,0),(3,'sombrero',12.8,5,111,0),(4,'guitarra',278.8,3,111,0),(5,'cajón',73.3,2,111,0),(6,'pandereta',10,2,111,0),(70,'martillo',7.8,8,111,0),(71,'regadera',10.99,20,7,0),(72,'rastrillo',15,11,7,0),(73,'bolso',20,3,2,0),(74,'cinturon',11.99,10,2,0),(100,'manta',11,1,111,0),(222,'Hamaca',24.2,0,111,0),(223,'manta',11,0,111,0),(225,'patacas',1.2,10,111,0);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-20 17:16:00
