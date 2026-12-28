-- Domain: Navaid (navplan_backend/php-app/src/Navplan/Navaid)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_navaids`
--

CREATE TABLE IF NOT EXISTS `openaip_navaids` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL,
  `country` varchar(2) NOT NULL,
  `name` varchar(20) NOT NULL,
  `kuerzel` varchar(10) NOT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `elevation` float NOT NULL,
  `frequency` varchar(7) NOT NULL,
  `declination` float NOT NULL,
  `truenorth` tinyint(1) NOT NULL,
  `lonlat` point NOT NULL,
  PRIMARY KEY (`id`),
  KEY `name` (`name`),
  KEY `kuerzel` (`kuerzel`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`),
  SPATIAL KEY `lonlat` (`lonlat`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_navaids2`
--

CREATE TABLE IF NOT EXISTS `openaip_navaids2` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL,
  `country` varchar(2) NOT NULL,
  `name` varchar(20) NOT NULL,
  `kuerzel` varchar(10) NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `elevation` float NOT NULL,
  `frequency` varchar(7) NOT NULL,
  `declination` float NOT NULL,
  `truenorth` tinyint(1) NOT NULL,
  `zoommin` tinyint(3) UNSIGNED DEFAULT NULL,
  `geohash` varchar(20) NOT NULL,
  `lonlat` point NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `name` (`name`),
  KEY `kuerzel` (`kuerzel`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`),
  SPATIAL KEY `lonlat` (`lonlat`),
  KEY `geohash` (`geohash`),
  KEY `zoommin` (`zoommin`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
