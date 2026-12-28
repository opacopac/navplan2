-- Domain: MeteoSma (navplan_backend/php-app/src/Navplan/MeteoSma)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `meteo_sma_measurements`
--

CREATE TABLE IF NOT EXISTS `meteo_sma_measurements` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `station_id` varchar(3) NOT NULL,
  `measurement_time` datetime NOT NULL,
  `temp_c` float DEFAULT NULL,
  `sun_min` float UNSIGNED DEFAULT NULL,
  `precip_mm` float UNSIGNED DEFAULT NULL,
  `wind_dir` int(10) UNSIGNED DEFAULT NULL,
  `wind_speed_kmh` float UNSIGNED DEFAULT NULL,
  `qnh_hpa` float UNSIGNED DEFAULT NULL,
  `wind_gusts_kmh` float UNSIGNED DEFAULT NULL,
  `humidity_pc` int(10) UNSIGNED DEFAULT NULL,
  `qfe_hpa` float UNSIGNED DEFAULT NULL,
  `qff_hpa` float UNSIGNED DEFAULT NULL,
  `created_time` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `station` (`station_id`),
  KEY `created_time` (`created_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meteo_sma_stations`
--

CREATE TABLE IF NOT EXISTS `meteo_sma_stations` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `station_id` varchar(5) NOT NULL,
  `name` varchar(50) NOT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `altitude_m` int(10) UNSIGNED NOT NULL,
  `created_time` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `station_id` (`station_id`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meteo_sma_stations_bak`
--

CREATE TABLE IF NOT EXISTS `meteo_sma_stations_bak` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `station_id` varchar(3) NOT NULL,
  `name` varchar(50) NOT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `altitude_m` int(10) UNSIGNED NOT NULL,
  `created_time` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `station_id` (`station_id`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
