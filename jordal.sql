-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 31 déc. 2026 à 01:23
-- Version du serveur : 10.11.16-MariaDB
-- Version de PHP : 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `jordal`
--

-- --------------------------------------------------------

--
-- Structure de la table `blocks`
--

CREATE TABLE `blocks` (
  `blocker_id` int(11) NOT NULL,
  `blocked_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `blocks`
--

INSERT INTO `blocks` (`blocker_id`, `blocked_id`) VALUES
(3, 4);

-- --------------------------------------------------------

--
-- Structure de la table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `comments`
--

INSERT INTO `comments` (`id`, `post_id`, `user_id`, `content`, `created_at`) VALUES
(1, 1, 2, 'sa7a msaad', '2026-12-30 22:01:01'),
(2, 2, 4, 'wink ya marwen', '2026-12-30 22:16:11'),
(3, 4, 1, 'a7la ness', '2026-12-30 22:40:15'),
(4, 4, 2, 'Css a9wa jam3ya sa7bi', '2026-12-30 22:41:30'),
(5, 7, 3, 'you should use powerpoint hhhh', '2026-12-30 23:24:45'),
(6, 2, 3, 'fel kayss', '2026-12-30 23:25:04'),
(7, 9, 2, '9 ball for the win ! . het rayek chaos4real', '2026-12-30 23:29:12'),
(8, 8, 2, 'w ba3ed mat9olch 3lech l mtar matsobch', '2026-12-30 23:29:46'),
(9, 7, 2, 'Very Funny Rayen 🤣🤣', '2026-12-30 23:30:13'),
(10, 5, 1, 'wa3alykom', '2026-12-30 23:35:19'),
(11, 10, 1, 'The Goat is messi !!', '2026-12-30 23:35:56'),
(12, 8, 1, '+1', '2026-12-30 23:36:15'),
(13, 11, 4, 'Wooow', '2026-12-30 23:37:18'),
(14, 10, 4, 'No the Goat is Ronaldo Suiiiiiiii', '2026-12-30 23:37:40'),
(15, 5, 4, 'Hallo', '2026-12-30 23:38:10'),
(16, 1, 4, 'hiy', '2026-12-30 23:38:40'),
(17, 11, 5, 'Great Tuto', '2026-12-30 23:42:29'),
(18, 8, 5, 'Beautiful words, but reality speaks louder than promises. Tunisia needs actions, not just speeches', '2026-12-30 23:43:32'),
(19, 5, 5, 'Bonkour Wajih Cv?', '2026-12-30 23:44:15'),
(20, 2, 5, 'TD Analyse', '2026-12-30 23:44:42'),
(21, 12, 6, '🧐🧐', '2026-12-30 23:49:24'),
(22, 11, 6, 'What a start 👏👏👏', '2026-12-30 23:49:48'),
(23, 5, 6, 'ti winek ya wajiiih', '2026-12-30 23:50:14'),
(24, 2, 6, 'Habtlna algebre', '2026-12-30 23:50:28'),
(25, 13, 6, 'clack it Eya !', '2026-12-30 23:51:12'),
(26, 14, 7, 'Sfax la ??', '2026-12-31 00:02:13'),
(27, 13, 7, 'bravo eya ❤️❤️', '2026-12-31 00:02:51'),
(28, 2, 7, 'Ti laa laaa Hedha youthoorli TS Ti chbikom ya jema3', '2026-12-31 00:04:09'),
(29, 1, 7, 'ch7alek ya msaad', '2026-12-31 00:04:25'),
(30, 5, 7, 'ya wajih wa9teh mraw7 l safe9os', '2026-12-31 00:04:54'),
(31, 14, 8, 'ya Bichra kifeh revion', '2026-12-31 00:14:30'),
(32, 13, 8, 'ya3tik el sa7a ama belhy sir a3mel tarjma bel arbi mafhmt chy', '2026-12-31 00:14:54'),
(33, 11, 8, '7aja khol9a rrraby ya3fo', '2026-12-31 00:15:18'),
(34, 10, 8, '20 -30 years ago', '2026-12-31 00:15:32'),
(35, 4, 8, 'Curva nord Sfax', '2026-12-31 00:16:04'),
(36, 17, 7, '7ata ena belhy', '2026-12-31 00:18:30'),
(37, 17, 2, 'ija privee', '2026-12-31 00:19:22'),
(38, 18, 2, 'Heyla Heyla', '2026-12-31 00:19:30'),
(39, 1, 8, 'A7la ness', '2026-12-31 00:21:32');

-- --------------------------------------------------------

--
-- Structure de la table `follows`
--

CREATE TABLE `follows` (
  `follower_id` int(11) NOT NULL,
  `followed_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `follows`
--

INSERT INTO `follows` (`follower_id`, `followed_id`) VALUES
(1, 2),
(1, 4),
(2, 1),
(2, 3),
(2, 8),
(3, 2),
(4, 1),
(4, 2),
(5, 2),
(6, 1),
(6, 2),
(6, 5),
(7, 2),
(7, 5),
(7, 6),
(7, 8),
(8, 3),
(8, 7);

-- --------------------------------------------------------

--
-- Structure de la table `genres`
--

CREATE TABLE `genres` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `genres`
--

INSERT INTO `genres` (`id`, `name`) VALUES
(5, 'Academic'),
(1, 'Daily'),
(7, 'Food'),
(6, 'Football'),
(2, 'Personal'),
(3, 'Politics'),
(4, 'Research');

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `actor_id` int(11) NOT NULL,
  `type` enum('like','comment','share','follow','vote') NOT NULL,
  `post_id` int(11) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `actor_id`, `type`, `post_id`, `is_read`, `created_at`) VALUES
