/*M!999999\- enable the sandbox mode */ 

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

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `oyun_ekonomi` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci */;

USE `oyun_ekonomi`;
DROP TABLE IF EXISTS `bakiye_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bakiye_log` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT,
  `oyuncu_id` int(11) NOT NULL,
  `eski_bakiye` decimal(12,2) NOT NULL,
  `yeni_bakiye` decimal(12,2) NOT NULL,
  `tarih` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`),
  KEY `oyuncu_id` (`oyuncu_id`),
  CONSTRAINT `bakiye_log_ibfk_1` FOREIGN KEY (`oyuncu_id`) REFERENCES `oyuncular` (`oyuncu_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `bakiye_log` WRITE;
/*!40000 ALTER TABLE `bakiye_log` DISABLE KEYS */;
INSERT INTO `bakiye_log` VALUES
(1,1,1200.00,750.00,'2026-12-06 20:00:00'),
(2,2,800.00,1169.00,'2026-12-06 20:00:00'),
(3,10,120.00,100.00,'2026-12-07 17:45:00'),
(4,9,95.00,111.40,'2026-12-07 17:45:00'),
(5,5,230.00,185.00,'2026-12-08 11:20:00'),
(6,4,420.00,456.90,'2026-12-08 11:20:00'),
(7,8,180.00,30.00,'2026-12-09 22:10:00'),
(8,7,510.00,633.00,'2026-12-09 22:10:00'),
(9,9,111.40,61.40,'2026-12-11 14:05:00'),
(10,3,350.00,391.00,'2026-12-11 14:05:00');
/*!40000 ALTER TABLE `bakiye_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `envanter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `envanter` (
  `oyuncu_id` int(11) NOT NULL,
  `esya_id` int(11) NOT NULL,
  `miktar` int(11) NOT NULL DEFAULT 1,
  `edinme_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`oyuncu_id`,`esya_id`),
  KEY `esya_id` (`esya_id`),
  CONSTRAINT `envanter_ibfk_1` FOREIGN KEY (`oyuncu_id`) REFERENCES `oyuncular` (`oyuncu_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `envanter_ibfk_2` FOREIGN KEY (`esya_id`) REFERENCES `esyalar` (`esya_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `envanter` WRITE;
/*!40000 ALTER TABLE `envanter` DISABLE KEYS */;
INSERT INTO `envanter` VALUES
(1,2,1,'2026-10-05 20:10:00'),
(1,6,1,'2026-12-06 20:00:00'),
(2,8,2,'2026-12-03 09:15:00'),
(3,7,10,'2026-11-28 15:00:00'),
(4,1,1,'2026-11-20 12:00:00'),
(4,10,1,'2026-09-18 13:00:00'),
(6,5,1,'2026-11-26 18:30:00'),
(7,3,1,'2026-08-30 17:25:00'),
(8,10,1,'2026-12-09 22:10:00'),
(9,4,4,'2026-10-12 11:45:00');
/*!40000 ALTER TABLE `envanter` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `esyalar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esyalar` (
  `esya_id` int(11) NOT NULL AUTO_INCREMENT,
  `esya_adi` varchar(100) NOT NULL,
  `kategori_id` int(11) NOT NULL,
  `nadirlik` varchar(20) NOT NULL DEFAULT 'Yaygın',
  `taban_fiyat` decimal(12,2) NOT NULL,
  `gerekli_seviye` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`esya_id`),
  UNIQUE KEY `esya_adi` (`esya_adi`),
  KEY `kategori_id` (`kategori_id`),
  CONSTRAINT `esyalar_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategoriler` (`kategori_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `esyalar` WRITE;
/*!40000 ALTER TABLE `esyalar` DISABLE KEYS */;
INSERT INTO `esyalar` VALUES
(1,'Çelik Kılıç',1,'Yaygın',50.00,1),
(2,'Ejder Pulu Zırh',2,'Efsanevi',900.00,30),
(3,'Meşe Kalkan',3,'Yaygın',40.00,1),
(4,'Büyük Can İksiri',4,'Yaygın',10.00,1),
(5,'Ateş Yüzüğü',5,'Nadir',250.00,15),
(6,'Bilgelik Kolyesi',6,'Destansı',400.00,20),
(7,'Demir Cevheri',7,'Yaygın',5.00,1),
(8,'Işınlanma Parşömeni',8,'Nadir',60.00,10),
(9,'Savaş Atı',9,'Destansı',600.00,20),
(10,'Kurt Yavrusu',10,'Nadir',150.00,5);
/*!40000 ALTER TABLE `esyalar` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `islemler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `islemler` (
  `islem_id` int(11) NOT NULL AUTO_INCREMENT,
  `ilan_id` int(11) DEFAULT NULL,
  `alici_id` int(11) DEFAULT NULL,
  `satici_id` int(11) DEFAULT NULL,
  `esya_id` int(11) NOT NULL,
  `miktar` int(11) NOT NULL,
  `toplam_tutar` decimal(12,2) NOT NULL,
  `komisyon` decimal(12,2) NOT NULL DEFAULT 0.00,
  `saticiya_gecen` decimal(12,2) NOT NULL DEFAULT 0.00,
  `islem_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`islem_id`),
  KEY `ilan_id` (`ilan_id`),
  KEY `alici_id` (`alici_id`),
  KEY `satici_id` (`satici_id`),
  KEY `esya_id` (`esya_id`),
  KEY `idx_islem_tarih` (`islem_tarihi`),
  CONSTRAINT `islemler_ibfk_1` FOREIGN KEY (`ilan_id`) REFERENCES `pazar_ilanlari` (`ilan_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `islemler_ibfk_2` FOREIGN KEY (`alici_id`) REFERENCES `oyuncular` (`oyuncu_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `islemler_ibfk_3` FOREIGN KEY (`satici_id`) REFERENCES `oyuncular` (`oyuncu_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `islemler_ibfk_4` FOREIGN KEY (`esya_id`) REFERENCES `esyalar` (`esya_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `islemler` WRITE;
/*!40000 ALTER TABLE `islemler` DISABLE KEYS */;
INSERT INTO `islemler` VALUES
(1,1,4,3,1,1,60.00,10.80,49.20,'2026-11-20 12:00:00'),
(2,2,7,5,4,5,50.00,9.00,41.00,'2026-11-23 10:00:00'),
(3,3,6,1,5,1,300.00,54.00,246.00,'2026-11-26 18:30:00'),
(4,4,3,8,7,20,100.00,18.00,82.00,'2026-11-28 15:00:00'),
(5,5,2,6,8,2,150.00,27.00,123.00,'2026-12-03 09:15:00'),
(6,6,1,2,6,1,450.00,81.00,369.00,'2026-12-06 20:00:00'),
(7,NULL,10,9,4,2,20.00,3.60,16.40,'2026-12-07 17:45:00'),
(8,NULL,5,4,3,1,45.00,8.10,36.90,'2026-12-08 11:20:00'),
(9,NULL,8,7,10,1,150.00,27.00,123.00,'2026-12-09 22:10:00'),
(10,NULL,9,3,7,10,50.00,9.00,41.00,'2026-12-11 14:05:00');
/*!40000 ALTER TABLE `islemler` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_islem_komisyon
BEFORE INSERT ON islemler
FOR EACH ROW
BEGIN
    SET NEW.komisyon = ROUND(NEW.toplam_tutar * 0.18, 2);
    SET NEW.saticiya_gecen = NEW.toplam_tutar - NEW.komisyon;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
DROP TABLE IF EXISTS `kategoriler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategoriler` (
  `kategori_id` int(11) NOT NULL AUTO_INCREMENT,
  `kategori_adi` varchar(50) NOT NULL,
  PRIMARY KEY (`kategori_id`),
  UNIQUE KEY `kategori_adi` (`kategori_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `kategoriler` WRITE;
/*!40000 ALTER TABLE `kategoriler` DISABLE KEYS */;
INSERT INTO `kategoriler` VALUES
(9,'Binek'),
(10,'Evcil Hayvan'),
(4,'İksir'),
(3,'Kalkan'),
(6,'Kolye'),
(7,'Malzeme'),
(8,'Parşömen'),
(1,'Silah'),
(5,'Yüzük'),
(2,'Zırh');
/*!40000 ALTER TABLE `kategoriler` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `loncalar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `loncalar` (
  `lonca_id` int(11) NOT NULL AUTO_INCREMENT,
  `lonca_adi` varchar(50) NOT NULL,
  `min_seviye` int(11) NOT NULL DEFAULT 1,
  `kurulus_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`lonca_id`),
  UNIQUE KEY `lonca_adi` (`lonca_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `loncalar` WRITE;
/*!40000 ALTER TABLE `loncalar` DISABLE KEYS */;
INSERT INTO `loncalar` VALUES
(1,'Demir Yumruk',20,'2026-01-10 18:00:00'),
(2,'Kızıl Kartallar',10,'2026-02-03 20:30:00'),
(3,'Gece Bekçileri',20,'2026-02-21 22:15:00'),
(4,'Orman Muhafızları',5,'2026-03-15 17:45:00'),
(5,'Altın Tüccarlar',15,'2026-04-02 19:00:00'),
(6,'Ejder Avcıları',30,'2026-05-11 21:10:00'),
(7,'Sessiz Gölgeler',10,'2026-06-08 23:00:00'),
(8,'Ay Işığı',1,'2026-07-19 16:20:00'),
(9,'Taş Kalesi',25,'2026-08-27 18:40:00'),
(10,'Rüzgar Atlıları',8,'2026-09-30 20:05:00');
/*!40000 ALTER TABLE `loncalar` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `oyuncular`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oyuncular` (
  `oyuncu_id` int(11) NOT NULL AUTO_INCREMENT,
  `kullanici_adi` varchar(50) NOT NULL,
  `eposta` varchar(100) NOT NULL,
  `sinif_id` int(11) NOT NULL,
  `lonca_id` int(11) DEFAULT NULL,
  `seviye` int(11) NOT NULL DEFAULT 1,
  `bakiye` decimal(12,2) NOT NULL DEFAULT 100.00,
  `durum` varchar(10) NOT NULL DEFAULT 'aktif',
  `kayit_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`oyuncu_id`),
  UNIQUE KEY `kullanici_adi` (`kullanici_adi`),
  UNIQUE KEY `eposta` (`eposta`),
  KEY `sinif_id` (`sinif_id`),
  KEY `lonca_id` (`lonca_id`),
  CONSTRAINT `oyuncular_ibfk_1` FOREIGN KEY (`sinif_id`) REFERENCES `siniflar` (`sinif_id`) ON UPDATE CASCADE,
  CONSTRAINT `oyuncular_ibfk_2` FOREIGN KEY (`lonca_id`) REFERENCES `loncalar` (`lonca_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `oyuncular` WRITE;
/*!40000 ALTER TABLE `oyuncular` DISABLE KEYS */;
INSERT INTO `oyuncular` VALUES
(1,'karakurt','karakurt@ornek.com',1,1,35,750.00,'aktif','2026-01-12 10:20:00'),
(2,'aysel_buyu','aysel@ornek.com',2,1,28,1169.00,'aktif','2026-01-25 14:05:00'),
(3,'demirpence','demirpence@ornek.com',9,2,22,391.00,'aktif','2026-02-04 09:40:00'),
(4,'gokyay','gokyay@ornek.com',3,2,18,456.90,'aktif','2026-02-18 19:15:00'),
(5,'sifali_el','sifali@ornek.com',4,2,15,185.00,'aktif','2026-03-02 21:30:00'),
(6,'golgebicak','golgebicak@ornek.com',5,3,30,640.00,'aktif','2026-03-09 23:10:00'),
(7,'kutsal_kalkan','kutsal@ornek.com',6,3,25,633.00,'aktif','2026-04-14 16:50:00'),
(8,'yesilyaprak','yesilyaprak@ornek.com',7,4,12,30.00,'aktif','2026-05-20 12:00:00'),
(9,'kemiksesi','kemiksesi@ornek.com',8,NULL,9,61.40,'aktif','2026-07-03 18:25:00'),
(10,'sazci_ozan','sazci@ornek.com',10,NULL,5,100.00,'aktif','2026-09-11 15:35:00');
/*!40000 ALTER TABLE `oyuncular` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_bakiye_kontrol
BEFORE UPDATE ON oyuncular
FOR EACH ROW
BEGIN
    IF NEW.bakiye < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Yetersiz bakiye';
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
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_bakiye_log
AFTER UPDATE ON oyuncular
FOR EACH ROW
BEGIN
    IF NEW.bakiye <> OLD.bakiye THEN
        INSERT INTO bakiye_log (oyuncu_id, eski_bakiye, yeni_bakiye)
        VALUES (NEW.oyuncu_id, OLD.bakiye, NEW.bakiye);
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
DROP TABLE IF EXISTS `pazar_ilanlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pazar_ilanlari` (
  `ilan_id` int(11) NOT NULL AUTO_INCREMENT,
  `satici_id` int(11) NOT NULL,
  `esya_id` int(11) NOT NULL,
  `miktar` int(11) NOT NULL DEFAULT 1,
  `birim_fiyat` decimal(12,2) NOT NULL,
  `durum` varchar(10) NOT NULL DEFAULT 'aktif',
  `ilan_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ilan_id`),
  KEY `satici_id` (`satici_id`),
  KEY `esya_id` (`esya_id`),
  KEY `idx_ilan_durum` (`durum`),
  CONSTRAINT `pazar_ilanlari_ibfk_1` FOREIGN KEY (`satici_id`) REFERENCES `oyuncular` (`oyuncu_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pazar_ilanlari_ibfk_2` FOREIGN KEY (`esya_id`) REFERENCES `esyalar` (`esya_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pazar_ilanlari` WRITE;
/*!40000 ALTER TABLE `pazar_ilanlari` DISABLE KEYS */;
INSERT INTO `pazar_ilanlari` VALUES
(1,3,1,1,60.00,'satildi','2026-11-20 10:15:00'),
(2,5,4,5,10.00,'satildi','2026-11-22 14:30:00'),
(3,1,5,1,300.00,'satildi','2026-11-25 19:05:00'),
(4,8,7,20,5.00,'satildi','2026-11-28 09:40:00'),
(5,6,8,2,75.00,'satildi','2026-12-02 21:10:00'),
(6,2,6,1,450.00,'satildi','2026-12-05 16:20:00'),
(7,7,3,1,50.00,'aktif','2026-12-10 11:00:00'),
(8,1,2,1,1000.00,'aktif','2026-12-12 20:45:00'),
(9,4,10,1,180.00,'aktif','2026-12-13 13:30:00'),
(10,9,4,3,12.00,'aktif','2026-12-14 08:50:00');
/*!40000 ALTER TABLE `pazar_ilanlari` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_ilan_kontrol
BEFORE INSERT ON pazar_ilanlari
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT * FROM envanter WHERE oyuncu_id = NEW.satici_id AND esya_id = NEW.esya_id AND miktar >= NEW.miktar) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Envanterde yeterli esya yok';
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
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_ilan_eklendi
AFTER INSERT ON pazar_ilanlari
FOR EACH ROW
BEGIN
    UPDATE envanter SET miktar = miktar - NEW.miktar
    WHERE oyuncu_id = NEW.satici_id AND esya_id = NEW.esya_id;

    DELETE FROM envanter
    WHERE oyuncu_id = NEW.satici_id AND esya_id = NEW.esya_id AND miktar = 0;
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
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_ilan_silindi
AFTER DELETE ON pazar_ilanlari
FOR EACH ROW
BEGIN
    IF OLD.durum = 'aktif' THEN
        IF EXISTS (SELECT * FROM envanter WHERE oyuncu_id = OLD.satici_id AND esya_id = OLD.esya_id) THEN
            UPDATE envanter SET miktar = miktar + OLD.miktar
            WHERE oyuncu_id = OLD.satici_id AND esya_id = OLD.esya_id;
        ELSE
            INSERT INTO envanter (oyuncu_id, esya_id, miktar)
            VALUES (OLD.satici_id, OLD.esya_id, OLD.miktar);
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
DROP TABLE IF EXISTS `siniflar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `siniflar` (
  `sinif_id` int(11) NOT NULL AUTO_INCREMENT,
  `sinif_adi` varchar(50) NOT NULL,
  PRIMARY KEY (`sinif_id`),
  UNIQUE KEY `sinif_adi` (`sinif_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `siniflar` WRITE;
/*!40000 ALTER TABLE `siniflar` DISABLE KEYS */;
INSERT INTO `siniflar` VALUES
(9,'Barbar'),
(2,'Büyücü'),
(7,'Druid'),
(8,'Nekromant'),
(3,'Okçu'),
(10,'Ozan'),
(6,'Paladin'),
(1,'Savaşçı'),
(5,'Suikastçı'),
(4,'Şifacı');
/*!40000 ALTER TABLE `siniflar` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `v_aktif_pazar`;
/*!50001 DROP VIEW IF EXISTS `v_aktif_pazar`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_aktif_pazar` AS SELECT
 1 AS `ilan_id`,
  1 AS `satici`,
  1 AS `esya_adi`,
  1 AS `miktar`,
  1 AS `birim_fiyat`,
  1 AS `ilan_tarihi` */;
