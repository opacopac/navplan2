-- Domain: Geoname (navplan_backend/php-app/src/Navplan/Geoname)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `geonames`
--

CREATE TABLE IF NOT EXISTS `geonames` (
  `geonameid` int(10) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `asciiname` varchar(200) NOT NULL,
  `alternatenames` varchar(10000) NOT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `feature_class` char(1) NOT NULL,
  `feature_code` varchar(10) NOT NULL,
  `country_code` char(2) NOT NULL,
  `cc2` char(200) NOT NULL,
  `admin1_code` varchar(20) NOT NULL,
  `admin2_code` varchar(80) NOT NULL,
  `admin3_code` varchar(20) NOT NULL,
  `admin4_code` varchar(20) NOT NULL,
  `population` bigint(20) NOT NULL,
  `elevation` int(11) NOT NULL,
  `dem` int(11) NOT NULL,
  `timezone` varchar(40) NOT NULL,
  `modification_date` date NOT NULL,
  PRIMARY KEY (`geonameid`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `geonames_admin1codes`
--

CREATE TABLE IF NOT EXISTS `geonames_admin1codes` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `geonames_key` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `name_ascii` varchar(100) NOT NULL,
  `geonames_id` int(10) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `geonames_key` (`geonames_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `geonames_admin2codes`
--

CREATE TABLE IF NOT EXISTS `geonames_admin2codes` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `geonames_key` varchar(120) NOT NULL,
  `name` varchar(100) NOT NULL,
  `name_ascii` varchar(100) NOT NULL,
  `geonames_id` int(10) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `geonames_key` (`geonames_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `geonames_bak`
--

CREATE TABLE IF NOT EXISTS `geonames_bak` (
  `geonameid` int(10) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `asciiname` varchar(200) NOT NULL,
  `alternatenames` varchar(10000) NOT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `feature_class` char(1) NOT NULL,
  `feature_code` varchar(10) NOT NULL,
  `country_code` char(2) NOT NULL,
  `cc2` char(200) NOT NULL,
  `admin1_code` varchar(20) NOT NULL,
  `admin2_code` varchar(80) NOT NULL,
  `admin3_code` varchar(20) NOT NULL,
  `admin4_code` varchar(20) NOT NULL,
  `population` bigint(20) NOT NULL,
  `elevation` int(11) NOT NULL,
  `dem` int(11) NOT NULL,
  `timezone` varchar(40) NOT NULL,
  `modification_date` date NOT NULL,
  PRIMARY KEY (`geonameid`) USING BTREE,
  KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `geonames_eu`
--

CREATE TABLE IF NOT EXISTS `geonames_eu` (
  `geonameid` int(10) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `asciiname` varchar(200) NOT NULL,
  `alternatenames` varchar(10000) NOT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `feature_class` char(1) NOT NULL,
  `feature_code` varchar(10) NOT NULL,
  `country_code` char(2) NOT NULL,
  `cc2` char(200) NOT NULL,
  `admin1_code` varchar(20) NOT NULL,
  `admin2_code` varchar(80) NOT NULL,
  `admin3_code` varchar(20) NOT NULL,
  `admin4_code` varchar(20) NOT NULL,
  `population` bigint(20) NOT NULL,
  `elevation` int(11) NOT NULL,
  `dem` int(11) NOT NULL,
  `timezone` varchar(40) NOT NULL,
  `modification_date` date NOT NULL,
  PRIMARY KEY (`geonameid`) USING BTREE,
  KEY `name` (`name`),
  KEY `latitude` (`latitude`),
  KEY `longitude` (`longitude`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Indexes for table `geonames`
--
ALTER TABLE `geonames` ADD FULLTEXT KEY `name_alt_ft` (`name`,`alternatenames`);

--
-- Indexes for table `geonames_bak`
--
ALTER TABLE `geonames_bak` ADD FULLTEXT KEY `name_alt_ft` (`name`,`alternatenames`);

--
-- Indexes for table `geonames_eu`
--
ALTER TABLE `geonames_eu` ADD FULLTEXT KEY `name_alt_ft` (`name`,`alternatenames`);