(1, 1, 4, 'follow', NULL, 1, '2026-12-30 22:22:11'),
(10, 4, 1, 'follow', NULL, 0, '2026-12-30 22:24:22'),
(11, 4, 1, 'comment', 4, 0, '2026-12-30 22:40:15'),
(12, 4, 1, 'share', 4, 0, '2026-12-30 22:40:16'),
(13, 4, 2, 'vote', 4, 0, '2026-12-30 22:40:44'),
(14, 4, 2, 'like', 4, 0, '2026-12-30 22:40:54'),
(15, 4, 2, 'comment', 4, 0, '2026-12-30 22:41:30'),
(16, 3, 2, 'follow', NULL, 1, '2026-12-30 22:47:10'),
(19, 2, 1, 'share', 5, 1, '2026-12-30 23:20:59'),
(20, 2, 1, 'follow', NULL, 1, '2026-12-30 23:21:00'),
(21, 1, 3, 'like', 7, 1, '2026-12-30 23:24:23'),
(22, 1, 3, 'comment', 7, 1, '2026-12-30 23:24:45'),
(23, 2, 3, 'like', 5, 1, '2026-12-30 23:24:49'),
(24, 4, 3, 'vote', 4, 0, '2026-12-30 23:24:53'),
(25, 2, 3, 'comment', 2, 1, '2026-12-30 23:25:04'),
(26, 2, 3, 'share', 2, 1, '2026-12-30 23:25:07'),
(27, 2, 3, 'follow', NULL, 1, '2026-12-30 23:25:16'),
(32, 3, 2, 'vote', 9, 0, '2026-12-30 23:28:27'),
(33, 3, 2, 'like', 9, 0, '2026-12-30 23:28:30'),
(34, 3, 2, 'comment', 9, 0, '2026-12-30 23:29:12'),
(36, 3, 2, 'comment', 8, 0, '2026-12-30 23:29:46'),
(37, 1, 2, 'comment', 7, 1, '2026-12-30 23:30:13'),
(38, 1, 2, 'like', 7, 1, '2026-12-30 23:30:16'),
(39, 1, 2, 'share', 7, 1, '2026-12-30 23:30:17'),
(40, 4, 2, 'share', 4, 0, '2026-12-30 23:30:23'),
(41, 3, 1, 'vote', 9, 0, '2026-12-30 23:34:54'),
(42, 3, 1, 'like', 9, 0, '2026-12-30 23:34:57'),
(43, 3, 1, 'like', 8, 0, '2026-12-30 23:34:59'),
(44, 2, 1, 'comment', 5, 1, '2026-12-30 23:35:19'),
(45, 2, 1, 'like', 5, 1, '2026-12-30 23:35:21'),
(49, 4, 1, 'like', 4, 0, '2026-12-30 23:35:30'),
(50, 4, 1, 'vote', 4, 0, '2026-12-30 23:35:31'),
(51, 2, 1, 'share', 10, 1, '2026-12-30 23:35:38'),
(52, 2, 1, 'comment', 10, 1, '2026-12-30 23:35:56'),
(53, 2, 1, 'like', 10, 1, '2026-12-30 23:36:03'),
(54, 3, 1, 'comment', 8, 0, '2026-12-30 23:36:15'),
(55, 3, 1, 'share', 8, 0, '2026-12-30 23:36:16'),
(56, 1, 4, 'like', 11, 0, '2026-12-30 23:37:12'),
(57, 1, 4, 'comment', 11, 0, '2026-12-30 23:37:18'),
(58, 2, 4, 'comment', 10, 1, '2026-12-30 23:37:40'),
(59, 2, 4, 'like', 10, 1, '2026-12-30 23:37:41'),
(60, 2, 4, 'share', 10, 1, '2026-12-30 23:37:42'),
(61, 1, 4, 'like', 7, 0, '2026-12-30 23:37:46'),
(62, 2, 4, 'comment', 5, 1, '2026-12-30 23:38:10'),
(63, 2, 4, 'like', 5, 1, '2026-12-30 23:38:12'),
(64, 2, 4, 'share', 5, 1, '2026-12-30 23:38:13'),
(65, 1, 4, 'comment', 1, 0, '2026-12-30 23:38:40'),
(66, 1, 4, 'share', 1, 0, '2026-12-30 23:38:46'),
(67, 4, 5, 'like', 12, 0, '2026-12-30 23:42:21'),
(68, 1, 5, 'comment', 11, 0, '2026-12-30 23:42:29'),
(70, 1, 5, 'share', 11, 0, '2026-12-30 23:42:32'),
(71, 1, 5, 'like', 11, 0, '2026-12-30 23:42:34'),
(72, 3, 5, 'comment', 8, 0, '2026-12-30 23:43:32'),
(74, 1, 5, 'share', 7, 0, '2026-12-30 23:43:37'),
(75, 1, 5, 'like', 7, 0, '2026-12-30 23:43:39'),
(76, 2, 5, 'follow', NULL, 1, '2026-12-30 23:43:56'),
(77, 2, 5, 'like', 5, 1, '2026-12-30 23:44:03'),
(78, 2, 5, 'comment', 5, 1, '2026-12-30 23:44:15'),
(82, 4, 5, 'vote', 4, 0, '2026-12-30 23:44:26'),
(83, 2, 5, 'comment', 2, 1, '2026-12-30 23:44:42'),
(84, 1, 5, 'like', 1, 0, '2026-12-30 23:44:44'),
(85, 5, 6, 'follow', NULL, 0, '2026-12-30 23:48:23'),
(86, 2, 6, 'follow', NULL, 1, '2026-12-30 23:48:28'),
(87, 1, 6, 'follow', NULL, 0, '2026-12-30 23:48:30'),
(88, 4, 6, 'like', 12, 0, '2026-12-30 23:48:33'),
(89, 4, 6, 'comment', 12, 0, '2026-12-30 23:49:24'),
(90, 4, 6, 'share', 12, 0, '2026-12-30 23:49:26'),
(91, 1, 6, 'like', 11, 0, '2026-12-30 23:49:27'),
(92, 1, 6, 'comment', 11, 0, '2026-12-30 23:49:48'),
(93, 3, 6, 'like', 8, 0, '2026-12-30 23:49:52'),
(94, 2, 6, 'share', 10, 1, '2026-12-30 23:49:58'),
(95, 1, 6, 'like', 7, 0, '2026-12-30 23:50:01'),
(96, 2, 6, 'share', 5, 1, '2026-12-30 23:50:03'),
(97, 2, 6, 'comment', 5, 1, '2026-12-30 23:50:14'),
(98, 2, 6, 'like', 2, 1, '2026-12-30 23:50:18'),
(99, 2, 6, 'comment', 2, 1, '2026-12-30 23:50:28'),
(100, 1, 6, 'share', 1, 0, '2026-12-30 23:50:31'),
(101, 1, 6, 'like', 1, 0, '2026-12-30 23:50:32'),
(102, 2, 6, 'like', 5, 1, '2026-12-30 23:50:40'),
(103, 5, 6, 'like', 13, 0, '2026-12-30 23:50:46'),
(104, 5, 6, 'comment', 13, 0, '2026-12-30 23:51:12'),
(106, 5, 6, 'share', 13, 0, '2026-12-30 23:51:14'),
(107, 6, 4, 'like', 14, 0, '2026-12-30 23:53:49'),
(108, 5, 4, 'like', 13, 0, '2026-12-30 23:59:30'),
(109, 6, 7, 'follow', NULL, 0, '2026-12-31 00:01:58'),
(110, 4, 7, 'like', 15, 0, '2026-12-31 00:01:59'),
(111, 6, 7, 'like', 14, 0, '2026-12-31 00:02:01'),
(112, 6, 7, 'comment', 14, 0, '2026-12-31 00:02:13'),
(113, 6, 7, 'share', 14, 0, '2026-12-31 00:02:13'),
(114, 5, 7, 'like', 13, 0, '2026-12-31 00:02:16'),
(115, 5, 7, 'share', 13, 0, '2026-12-31 00:02:18'),
(116, 5, 7, 'comment', 13, 0, '2026-12-31 00:02:51'),
(117, 4, 7, 'like', 12, 0, '2026-12-31 00:02:54'),
(118, 4, 7, 'share', 15, 0, '2026-12-31 00:03:19'),
(119, 2, 7, 'follow', NULL, 1, '2026-12-31 00:03:22'),
(120, 5, 7, 'follow', NULL, 0, '2026-12-31 00:03:24'),
(121, 2, 7, 'comment', 2, 1, '2026-12-31 00:04:09'),
(122, 2, 7, 'like', 2, 1, '2026-12-31 00:04:13'),
(123, 2, 7, 'share', 2, 1, '2026-12-31 00:04:14'),
(124, 1, 7, 'share', 1, 0, '2026-12-31 00:04:15'),
(125, 1, 7, 'comment', 1, 0, '2026-12-31 00:04:25'),
(126, 4, 7, 'vote', 4, 0, '2026-12-31 00:04:33'),
(127, 2, 7, 'like', 5, 1, '2026-12-31 00:04:37'),
(128, 2, 7, 'comment', 5, 1, '2026-12-31 00:04:54'),
(129, 2, 7, 'share', 5, 1, '2026-12-31 00:04:55'),
(130, 1, 7, 'like', 7, 0, '2026-12-31 00:04:58'),
(131, 1, 7, 'like', 11, 0, '2026-12-31 00:05:10'),
(132, 1, 7, 'share', 11, 0, '2026-12-31 00:05:11'),
(133, 4, 8, 'like', 15, 0, '2026-12-31 00:14:19'),
(134, 6, 8, 'like', 14, 0, '2026-12-31 00:14:20'),
(135, 6, 8, 'comment', 14, 0, '2026-12-31 00:14:30'),
(136, 5, 8, 'comment', 13, 0, '2026-12-31 00:14:54'),
(137, 4, 8, 'like', 12, 0, '2026-12-31 00:14:59'),
(138, 4, 8, 'share', 12, 0, '2026-12-31 00:15:00'),
(139, 1, 8, 'like', 11, 0, '2026-12-31 00:15:02'),
(140, 1, 8, 'comment', 11, 0, '2026-12-31 00:15:18'),
(141, 1, 8, 'share', 11, 0, '2026-12-31 00:15:19'),
(142, 2, 8, 'like', 10, 1, '2026-12-31 00:15:23'),
(143, 2, 8, 'comment', 10, 1, '2026-12-31 00:15:32'),
(144, 3, 8, 'vote', 9, 0, '2026-12-31 00:15:35'),
(145, 3, 8, 'like', 8, 0, '2026-12-31 00:15:38'),
(146, 3, 8, 'like', 9, 0, '2026-12-31 00:15:39'),
(147, 3, 8, 'follow', NULL, 0, '2026-12-31 00:15:44'),
(148, 7, 8, 'follow', NULL, 1, '2026-12-31 00:15:44'),
(149, 4, 8, 'vote', 4, 0, '2026-12-31 00:15:50'),
(150, 4, 8, 'comment', 4, 0, '2026-12-31 00:16:04'),
(151, 2, 8, 'like', 2, 1, '2026-12-31 00:16:07'),
(152, 2, 8, 'share', 2, 1, '2026-12-31 00:16:08'),
(153, 1, 8, 'like', 1, 0, '2026-12-31 00:16:09'),
(154, 1, 8, 'share', 1, 0, '2026-12-31 00:16:10'),
(155, 8, 7, 'like', 17, 0, '2026-12-31 00:18:12'),
(156, 8, 7, 'comment', 17, 0, '2026-12-31 00:18:30'),
(157, 8, 7, 'share', 17, 0, '2026-12-31 00:18:30'),
(158, 8, 7, 'follow', NULL, 0, '2026-12-31 00:18:54'),
(159, 8, 2, 'comment', 17, 0, '2026-12-31 00:19:22'),
(160, 8, 2, 'like', 17, 0, '2026-12-31 00:19:23'),
(161, 7, 2, 'comment', 18, 0, '2026-12-31 00:19:30'),
(162, 7, 2, 'like', 18, 0, '2026-12-31 00:19:31'),
(163, 4, 2, 'like', 15, 0, '2026-12-31 00:19:33'),
(164, 6, 2, 'share', 14, 0, '2026-12-31 00:19:35'),
(165, 5, 2, 'like', 13, 0, '2026-12-31 00:19:36'),
(166, 1, 2, 'like', 11, 0, '2026-12-31 00:19:40'),
(168, 8, 2, 'follow', NULL, 0, '2026-12-31 00:19:51'),
(169, 7, 8, 'like', 18, 0, '2026-12-31 00:21:03'),
(170, 1, 8, 'like', 7, 0, '2026-12-31 00:21:17'),
(171, 1, 8, 'comment', 1, 0, '2026-12-31 00:21:32');