SET character_set_client = @saved_cs_client;
DROP TABLE IF EXISTS `v_oyuncu_profil`;
/*!50001 DROP VIEW IF EXISTS `v_oyuncu_profil`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_oyuncu_profil` AS SELECT
 1 AS `oyuncu_id`,
  1 AS `kullanici_adi`,
  1 AS `sinif_adi`,
  1 AS `lonca_adi`,
  1 AS `seviye`,
  1 AS `bakiye`,
  1 AS `durum` */;
SET character_set_client = @saved_cs_client;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_aktif_ilanlar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_aktif_ilanlar`()
BEGIN
    SELECT pazar_ilanlari.ilan_id, oyuncular.kullanici_adi AS satici, esyalar.esya_adi, esyalar.nadirlik,
           pazar_ilanlari.miktar, pazar_ilanlari.birim_fiyat, pazar_ilanlari.miktar * pazar_ilanlari.birim_fiyat AS toplam_fiyat,
           pazar_ilanlari.ilan_tarihi
    FROM pazar_ilanlari
    INNER JOIN oyuncular ON pazar_ilanlari.satici_id = oyuncular.oyuncu_id
    INNER JOIN esyalar ON pazar_ilanlari.esya_id = esyalar.esya_id
    WHERE pazar_ilanlari.durum = 'aktif'
    ORDER BY pazar_ilanlari.ilan_tarihi DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_esyalari_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_esyalari_listele`()
