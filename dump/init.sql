-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: avi
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `_prisma_migrations`
--

DROP TABLE IF EXISTS `_prisma_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admin` (
  `idADMIN` int(11) NOT NULL,
  `nombre` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(191) NOT NULL,
  PRIMARY KEY (`idADMIN`),
  UNIQUE KEY `ADMIN_email_key` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ambiente`
--

DROP TABLE IF EXISTS `ambiente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ambiente` (
  `idAMBIENTE` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(500) NOT NULL,
  `caracteristicas` varchar(500) NOT NULL,
  `centroId` int(11) NOT NULL,
  PRIMARY KEY (`idAMBIENTE`),
  KEY `AMBIENTE_centroId_fkey` (`centroId`),
  CONSTRAINT `AMBIENTE_centroId_fkey` FOREIGN KEY (`centroId`) REFERENCES `centro` (`idCENTRO`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `aspirante`
--

DROP TABLE IF EXISTS `aspirante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aspirante` (
  `idASPIRANTE` int(11) NOT NULL,
  `nombre_completo` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `telefono` varchar(10) NOT NULL,
  `password` varchar(191) NOT NULL,
  PRIMARY KEY (`idASPIRANTE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `centro`
--

DROP TABLE IF EXISTS `centro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `centro` (
  `idCENTRO` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(500) NOT NULL,
  PRIMARY KEY (`idCENTRO`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `preguntas`
--

DROP TABLE IF EXISTS `preguntas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `preguntas` (
  `idPREGUNTAS` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(500) NOT NULL,
  `testId` int(11) NOT NULL,
  PRIMARY KEY (`idPREGUNTAS`),
  KEY `PREGUNTAS_testId_fkey` (`testId`),
  CONSTRAINT `PREGUNTAS_testId_fkey` FOREIGN KEY (`testId`) REFERENCES `test` (`idTEST`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `programa`
--

DROP TABLE IF EXISTS `programa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `programa` (
  `idPROGRAMA` int(11) NOT NULL AUTO_INCREMENT,
  `nivel` varchar(50) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `redesid` int(11) NOT NULL,
  `centroId` int(11) NOT NULL,
  PRIMARY KEY (`idPROGRAMA`),
  KEY `PROGRAMA_redesid_fkey` (`redesid`),
  KEY `PROGRAMA_centroId_fkey` (`centroId`),
  CONSTRAINT `PROGRAMA_centroId_fkey` FOREIGN KEY (`centroId`) REFERENCES `centro` (`idCENTRO`) ON UPDATE CASCADE,
  CONSTRAINT `PROGRAMA_redesid_fkey` FOREIGN KEY (`redesid`) REFERENCES `redes` (`idREDES`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `recomendacion`
--

DROP TABLE IF EXISTS `recomendacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `recomendacion` (
  `idRECOMENDACION` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `programaId` int(11) NOT NULL,
  `reporteId` int(11) NOT NULL,
  PRIMARY KEY (`idRECOMENDACION`),
  KEY `RECOMENDACION_programaId_fkey` (`programaId`),
  KEY `RECOMENDACION_reporteId_fkey` (`reporteId`),
  CONSTRAINT `RECOMENDACION_programaId_fkey` FOREIGN KEY (`programaId`) REFERENCES `programa` (`idPROGRAMA`) ON UPDATE CASCADE,
  CONSTRAINT `RECOMENDACION_reporteId_fkey` FOREIGN KEY (`reporteId`) REFERENCES `reporte` (`idREPORTE`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `redes`
--

DROP TABLE IF EXISTS `redes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `redes` (
  `idREDES` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  PRIMARY KEY (`idREDES`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `reporte`
--

DROP TABLE IF EXISTS `reporte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reporte` (
  `idREPORTE` int(11) NOT NULL AUTO_INCREMENT,
  `Fecha` datetime(3) NOT NULL,
  `testId` int(11) NOT NULL,
  `aspiranteId` int(11) NOT NULL,
  PRIMARY KEY (`idREPORTE`),
  KEY `REPORTE_testId_fkey` (`testId`),
  KEY `REPORTE_aspiranteId_fkey` (`aspiranteId`),
  CONSTRAINT `REPORTE_aspiranteId_fkey` FOREIGN KEY (`aspiranteId`) REFERENCES `aspirante` (`idASPIRANTE`) ON UPDATE CASCADE,
  CONSTRAINT `REPORTE_testId_fkey` FOREIGN KEY (`testId`) REFERENCES `test` (`idTEST`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `respuestas`
--

DROP TABLE IF EXISTS `respuestas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `respuestas` (
  `idRESPUESTAS` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(500) NOT NULL,
  `preguntaId` int(11) NOT NULL,
  PRIMARY KEY (`idRESPUESTAS`),
  KEY `RESPUESTAS_preguntaId_fkey` (`preguntaId`),
  CONSTRAINT `RESPUESTAS_preguntaId_fkey` FOREIGN KEY (`preguntaId`) REFERENCES `preguntas` (`idPREGUNTAS`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `respuestas_aspirante`
--

DROP TABLE IF EXISTS `respuestas_aspirante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `respuestas_aspirante` (
  `idRESPUESTASASP` int(11) NOT NULL AUTO_INCREMENT,
  `aspiranteId` int(11) NOT NULL,
  `testId` int(11) NOT NULL,
  `preguntaId` int(11) NOT NULL,
  `respuestaId` int(11) NOT NULL,
  `reporteId` int(11) NOT NULL,
  PRIMARY KEY (`idRESPUESTASASP`),
  KEY `RESPUESTAS_ASPIRANTE_aspiranteId_fkey` (`aspiranteId`),
  KEY `RESPUESTAS_ASPIRANTE_testId_fkey` (`testId`),
  KEY `RESPUESTAS_ASPIRANTE_preguntaId_fkey` (`preguntaId`),
  KEY `RESPUESTAS_ASPIRANTE_respuestaId_fkey` (`respuestaId`),
  KEY `RESPUESTAS_ASPIRANTE_reporteId_fkey` (`reporteId`),
  CONSTRAINT `RESPUESTAS_ASPIRANTE_aspiranteId_fkey` FOREIGN KEY (`aspiranteId`) REFERENCES `aspirante` (`idASPIRANTE`) ON UPDATE CASCADE,
  CONSTRAINT `RESPUESTAS_ASPIRANTE_preguntaId_fkey` FOREIGN KEY (`preguntaId`) REFERENCES `preguntas` (`idPREGUNTAS`) ON UPDATE CASCADE,
  CONSTRAINT `RESPUESTAS_ASPIRANTE_reporteId_fkey` FOREIGN KEY (`reporteId`) REFERENCES `reporte` (`idREPORTE`) ON UPDATE CASCADE,
  CONSTRAINT `RESPUESTAS_ASPIRANTE_respuestaId_fkey` FOREIGN KEY (`respuestaId`) REFERENCES `respuestas` (`idRESPUESTAS`) ON UPDATE CASCADE,
  CONSTRAINT `RESPUESTAS_ASPIRANTE_testId_fkey` FOREIGN KEY (`testId`) REFERENCES `test` (`idTEST`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `test`
--

DROP TABLE IF EXISTS `test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `test` (
  `idTEST` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(500) NOT NULL,
  PRIMARY KEY (`idTEST`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-31 14:21:43
