-- Domain: Webcam (navplan_backend/php-app/src/Navplan/Webcam)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `webcams`
--

CREATE TABLE IF NOT EXISTS `webcams` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `url` varchar(500) NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `airport_icao` varchar(4) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `airport_icao` (`airport_icao`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