BEGIN
    SELECT esyalar.esya_id, esyalar.esya_adi, kategoriler.kategori_adi, esyalar.nadirlik, esyalar.taban_fiyat
    FROM esyalar
    INNER JOIN kategoriler ON esyalar.kategori_id = kategoriler.kategori_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_esya_satin_al` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_esya_satin_al`(IN p_ilan_id INT, IN p_alici_id INT)
BEGIN
    DECLARE v_satici INT;
    DECLARE v_esya INT;
    DECLARE v_miktar INT;
    DECLARE v_tutar DECIMAL(12,2);
    DECLARE v_bakiye DECIMAL(12,2);

    SELECT satici_id, esya_id, miktar, miktar * birim_fiyat
    INTO v_satici, v_esya, v_miktar, v_tutar
    FROM pazar_ilanlari
    WHERE ilan_id = p_ilan_id AND durum = 'aktif';

    SELECT bakiye INTO v_bakiye FROM oyuncular WHERE oyuncu_id = p_alici_id;

    START TRANSACTION;

    IF v_satici IS NULL THEN
        ROLLBACK;
        SELECT 'İlan bulunamadı veya satılmış' AS mesaj;
    ELSEIF v_satici = p_alici_id THEN
        ROLLBACK;
        SELECT 'Kendi ilanını satın alamazsın' AS mesaj;
    ELSEIF v_bakiye < v_tutar THEN
        ROLLBACK;
        SELECT 'Yetersiz bakiye' AS mesaj;
    ELSE
        UPDATE oyuncular SET bakiye = bakiye - v_tutar WHERE oyuncu_id = p_alici_id;
        UPDATE oyuncular SET bakiye = bakiye + (v_tutar - ROUND(v_tutar * 0.18, 2)) WHERE oyuncu_id = v_satici;

        IF EXISTS (SELECT * FROM envanter WHERE oyuncu_id = p_alici_id AND esya_id = v_esya) THEN
            UPDATE envanter SET miktar = miktar + v_miktar WHERE oyuncu_id = p_alici_id AND esya_id = v_esya;
        ELSE
            INSERT INTO envanter (oyuncu_id, esya_id, miktar) VALUES (p_alici_id, v_esya, v_miktar);
        END IF;

        UPDATE pazar_ilanlari SET durum = 'satildi' WHERE ilan_id = p_ilan_id;

        INSERT INTO islemler (ilan_id, alici_id, satici_id, esya_id, miktar, toplam_tutar)
        VALUES (p_ilan_id, p_alici_id, v_satici, v_esya, v_miktar, v_tutar);

        COMMIT;
        SELECT 'Satın alma başarılı' AS mesaj;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ilan_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ilan_ekle`(IN p_satici_id INT, IN p_esya_id INT, IN p_miktar INT, IN p_fiyat DECIMAL(12,2))
BEGIN
    IF p_miktar <= 0 OR p_fiyat <= 0 THEN
        SELECT 'Miktar ve fiyat 0 dan büyük olmalı' AS mesaj;
    ELSEIF EXISTS (SELECT * FROM envanter WHERE oyuncu_id = p_satici_id AND esya_id = p_esya_id AND miktar >= p_miktar) THEN
        INSERT INTO pazar_ilanlari (satici_id, esya_id, miktar, birim_fiyat) VALUES (p_satici_id, p_esya_id, p_miktar, p_fiyat);
        SELECT 'İlan eklendi' AS mesaj;
    ELSE
        SELECT 'Envanterde yeterli eşya yok' AS mesaj;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ilan_fiyat_guncelle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ilan_fiyat_guncelle`(IN p_ilan_id INT, IN p_fiyat DECIMAL(12,2))