-- --------------------------------------------------------

--
-- Structure de la table `poll_options`
--

CREATE TABLE `poll_options` (
  `post_id` int(11) NOT NULL,
  `position` tinyint(4) NOT NULL,
  `label` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `poll_options`
--

INSERT INTO `poll_options` (`post_id`, `position`, `label`) VALUES
(4, 0, 'Css'),
(4, 1, 'Usma'),
(9, 0, '8 ball pool'),
(9, 1, '9 ball pool'),
(9, 2, '10 ball pool'),
(9, 3, 'Snooker');

-- --------------------------------------------------------

--
-- Structure de la table `poll_votes`
--

CREATE TABLE `poll_votes` (
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `position` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `poll_votes`
--

INSERT INTO `poll_votes` (`post_id`, `user_id`, `position`) VALUES
(4, 1, 0),
(4, 2, 0),
(4, 3, 0),
(4, 4, 1),
(4, 5, 0),
(4, 7, 0),
(4, 8, 0),
(9, 1, 0),
(9, 2, 1),
(9, 3, 3),
(9, 8, 0);

-- --------------------------------------------------------

--
-- Structure de la table `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `content` text NOT NULL,
  `media` varchar(255) DEFAULT NULL,
  `media_type` enum('image','video') DEFAULT NULL,
  `shares` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `genre` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `posts`
--

INSERT INTO `posts` (`id`, `user_id`, `content`, `media`, `media_type`, `shares`, `created_at`, `genre`) VALUES
(1, 1, 'hellow', NULL, NULL, 5, '2026-12-30 22:57:55', NULL),
(2, 2, '🤣a7la ness', 'uploads/153cd8b1d712dfc8ffcbbe34.jpg', 'image', 3, '2026-12-30 23:04:06', NULL),
(4, 4, 'chkon bech yerba7', NULL, NULL, 2, '2026-12-30 23:21:54', NULL),
(5, 2, 'salem', NULL, NULL, 4, '2026-12-30 23:46:52', 'Personal'),
(7, 1, 'I think i should use more davinci than adobe\r\ngive me your opinion in comments', NULL, NULL, 4, '2026-12-31 00:18:47', 'Personal'),
(8, 3, 'Tunisia a nation shaped by history, driven by hope, and facing difficult questions.\r\nBetween political decisions and people\'s voices, the future remains a national conversation\r\nBecause understanding our reality is the first step toward shaping tomorrow.👍🤔', NULL, NULL, 1, '2026-12-31 00:24:19', 'Politics'),
(9, 3, 'What you Prefer 🎱', NULL, NULL, 1, '2026-12-31 00:27:14', 'Daily'),
(10, 2, 'Which football style better : Now or 20-30 years ago ??🤔', NULL, NULL, 3, '2026-12-31 00:32:30', 'Football'),
(11, 1, 'Turn ordinary photos into dramatic black & white masterpieces. 🖤\r\nLearn the art of cinematic editing in just 1 minute with Photoshop!', 'uploads/465a2bd350a549ce75b5396a.mp4', 'video', 4, '2026-12-31 00:33:53', 'Academic'),
(12, 4, 'Happy new year 🤫🤫', 'uploads/d5b7d505cdbf64c53321f78c.jpg', 'image', 2, '2026-12-31 00:41:01', 'Daily'),
(13, 5, 'L\'illusion de la liberté\r\nNous passons notre vie à chercher la liberté, sans jamais nous demander si nous ne sommes pas prisonniers de nos propres désirs.\r\nPeut-être que le véritable enfermement n\'est pas derrière des murs, mais dans les pensées que nous n\'avons jamais osé remettre en question.\r\nCar parfois, le plus grand acte de liberté consiste à se libérer de ce que l\'on croit être soi-même.', NULL, NULL, 3, '2026-12-31 00:46:44', 'Personal'),
(14, 6, '2 Disponible Tunis Nabel 5 Janvier m3a 1 pm\r\ncontact moi MP', NULL, NULL, 2, '2026-12-31 00:53:20', 'Daily'),
(15, 4, 'و هذكهو', 'uploads/54cc8e18972f07c2c610cac9.mp4', 'video', 1, '2026-12-31 00:58:30', 'Daily'),
(17, 8, 'Winkom ya group belhy chkon yfasrli archii', NULL, NULL, 13, '2026-12-31 01:14:17', 'Daily'),
(18, 7, 'هذي جوع عقاب ليل😂❤️\r\nmon reccet , Bnet a3tiwni raykom Paalease', 'uploads/c7e3c3570ae44c341c46a826.mp4', 'video', 0, '2026-12-31 01:18:09', 'Food');

-- --------------------------------------------------------

--
-- Structure de la table `post_likes`
--

CREATE TABLE `post_likes` (
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `post_likes`
--

INSERT INTO `post_likes` (`post_id`, `user_id`) VALUES
(1, 1),
(1, 2),
(1, 5),
(1, 6),
(1, 8),
(2, 2),
(2, 4),
(2, 6),
(2, 7),
(2, 8),
(4, 1),
(4, 2),
(4, 4),
(5, 1),
(5, 3),
(5, 4),
(5, 5),
(5, 6),
(5, 7),
(7, 2),
(7, 3),
(7, 4),
(7, 5),
(7, 6),
(7, 7),
(7, 8),
(8, 1),
(8, 6),
(8, 8),
(9, 1),
(9, 2),
(9, 8),
(10, 1),
(10, 4),
(10, 8),
(11, 1),
(11, 2),
(11, 4),
(11, 5),
(11, 6),
(11, 7),
(11, 8),
(12, 5),
(12, 6),
(12, 7),
(12, 8),
(13, 2),
(13, 4),
(13, 6),
(13, 7),
(14, 4),
(14, 7),
(14, 8),
(15, 2),
(15, 7),
(15, 8),
(17, 2),
(17, 7),
(18, 2),
(18, 8);

-- --------------------------------------------------------

--
-- Structure de la table `post_shares`
--

CREATE TABLE `post_shares` (
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `post_shares`
--

INSERT INTO `post_shares` (`post_id`, `user_id`) VALUES
(1, 1),
(1, 4),
(1, 6),
(1, 7),
(1, 8),
(2, 3),
(2, 7),
(2, 8),
(4, 1),
(4, 2),
(5, 1),
(5, 4),
(5, 6),
(5, 7),
(7, 1),
(7, 2),
(7, 5),
(8, 1),
(9, 3),
(10, 1),
(10, 4),
(10, 6),
(11, 1),
(11, 5),
(11, 7),
(11, 8),
(12, 6),
(12, 8),
(13, 6),
(13, 7),
(14, 2),
(14, 7),
(15, 7),
(17, 7),
(17, 8);

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `display_name` varchar(50) NOT NULL,
  `bio` varchar(255) NOT NULL DEFAULT '',
  `avatar` varchar(255) NOT NULL DEFAULT 'assests/default-avatar.svg',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `display_name`, `bio`, `avatar`, `created_at`) VALUES
(1, 'Chaos4real', 'mohamedmsaad234@gmail.com', '$2y$10$llQDsP5QbvUdZ4ZHolYnb.3epS3qg1P0SW9vLU0MMQwG.CmaLCoTC', 'Chaos4real', 'Artist.\r\nEditor/Graphic Designer', 'uploads/7d51a9cc9f819be3a3787c3c.jpg', '2026-12-30 21:57:42'),
(2, 'Djooo', 'aydiwajih0@gmail.com', '$2y$10$2TlDtE1AM8K1ucOVrYsVLuFZdto4trC6IZ6ZZOat7ZjVs/N0RAo/e', 'Djooo', 'Absolute Cinema', 'uploads/7878122648b3d1ca3a12e01f.jpg', '2026-12-30 21:59:37'),
(3, 'RayenTangarovich', 'medrayentangara@gmail.com', '$2y$10$QkO5sYsaAtbk2cI1s5b8/OhppIL1ocsIClu57Bs8o.uZAqECKCsqK', 'RayenTangarovich', '7ara Bex w ansa el Ex', 'uploads/1e658ea47ea8871216aa7177.jpg', '2026-12-30 22:12:47'),
(4, 'boukha', 'ahmedalimi@gmail.com', '$2y$10$b6sooefK6TSnJT76y1Pn6uuCK4wUqjx/A0BD3IP2Ga8qboepMnjOm', 'boukha', 'chabiba l3ajiba', 'uploads/61f3320c9d31205cf14dcb23.jpg', '2026-12-30 22:13:44'),
(5, 'Eyaa', 'eyalmakki@gmail.com', '$2y$10$lhCYfKsJMIg8JbhMCUn4fOzGXtcbvJMI56DADkflo.35rmf6mXssi', 'Eyaa', '', 'assests/default-avatar.svg', '2026-12-30 23:42:13'),
(6, 'Bichraa', 'bochramhedhbi@gmail.com', '$2y$10$BNNz/soxa9mNHbWkjEBecejl9AjXRFMaTaRY.l/vl0P/3UfuVP69q', 'Bichraa', '', 'uploads/812a4cfd0da2515e7588540a.jpg', '2026-12-30 23:47:29'),
(7, 'Ameni', 'amenitrifaa@gmail.com', '$2y$10$UkI8V.5v9tsT2RJjsZVYwuCTHsMU1oBv1ZeyNDpYjutMkkPxWS.5.', 'Ameni', 'Cats and Food', 'uploads/636b15a9da69732ecf8fdf4f.jpg', '2026-12-31 00:00:12'),
(8, 'Msaad', 'mohamed.msaad@etudiant-fst.utm.tn', '$2y$10$q6JT26pXL4veiSEW8OkJwuSgTNS6D32wUf5skLOWo6QS6cMSSFeOe', 'Msaad', 'Mechni Fehm 7ata chy', 'uploads/689a025927d830ae4b50ee7a.jpg', '2026-12-31 00:10:38');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `blocks`
--
ALTER TABLE `blocks`
  ADD PRIMARY KEY (`blocker_id`,`blocked_id`),
  ADD KEY `blocked_id` (`blocked_id`);

--
-- Index pour la table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `follows`
--
ALTER TABLE `follows`
  ADD PRIMARY KEY (`follower_id`,`followed_id`),
  ADD KEY `followed_id` (`followed_id`);

--
-- Index pour la table `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `actor_id` (`actor_id`),
  ADD KEY `post_id` (`post_id`);

--
-- Index pour la table `poll_options`
--
ALTER TABLE `poll_options`
  ADD PRIMARY KEY (`post_id`,`position`);

--
-- Index pour la table `poll_votes`
--
ALTER TABLE `poll_votes`
  ADD PRIMARY KEY (`post_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `post_likes`
--
ALTER TABLE `post_likes`
  ADD PRIMARY KEY (`post_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `post_shares`
--
ALTER TABLE `post_shares`
  ADD PRIMARY KEY (`post_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT pour la table `genres`
--
ALTER TABLE `genres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=172;

--
-- AUTO_INCREMENT pour la table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `blocks`
--
ALTER TABLE `blocks`
  ADD CONSTRAINT `blocks_ibfk_1` FOREIGN KEY (`blocker_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blocks_ibfk_2` FOREIGN KEY (`blocked_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `follows`
--
ALTER TABLE `follows`
  ADD CONSTRAINT `follows_ibfk_1` FOREIGN KEY (`follower_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `follows_ibfk_2` FOREIGN KEY (`followed_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_3` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `poll_options`
--
ALTER TABLE `poll_options`
  ADD CONSTRAINT `poll_options_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `poll_votes`
--
ALTER TABLE `poll_votes`
  ADD CONSTRAINT `poll_votes_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `poll_votes_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `post_likes`
--
ALTER TABLE `post_likes`
  ADD CONSTRAINT `post_likes_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `post_likes_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `post_shares`
--
ALTER TABLE `post_shares`
  ADD CONSTRAINT `post_shares_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `post_shares_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
