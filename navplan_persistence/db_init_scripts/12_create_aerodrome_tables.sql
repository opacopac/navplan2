-- Domain: Aerodrome (navplan_backend/php-app/src/Navplan/Aerodrome)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `map_features`
--

CREATE TABLE IF NOT EXISTS `map_features` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL,
  `name` varchar(50) NOT NULL,
  `airport_icao` varchar(4) DEFAULT NULL,
  `latitude` float DEFAULT NULL,
  `longitude` float DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `airport_icao` (`airport_icao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_airports`
--

CREATE TABLE IF NOT EXISTS `openaip_airports` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL,
  `country` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `icao` varchar(4) NOT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `elevation` float NOT NULL,
  `lonlat` point NOT NULL,
  PRIMARY KEY (`id`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`),
  KEY `icao` (`icao`),
  SPATIAL KEY `lonlat` (`lonlat`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_airports2`
--

CREATE TABLE IF NOT EXISTS `openaip_airports2` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL,
  `country` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `icao` varchar(4) DEFAULT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `elevation` float NOT NULL,
  `zoommin` tinyint(3) UNSIGNED DEFAULT NULL,
  `geohash` varchar(20) NOT NULL,
  `lonlat` point NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`),
  KEY `icao` (`icao`),
  SPATIAL KEY `lonlat` (`lonlat`),
  KEY `geohash` (`geohash`),
  KEY `zoommin` (`zoommin`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_radios`
--

CREATE TABLE IF NOT EXISTS `openaip_radios` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `airport_id` int(10) UNSIGNED NOT NULL,
  `category` varchar(20) NOT NULL,
  `frequency` varchar(10) NOT NULL,
  `type` varchar(20) NOT NULL,
  `typespec` varchar(20) NOT NULL,
  `description` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `airport_id` (`airport_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_radios2`
--

CREATE TABLE IF NOT EXISTS `openaip_radios2` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `airport_id` int(10) UNSIGNED NOT NULL,
  `category` varchar(20) NOT NULL,
  `frequency` float NOT NULL,
  `type` varchar(20) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `airport_id` (`airport_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_runways`
--

CREATE TABLE IF NOT EXISTS `openaip_runways` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `airport_id` int(10) UNSIGNED NOT NULL,
  `operations` varchar(20) NOT NULL,
  `name` varchar(20) NOT NULL,
  `surface` varchar(10) NOT NULL,
  `length` float NOT NULL,
  `width` float NOT NULL,
  `direction1` smallint(5) UNSIGNED NOT NULL,
  `direction2` smallint(5) UNSIGNED NOT NULL,
  `tora1` int(11) DEFAULT NULL,
  `tora2` int(11) DEFAULT NULL,
  `lda1` int(11) DEFAULT NULL,
  `lda2` int(11) DEFAULT NULL,
  `papi1` tinyint(1) DEFAULT NULL,
  `papi2` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `airport_id` (`airport_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `openaip_runways2`
--

CREATE TABLE IF NOT EXISTS `openaip_runways2` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `airport_id` int(10) UNSIGNED NOT NULL,
  `operations` varchar(20) NOT NULL,
  `name` varchar(20) NOT NULL,
  `surface` varchar(10) NOT NULL,
  `length` float NOT NULL,
  `width` float NOT NULL,
  `direction` smallint(5) UNSIGNED NOT NULL,
  `tora` int(11) DEFAULT NULL,
  `lda` int(11) DEFAULT NULL,
  `papi` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `airport_id` (`airport_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Indexes for table `openaip_airports`
--
ALTER TABLE `openaip_airports` ADD FULLTEXT KEY `name` (`name`);