BEGIN
    IF p_fiyat <= 0 THEN
        SELECT 'Fiyat 0 dan büyük olmalı' AS mesaj;
    ELSEIF EXISTS (SELECT * FROM pazar_ilanlari WHERE ilan_id = p_ilan_id AND durum = 'aktif') THEN
        UPDATE pazar_ilanlari SET birim_fiyat = p_fiyat WHERE ilan_id = p_ilan_id;
        SELECT 'Fiyat güncellendi' AS mesaj;
    ELSE
        SELECT 'Aktif ilan bulunamadı' AS mesaj;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ilan_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ilan_sil`(IN p_ilan_id INT)
BEGIN
    IF EXISTS (SELECT * FROM pazar_ilanlari WHERE ilan_id = p_ilan_id) THEN
        DELETE FROM pazar_ilanlari WHERE ilan_id = p_ilan_id;
        SELECT 'İlan silindi' AS mesaj;
    ELSE
        SELECT 'İlan bulunamadı' AS mesaj;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_islem_gecmisi` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_islem_gecmisi`(IN p_oyuncu_id INT)
BEGIN
    SELECT islemler.islem_id, IF(islemler.alici_id = p_oyuncu_id, 'Alış', 'Satış') AS islem_turu,
           esyalar.esya_adi, islemler.miktar, alici.kullanici_adi AS alici, satici.kullanici_adi AS satici,
           islemler.toplam_tutar, islemler.komisyon, islemler.saticiya_gecen, islemler.islem_tarihi
    FROM islemler
    INNER JOIN esyalar ON islemler.esya_id = esyalar.esya_id
    LEFT JOIN oyuncular AS alici ON islemler.alici_id = alici.oyuncu_id
    LEFT JOIN oyuncular AS satici ON islemler.satici_id = satici.oyuncu_id
    WHERE islemler.alici_id = p_oyuncu_id OR islemler.satici_id = p_oyuncu_id
    ORDER BY islemler.islem_tarihi DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_lonca_ozet` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_lonca_ozet`()
BEGIN
    SELECT loncalar.lonca_adi, COUNT(oyuncular.oyuncu_id) AS uye_sayisi,
           ROUND(AVG(oyuncular.seviye), 1) AS ortalama_seviye, SUM(oyuncular.bakiye) AS toplam_bakiye
    FROM loncalar
    INNER JOIN oyuncular ON loncalar.lonca_id = oyuncular.lonca_id
    GROUP BY loncalar.lonca_id, loncalar.lonca_adi
    HAVING COUNT(oyuncular.oyuncu_id) >= 2
    ORDER BY uye_sayisi DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ortalama_ustu_esyalar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ortalama_ustu_esyalar`()
