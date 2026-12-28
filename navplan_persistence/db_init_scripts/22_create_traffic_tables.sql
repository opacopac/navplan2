-- Domain: Traffic (navplan_backend/php-app/src/Navplan/Traffic)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `basestation_aircrafts`
--

CREATE TABLE IF NOT EXISTS `basestation_aircrafts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mode_s` varchar(6) NOT NULL,
  `country` varchar(50) NOT NULL,
  `registration` varchar(20) NOT NULL,
  `manufacturer` varchar(100) NOT NULL,
  `icao_type_code` varchar(4) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mode_s` (`mode_s`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `icao_aircraft_type`
--

CREATE TABLE IF NOT EXISTS `icao_aircraft_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `designator` varchar(4) NOT NULL,
  `model` varchar(100) NOT NULL,
  `manufacturer` varchar(100) NOT NULL,
  `ac_type` varchar(1) NOT NULL,
  `eng_type` varchar(1) NOT NULL,
  `eng_count` tinyint(4) NOT NULL,
  `wtc` varchar(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `designator` (`designator`) USING BTREE,
  KEY `model` (`model`) USING BTREE,
  KEY `manufacturer` (`manufacturer`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `icao_telephony_designator`
--

CREATE TABLE IF NOT EXISTS `icao_telephony_designator` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `designator` varchar(3) NOT NULL,
  `telephony` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `designator` (`designator`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lfr_ch`
--

CREATE TABLE IF NOT EXISTS `lfr_ch` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `icaohex` varchar(6) NOT NULL,
  `registration` varchar(20) NOT NULL,
  `aircraftModelType` varchar(50) NOT NULL,
  `manufacturer` varchar(50) NOT NULL,
  `aircraftCategoryId` int(10) UNSIGNED NOT NULL,
  `ownerOperators` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `icaohex` (`icaohex`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ogn_filter`
--

CREATE TABLE IF NOT EXISTS `ogn_filter` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sessionId` int(11) NOT NULL,
  `minLon` float NOT NULL,
  `minLat` float NOT NULL,
  `maxLon` float NOT NULL,
  `maxLat` float NOT NULL,
  `lastModified` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `sessionId` (`sessionId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ogn_listener`
--

CREATE TABLE IF NOT EXISTS `ogn_listener` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sessionId` int(11) NOT NULL,
  `lastModified` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `sessionid` (`sessionId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ogn_traffic`
--

CREATE TABLE IF NOT EXISTS `ogn_traffic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sessionId` int(11) NOT NULL,
  `address` varchar(50) NOT NULL,
  `addressType` varchar(50) NOT NULL,
  `acType` varchar(50) NOT NULL,
  `timestampSec` int(11) NOT NULL,
  `longitude` float NOT NULL,
  `latitude` float NOT NULL,
  `altitudeMeter` float NOT NULL,
  `receiver` varchar(50) NOT NULL,
  `lastModified` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
