-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sty 22, 2026 at 10:37 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cinema_system_new`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `ar_internal_metadata`
--

CREATE TABLE `ar_internal_metadata` (
  `key` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ar_internal_metadata`
--

INSERT INTO `ar_internal_metadata` (`key`, `value`, `created_at`, `updated_at`) VALUES
('environment', 'development', '2026-01-11 19:41:29.583981', '2026-01-11 19:41:29.583986');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `screening_id` int(11) NOT NULL,
  `seat_number` varchar(20) NOT NULL,
  `status` enum('paid','booked','cancelled','returned') NOT NULL DEFAULT 'paid',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `screening_id`, `seat_number`, `status`, `created_at`) VALUES
(1, 5, 3, 'R14-S4', 'cancelled', '2026-01-22 18:51:16'),
(2, 5, 3, 'R10-S6', 'cancelled', '2026-01-22 18:51:16'),
(3, 5, 3, 'R12-S7', 'cancelled', '2026-01-22 19:22:50'),
(4, 5, 3, 'R12-S8', 'cancelled', '2026-01-22 19:25:51'),
(5, 5, 3, 'R12-S6', 'cancelled', '2026-01-22 19:29:40'),
(6, 5, 3, 'R12-S5', 'paid', '2026-01-22 19:36:37'),
(7, 5, 3, 'R12-S4', 'paid', '2026-01-22 19:42:12'),
(8, 5, 3, 'R12-S7', 'paid', '2026-01-22 19:44:03'),
(9, 5, 3, 'R12-S8', 'paid', '2026-01-22 19:46:39'),
(10, 5, 3, 'R9-S6', 'paid', '2026-01-22 19:48:46'),
(11, 5, 3, 'R10-S9', 'paid', '2026-01-22 19:49:54'),
(12, 5, 3, 'R14-S4', 'paid', '2026-01-22 19:52:15'),
(13, 5, 3, 'R14-S2', 'paid', '2026-01-22 19:53:06'),
(14, 5, 5, 'R12-S4', 'paid', '2026-01-22 21:15:19'),
(15, 5, 5, 'R11-S7', 'paid', '2026-01-22 21:15:19');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `halls`
--

CREATE TABLE `halls` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `seats` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `layout_data` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `halls`
--

INSERT INTO `halls` (`id`, `name`, `seats`, `created_at`, `layout_data`) VALUES
(1, 'sala 1 (normalna)', 134, '2025-12-12 19:57:40', '[[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,1,1,3,3,3,3,3,3,3,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,2,5,2,5,2,5,2,5,2,5,2,5,0],[0,2,5,2,5,2,5,2,5,2,5,2,5,0,0]]'),
(2, 'test', 5, '2026-01-20 21:30:59', '[[0,1,2,5,3,1,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]'),
(4, 'sala 2 (normalna)', 124, '2026-01-22 21:48:51', '[[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,3,3,3,3,3,3,3,3,3,3,3,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,1,1,1,1,1,1,1,1,1,1,1,0,0],[0,0,2,5,2,5,1,2,5,2,5,2,5,0,0],[0,0,2,5,2,5,1,2,5,2,5,2,5,0,0],[2,5,2,5,2,5,2,5,2,5,2,5,2,5,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `movies`
--

CREATE TABLE `movies` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `duration` int(11) NOT NULL,
  `release_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `youtube_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `title`, `description`, `duration`, `release_date`, `end_date`, `image_url`, `created_at`, `youtube_link`) VALUES
