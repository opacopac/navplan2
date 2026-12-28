-- Domain: Airspace (navplan_backend/php-app/src/Navplan/Airspace)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `icao_fir`
--

CREATE TABLE IF NOT EXISTS `icao_fir` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `region` varchar(4) NOT NULL,
  `icao` varchar(4) NOT NULL,
  `name` varchar(100) NOT NULL,
  `statecode` varchar(3) NOT NULL,
  `statename` varchar(100) NOT NULL,
  `centerlat` float NOT NULL,
  `centerlon` float NOT NULL,
  `polygon` multipolygon NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `icao` (`icao`),
  SPATIAL KEY `polygon` (`polygon`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_airspace`
--

CREATE TABLE IF NOT EXISTS `openaip_airspace` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `category` varchar(20) NOT NULL,
  `aip_id` int(10) UNSIGNED NOT NULL,
  `country` varchar(2) NOT NULL,
  `name` varchar(100) NOT NULL,
  `alt_top_reference` varchar(10) NOT NULL,
  `alt_top_height` int(10) UNSIGNED NOT NULL,
  `alt_top_unit` varchar(2) NOT NULL,
  `alt_bottom_reference` varchar(10) NOT NULL,
  `alt_bottom_height` int(10) UNSIGNED NOT NULL,
  `alt_bottom_unit` varchar(2) NOT NULL,
  `polygon` mediumtext NOT NULL,
  `extent` geometry NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `aip_id` (`aip_id`),
  SPATIAL KEY `polygon2` (`extent`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_airspace2`
--

CREATE TABLE IF NOT EXISTS `openaip_airspace2` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `category` varchar(20) NOT NULL,
  `class` varchar(30) DEFAULT NULL,
  `type` varchar(30) DEFAULT NULL,
  `country` varchar(2) NOT NULL,
  `name` varchar(100) NOT NULL,
  `alt_top_reference` varchar(10) NOT NULL,
  `alt_top_height` int(10) UNSIGNED NOT NULL,
  `alt_top_unit` varchar(2) NOT NULL,
  `alt_bottom_reference` varchar(10) NOT NULL,
  `alt_bottom_height` int(10) UNSIGNED NOT NULL,
  `alt_bottom_unit` varchar(2) NOT NULL,
  `diameter` float DEFAULT NULL,
  `polygon` mediumtext NOT NULL,
  `extent` geometry NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  SPATIAL KEY `polygon2` (`extent`),
  KEY `diameter` (`diameter`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_airspace_detaillevels`
--

CREATE TABLE IF NOT EXISTS `openaip_airspace_detaillevels` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `airspace_id` int(10) UNSIGNED NOT NULL,
  `zoommin` tinyint(3) UNSIGNED NOT NULL,
  `zoommax` tinyint(3) UNSIGNED NOT NULL,
  `polygon` mediumtext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `airspace_id` (`airspace_id`),
  KEY `zoommin` (`zoommin`),
  KEY `zoommax` (`zoommax`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