BEGIN
    SELECT esya_adi, taban_fiyat
    FROM esyalar
    WHERE taban_fiyat > (SELECT AVG(taban_fiyat) FROM esyalar);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_oyunculari_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_oyunculari_listele`()
BEGIN
    SELECT oyuncular.oyuncu_id, oyuncular.kullanici_adi, siniflar.sinif_adi, loncalar.lonca_adi, oyuncular.seviye, oyuncular.bakiye
    FROM oyuncular
    INNER JOIN siniflar ON oyuncular.sinif_id = siniflar.sinif_id
    LEFT JOIN loncalar ON oyuncular.lonca_id = loncalar.lonca_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_oyuncu_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_oyuncu_ekle`(IN p_kullanici_adi VARCHAR(50), IN p_eposta VARCHAR(100), IN p_sinif_id INT)
BEGIN
    IF EXISTS (SELECT * FROM oyuncular WHERE kullanici_adi = p_kullanici_adi OR eposta = p_eposta) THEN
        SELECT 'Bu kullanıcı adı veya e-posta zaten kayıtlı' AS mesaj;
    ELSE
        INSERT INTO oyuncular (kullanici_adi, eposta, sinif_id) VALUES (p_kullanici_adi, p_eposta, p_sinif_id);
        SELECT 'Oyuncu eklendi' AS mesaj;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_oyuncu_envanteri` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_oyuncu_envanteri`(IN p_oyuncu_id INT)
