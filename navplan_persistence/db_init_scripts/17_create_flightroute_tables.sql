-- Domain: Flightroute (navplan_backend/php-app/src/Navplan/Flightroute)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `navplan`
--

CREATE TABLE IF NOT EXISTS `navplan` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `share_id` varchar(10) DEFAULT NULL,
  `md5_hash` varchar(32) DEFAULT NULL,
  `title` varchar(50) NOT NULL,
  `aircraft_speed` varchar(3) NOT NULL,
  `aircraft_consumption` varchar(3) NOT NULL,
  `extra_fuel` varchar(3) NOT NULL,
  `cruise_alt_ft` float DEFAULT NULL,
  `comments` varchar(2048) DEFAULT NULL,
  `created_time` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `tinyurl` (`share_id`),
  UNIQUE KEY `hash` (`md5_hash`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `navplan_waypoints`
--

CREATE TABLE IF NOT EXISTS `navplan_waypoints` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `navplan_id` int(10) UNSIGNED NOT NULL,
  `sortorder` tinyint(3) UNSIGNED NOT NULL,
  `type` varchar(20) NOT NULL,
  `freq` varchar(7) NOT NULL,
  `callsign` varchar(10) NOT NULL,
  `checkpoint` varchar(30) NOT NULL,
  `alt` varchar(5) NOT NULL,
  `isminalt` tinyint(1) NOT NULL DEFAULT 0,
  `ismaxalt` tinyint(1) NOT NULL DEFAULT 0,
  `isaltatlegstart` tinyint(1) NOT NULL DEFAULT 0,
  `remark` varchar(100) NOT NULL,
  `supp_info` varchar(255) DEFAULT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `airport_icao` varchar(4) DEFAULT NULL,
  `is_alternate` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `freq` (`freq`),
  KEY `checkpoint` (`checkpoint`),
  KEY `flightplan_id` (`navplan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Constraints for table `navplan`
--
ALTER TABLE `navplan`
  ADD CONSTRAINT `navplan_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `navplan_waypoints`
--
ALTER TABLE `navplan_waypoints`
  ADD CONSTRAINT `navplan_waypoints_ibfk_1` FOREIGN KEY (`navplan_id`) REFERENCES `navplan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
