-- Domain: AerodromeReporting (navplan_backend/php-app/src/Navplan/AerodromeReporting)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `reporting_points`
--

CREATE TABLE IF NOT EXISTS `reporting_points` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL,
  `airport_icao` varchar(4) NOT NULL,
  `name` varchar(50) NOT NULL,
  `heli` tinyint(1) DEFAULT NULL,
  `inbd_comp` tinyint(1) DEFAULT NULL,
  `outbd_comp` tinyint(1) DEFAULT NULL,
  `min_ft` int(10) UNSIGNED DEFAULT NULL,
  `max_ft` int(10) UNSIGNED DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `polygon` mediumtext DEFAULT NULL,
  `extent` geometry NOT NULL,
  PRIMARY KEY (`id`),
  KEY `airport_icao` (`airport_icao`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`),
  SPATIAL KEY `extent` (`extent`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