BEGIN
    SELECT esyalar.esya_adi, kategoriler.kategori_adi, envanter.miktar, envanter.edinme_tarihi
    FROM envanter
    INNER JOIN esyalar ON envanter.esya_id = esyalar.esya_id
    INNER JOIN kategoriler ON esyalar.kategori_id = kategoriler.kategori_id
    WHERE envanter.oyuncu_id = p_oyuncu_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

USE `oyun_ekonomi`;
/*!50001 DROP VIEW IF EXISTS `v_aktif_pazar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_aktif_pazar` AS select `pazar_ilanlari`.`ilan_id` AS `ilan_id`,`oyuncular`.`kullanici_adi` AS `satici`,`esyalar`.`esya_adi` AS `esya_adi`,`pazar_ilanlari`.`miktar` AS `miktar`,`pazar_ilanlari`.`birim_fiyat` AS `birim_fiyat`,`pazar_ilanlari`.`ilan_tarihi` AS `ilan_tarihi` from ((`pazar_ilanlari` join `oyuncular` on(`pazar_ilanlari`.`satici_id` = `oyuncular`.`oyuncu_id`)) join `esyalar` on(`pazar_ilanlari`.`esya_id` = `esyalar`.`esya_id`)) where `pazar_ilanlari`.`durum` = 'aktif' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `v_oyuncu_profil`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_oyuncu_profil` AS select `oyuncular`.`oyuncu_id` AS `oyuncu_id`,`oyuncular`.`kullanici_adi` AS `kullanici_adi`,`siniflar`.`sinif_adi` AS `sinif_adi`,`loncalar`.`lonca_adi` AS `lonca_adi`,`oyuncular`.`seviye` AS `seviye`,`oyuncular`.`bakiye` AS `bakiye`,`oyuncular`.`durum` AS `durum` from ((`oyuncular` join `siniflar` on(`oyuncular`.`sinif_id` = `siniflar`.`sinif_id`)) left join `loncalar` on(`oyuncular`.`lonca_id` = `loncalar`.`lonca_id`)) */;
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

