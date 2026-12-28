-- Domain: Aircraft (navplan_backend/php-app/src/Navplan/Aircraft)

USE `tschanz_navplan`;

-- --------------------------------------------------------

--
-- Table structure for table `aircraft`
--

CREATE TABLE `aircraft` (
                            `id` int(10) UNSIGNED NOT NULL,
                            `user_id` int(10) UNSIGNED NOT NULL,
                            `vehicle_type` varchar(20) NOT NULL,
                            `registration` varchar(20) NOT NULL,
                            `icao_type` varchar(20) NOT NULL,
                            `speed` float UNSIGNED NOT NULL,
                            `speed_unit` varchar(5) NOT NULL,
                            `cruise_consumption` float UNSIGNED NOT NULL,
                            `consumption_unit` varchar(10) NOT NULL,
                            `fuel_type` varchar(20) DEFAULT NULL,
                            `bew` float UNSIGNED DEFAULT NULL,
                            `mtow` float UNSIGNED DEFAULT NULL,
                            `weight_unit` varchar(5) DEFAULT NULL,
                            `roc_sealevel` float UNSIGNED DEFAULT NULL,
                            `vertical_speed_unit` varchar(5) DEFAULT NULL,
                            `service_ceiling` float UNSIGNED DEFAULT NULL,
                            `altitude_unit` varchar(5) DEFAULT NULL,
                            `cruise_climb_speed` float UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

ALTER TABLE `aircraft`
    ADD PRIMARY KEY (`id`),
    ADD KEY `registration` (`registration`),
    ADD KEY `type` (`icao_type`),
    ADD KEY `user_id` (`user_id`);

ALTER TABLE `aircraft`
    MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Table structure for table `aircraft_perf_dist`
--

CREATE TABLE `aircraft_perf_dist` (
                                      `id` int(11) UNSIGNED NOT NULL,
                                      `aircraft_id` int(11) UNSIGNED NOT NULL,
                                      `type` varchar(20) NOT NULL,
                                      `profile_name` varchar(255) NOT NULL,
                                      `alt_ref` varchar(20) NOT NULL,
                                      `alt_steps` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                      `alt_unit` varchar(5) NOT NULL,
                                      `temp_ref` varchar(20) NOT NULL,
                                      `temp_steps` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                      `temp_unit` varchar(5) NOT NULL,
                                      `distances` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                      `distance_unit` varchar(5) NOT NULL,
                                      `headwind_dec_perc` float UNSIGNED NOT NULL,
                                      `headwind_dec_per_speed` float UNSIGNED NOT NULL,
                                      `tailwind_inc_perc` float UNSIGNED NOT NULL,
                                      `tailwind_inc_per_speed` float UNSIGNED NOT NULL,
                                      `speed_unit` varchar(5) NOT NULL,
                                      `grass_rwy_inc_perc` float UNSIGNED NOT NULL,
                                      `wet_rwy_inc_perc` float UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

ALTER TABLE `aircraft_perf_dist`
    ADD PRIMARY KEY (`id`),
    ADD KEY `aircraft_id` (`aircraft_id`);

ALTER TABLE `aircraft_perf_dist`
    MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Table structure for table `aircraft_weight_items`
--

CREATE TABLE `aircraft_weight_items` (
                                         `id` int(11) UNSIGNED NOT NULL,
                                         `aircraft_id` int(11) UNSIGNED NOT NULL,
                                         `type` varchar(20) NOT NULL,
                                         `name` varchar(100) NOT NULL,
                                         `arm_long` float NOT NULL,
                                         `arm_lat` float NOT NULL,
                                         `arm_unit` varchar(5) NOT NULL,
                                         `max_weight` float UNSIGNED DEFAULT NULL,
                                         `default_weight` float UNSIGNED DEFAULT NULL,
                                         `weight_unit` varchar(5) DEFAULT NULL,
                                         `max_fuel` float UNSIGNED DEFAULT NULL,
                                         `default_fuel` float UNSIGNED DEFAULT NULL,
                                         `fuel_unit` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

ALTER TABLE `aircraft_weight_items`
    ADD PRIMARY KEY (`id`),
    ADD KEY `aircraft_id` (`aircraft_id`);

ALTER TABLE `aircraft_weight_items`
    MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Table structure for table `aircraft_wnb_envelopes`
--

CREATE TABLE `aircraft_wnb_envelopes` (
                                          `id` int(11) UNSIGNED NOT NULL,
                                          `aircraft_id` int(11) UNSIGNED NOT NULL,
                                          `name` varchar(100) NOT NULL,
                                          `axis_type` varchar(30) NOT NULL,
                                          `lon_envelope` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                          `lat_envelope` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
                                          `arm_unit` varchar(5) NOT NULL,
                                          `weight_unit` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

ALTER TABLE `aircraft_wnb_envelopes`
    ADD PRIMARY KEY (`id`),
    ADD KEY `aircraft_id` (`aircraft_id`);

ALTER TABLE `aircraft_wnb_envelopes`
    MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;
