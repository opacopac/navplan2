-- Domain: AerodromeCircuit (navplan_backend/php-app/src/Navplan/AerodromeCircuit)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `ivao_circuits`
--

CREATE TABLE IF NOT EXISTS `ivao_circuits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `airportIcao` varchar(4) NOT NULL,
  `section` varchar(10) NOT NULL,
  `appendix` varchar(50) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `lines2d` multilinestring NOT NULL,
  PRIMARY KEY (`id`),
  KEY `airportIcao` (`airportIcao`),
  SPATIAL KEY `lines2d` (`lines2d`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