(1, 'Avatar 3: Ogień i Popiół', 'Powrót na Pandorę w nowej odsłonie.', 190, '2025-12-14', '2026-01-24', 'https://fwcdn.pl/fpo/30/81/603081/8214512.3.jpg', '2025-12-01 15:44:42', 'https://www.youtube.com/watch?v=UkwsRsZbY5s'),
(3, 'Shrek 5', 'Ogry wracają na bagna.', 95, '2026-07-01', '2026-08-27', 'https://fwcdn.pl/fpo/53/49/795349/8135251.3.jpg', '2025-12-01 15:44:42', 'https://www.youtube.com/watch?v=Ieq1OXqH0w8'),
(4, 'Zwierzogród 2', 'Kiedy w tętniącym życiem Zwierzogrodzie pojawia się nowa zagadka, Nick i Judy muszą ponownie połączyć siły.', 108, '2025-11-23', '2026-02-15', 'https://fwcdn.pl/fpo/14/62/10051462/8180728.3.jpg', '2025-12-01 15:44:42', 'https://www.youtube.com/watch?v=nQ0rdnDCbsY'),
(5, 'Pięć koszmarnych nocy 2', 'Były ochroniarz Mike (Josh Hutcherson) i policjantka Vanessa kontynuują walkę z mroczną przeszłością pizzerii Freddy`ego.', 105, '2025-12-05', '2026-01-05', 'https://m.media-amazon.com/images/M/MV5BODRkYWE2NzUtNmFiNS00NWRlLWI5OGYtZDU1YTZmMjU2OGYzXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', '2025-12-01 15:44:42', 'https://www.youtube.com/watch?v=FgSYl_YnTUQ'),
(6, 'JUJUTSU KAISEN: Execution Shibuya Incident x The Culling Game', 'Na tętniącą życiem Shibuyę, pełną tłumów szykujących się na Halloween, spada klątwa zmieniająca losy świata.', 88, '2025-12-12', '2025-12-15', 'https://m.media-amazon.com/images/M/MV5BMjBlNTExMDAtMWZjZi00MDc5LWFkMjgtZDU0ZWQ5ODk3YWY5XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', '2025-12-01 15:44:42', 'https://www.youtube.com/watch?v=czMB5PPVwS4');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pricing_rules`
--

CREATE TABLE `pricing_rules` (
  `id` bigint(20) NOT NULL,
  `days_before` int(11) DEFAULT NULL,
  `price_base` decimal(10,0) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `schema_migrations`
--

CREATE TABLE `schema_migrations` (
  `version` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schema_migrations`
--

INSERT INTO `schema_migrations` (`version`) VALUES
('20260111194114');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `screenings`
--

CREATE TABLE `screenings` (
  `id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `hall_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `cancelled` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `screenings`
--

INSERT INTO `screenings` (`id`, `movie_id`, `hall_id`, `date`, `time`, `cancelled`, `created_at`) VALUES
(1, 4, 1, '2026-01-12', '00:00:00', 0, '2026-01-11 21:11:30'),
(2, 4, 1, '2026-01-12', '22:11:00', 0, '2026-01-11 21:11:52'),
(3, 4, 1, '2026-01-24', '19:30:00', 0, '2026-01-22 18:30:28'),
(4, 4, 4, '2026-01-25', '21:50:00', 0, '2026-01-22 20:50:46'),
(5, 6, 4, '2026-01-25', '23:53:00', 0, '2026-01-22 20:51:01'),
(6, 6, 1, '2026-01-25', '11:51:00', 0, '2026-01-22 20:51:13');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_digest` varchar(255) NOT NULL,
  `role` enum('user','employee','admin') NOT NULL DEFAULT 'user',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expires` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_digest`, `role`, `created_at`, `reset_token`, `reset_token_expires`) VALUES
(3, 'admin', 'admin@admin', '$2a$12$kYGY.XzTnRFoSef5j8i71eJKSrdPES5LLsOukgS/hbDKIftFEgeBa', 'admin', '2026-01-11 18:53:50', NULL, NULL),
(4, 'bartosz budyń', 'zimnybudyn@gmail.com', '$2a$12$uJWv5jmaEf/70jfCMbMxauyIPTqIOn7LOgdwXfRI9m4jIe/z1oaUu', 'employee', '2026-01-20 20:53:22', NULL, NULL),
(5, 'ktos', 'wet_rat@o2.pl', '$2a$12$T.IYJHHtPi14lm/BhBviTOMLm1heLSAW4N8ot7nauKfNzMmTKqc9y', 'user', '2026-01-22 18:36:14', NULL, NULL);

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `ar_internal_metadata`
--
ALTER TABLE `ar_internal_metadata`
  ADD PRIMARY KEY (`key`);

--
-- Indeksy dla tabeli `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `screening_id` (`screening_id`);

--
-- Indeksy dla tabeli `halls`
--
ALTER TABLE `halls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `name` (`name`);

--
-- Indeksy dla tabeli `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `title` (`title`);

--
-- Indeksy dla tabeli `pricing_rules`
--
ALTER TABLE `pricing_rules`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `schema_migrations`
--
ALTER TABLE `schema_migrations`
  ADD PRIMARY KEY (`version`);

--
-- Indeksy dla tabeli `screenings`
--
ALTER TABLE `screenings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `hall_id` (`hall_id`),
  ADD KEY `date` (`date`);

--
-- Indeksy dla tabeli `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role` (`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `halls`
--
ALTER TABLE `halls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pricing_rules`
--
ALTER TABLE `pricing_rules`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `screenings`
--
ALTER TABLE `screenings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `screenings`
--
ALTER TABLE `screenings`
  ADD CONSTRAINT `fk_screening_hall` FOREIGN KEY (`hall_id`) REFERENCES `halls` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_screening_movie` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
