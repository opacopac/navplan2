-- Domain: Notam (navplan_backend/php-app/src/Navplan/Notam)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `faa_notam`
--

CREATE TABLE IF NOT EXISTS `faa_notam` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `notam_id` varchar(20) NOT NULL,
  `country` varchar(3) NOT NULL,
  `type` varchar(10) NOT NULL,
  `icao` varchar(4) NOT NULL,
  `startdate` datetime NOT NULL,
  `enddate` datetime NOT NULL,
  `notam` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `icao` (`icao`),
  KEY `country` (`country`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `icao_notam`
--

CREATE TABLE IF NOT EXISTS `icao_notam` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `notam_id` varchar(20) NOT NULL,
  `country` varchar(3) NOT NULL,
  `type` varchar(10) NOT NULL,
  `icao` varchar(4) NOT NULL,
  `startdate` datetime NOT NULL,
  `enddate` datetime NOT NULL,
  `notam` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `icao` (`icao`),
  KEY `country` (`country`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `icao_notam_geometry`
--

CREATE TABLE IF NOT EXISTS `icao_notam_geometry` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `icao_notam_id` int(10) UNSIGNED NOT NULL,
  `geometry` mediumtext DEFAULT NULL,
  `extent` geometry NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `icao_notam_id` (`icao_notam_id`),
  SPATIAL KEY `extent` (`extent`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `icao_notam_geometry2`
--

CREATE TABLE IF NOT EXISTS `icao_notam_geometry2` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `icao_notam_id` int(10) UNSIGNED NOT NULL,
  `zoommin` tinyint(3) UNSIGNED DEFAULT NULL,
  `zoommax` tinyint(3) UNSIGNED DEFAULT NULL,
  `geometry` mediumtext DEFAULT NULL,
  `diameter` float NOT NULL,
  `extent` geometry NOT NULL,
  PRIMARY KEY (`id`),
  SPATIAL KEY `extent` (`extent`),
  KEY `zoommin` (`zoommin`),
  KEY `zoommax` (`zoommax`),
  KEY `diameter` (`diameter`),
  KEY `icao_notam_id` (`icao_notam_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
