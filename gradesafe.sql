-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 21 déc. 2026 à 18:06
-- Version du serveur : 10.11.16-MariaDB
-- Version de PHP : 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gradesafe`
--

-- --------------------------------------------------------

--
-- Structure de la table `app_state`
--

CREATE TABLE `app_state` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(60) NOT NULL,
  `value` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `app_state`
--

INSERT INTO `app_state` (`user_id`, `name`, `value`) VALUES
(1, 'gradesafe.importMetadata', '{\"selects\":[\"Informatique\",\"GI\",\"S1\",\"GI-101\"],\"examDate\":\"\",\"applyAll\":true,\"files\":[{\"name\":\"scanner-qa.pdf\",\"size\":14,\"type\":\"application\\/pdf\"}]}'),
(1, 'gradesafe.imports', '[]');

-- --------------------------------------------------------

--
-- Structure de la table `fields`
--

CREATE TABLE `fields` (
  `code` varchar(30) NOT NULL,
  `name` varchar(150) NOT NULL,
  `department` varchar(150) NOT NULL,
  `levels` varchar(100) NOT NULL,
  `capacity` smallint(5) UNSIGNED NOT NULL,
  `status` enum('Actif','Inactif') NOT NULL DEFAULT 'Actif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `fields`
--

INSERT INTO `fields` (`code`, `name`, `department`, `levels`, `capacity`, `status`, `created_at`) VALUES
('GC', 'Génie Civil', 'Technologie', 'Licence / Master', 80, 'Actif', '2026-12-14 09:33:23'),
('GI', 'Génie Informatique', 'Informatique', 'Licence / Master', 120, 'Actif', '2026-12-14 09:33:23'),
('GM', 'Management', 'Sciences économiques', 'Licence / Master', 100, 'Actif', '2026-12-14 09:33:23');

-- --------------------------------------------------------

--
-- Structure de la table `grades`
--

CREATE TABLE `grades` (
  `student_id` varchar(40) NOT NULL,
  `exam` decimal(4,2) DEFAULT NULL,
  `cc` decimal(4,2) DEFAULT NULL,
  `status` enum('pending','validated','rejected','deleted') NOT NULL DEFAULT 'pending',
  `student_name` varchar(150) NOT NULL DEFAULT '',
  `student_group` varchar(100) NOT NULL DEFAULT '',
  `is_created` tinyint(1) NOT NULL DEFAULT 0,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `grades`
--

INSERT INTO `grades` (`student_id`, `exam`, `cc`, `status`, `student_name`, `student_group`, `is_created`, `is_deleted`, `updated_at`) VALUES
('2026-001', 15.00, 16.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-002', 16.00, 13.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-003', 12.00, 15.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-004', 17.00, 12.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-005', 13.00, 15.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-006', 12.00, 14.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-007', 13.00, 14.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-008', 15.00, 12.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-009', 13.00, 10.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-010', 5.00, 8.00, 'rejected', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-011', 16.00, 14.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-012', 18.00, 12.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-013', 14.00, 13.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-014', 5.00, 8.00, 'rejected', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-015', 13.00, 17.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-016', 15.00, 13.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-017', 15.00, 14.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-018', 8.00, 10.00, 'pending', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-019', 18.00, 17.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32'),
('2026-020', 17.00, 14.00, 'validated', '', '', 0, 0, '2026-12-16 15:47:32');

-- --------------------------------------------------------

--
-- Structure de la table `modules`
--

CREATE TABLE `modules` (
  `code` varchar(30) NOT NULL,
  `name` varchar(150) NOT NULL,
  `field_code` varchar(30) NOT NULL,
  `level` varchar(30) NOT NULL DEFAULT 'Licence 3',
  `teacher_id` int(10) UNSIGNED DEFAULT NULL,
  `semester` varchar(20) NOT NULL,
  `credits` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `status` enum('Actif','Inactif') NOT NULL DEFAULT 'Actif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `modules`
--

INSERT INTO `modules` (`code`, `name`, `field_code`, `level`, `teacher_id`, `semester`, `credits`, `status`, `created_at`) VALUES
('GC-101', 'Mathématiques appliquées au génie civil', 'GC', 'Licence 3', NULL, 'S1', 4, 'Actif', '2026-12-14 10:49:58'),
('GC-101-L1', 'Mathématiques appliquées au génie civil', 'GC', 'Licence 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GC-101-L2', 'Mathématiques appliquées au génie civil', 'GC', 'Licence 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GC-101-M1', 'Mathématiques appliquées au génie civil', 'GC', 'Master 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GC-101-M2', 'Mathématiques appliquées au génie civil', 'GC', 'Master 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GC-102', 'Matériaux et structures', 'GC', 'Licence 3', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GC-102-L1', 'Matériaux et structures', 'GC', 'Licence 1', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GC-102-L2', 'Matériaux et structures', 'GC', 'Licence 2', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GC-102-M1', 'Matériaux et structures', 'GC', 'Master 1', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GC-102-M2', 'Matériaux et structures', 'GC', 'Master 2', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GC-103', 'Topographie', 'GC', 'Licence 3', NULL, 'S1', 3, 'Actif', '2026-12-15 11:54:46'),
('GC-103-L1', 'Topographie', 'GC', 'Licence 1', NULL, 'S1', 3, 'Actif', '2026-12-15 11:54:46'),
('GC-103-L2', 'Topographie', 'GC', 'Licence 2', NULL, 'S1', 3, 'Actif', '2026-12-15 11:54:46'),
('GC-103-M1', 'Topographie', 'GC', 'Master 1', NULL, 'S1', 3, 'Actif', '2026-12-15 11:54:46'),
('GC-103-M2', 'Topographie', 'GC', 'Master 2', NULL, 'S1', 3, 'Actif', '2026-12-15 11:54:46'),
('GC-104', 'Hydraulique et géotechnique', 'GC', 'Licence 3', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GC-104-L1', 'Hydraulique et géotechnique', 'GC', 'Licence 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GC-104-L2', 'Hydraulique et géotechnique', 'GC', 'Licence 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GC-104-M1', 'Hydraulique et géotechnique', 'GC', 'Master 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GC-104-M2', 'Hydraulique et géotechnique', 'GC', 'Master 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-101', 'Algorithmique générale', 'GI', 'Licence 3', NULL, 'S1', 5, 'Actif', '2026-12-14 10:49:58'),
('GI-101-L1', 'Algorithmique générale', 'GI', 'Licence 1', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-101-L2', 'Algorithmique générale', 'GI', 'Licence 2', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-101-M1', 'Algorithmique générale', 'GI', 'Master 1', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-101-M2', 'Algorithmique générale', 'GI', 'Master 2', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-102', 'Programmation', 'GI', 'Licence 3', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-102-L1', 'Programmation', 'GI', 'Licence 1', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-102-L2', 'Programmation', 'GI', 'Licence 2', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-102-M1', 'Programmation', 'GI', 'Master 1', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-102-M2', 'Programmation', 'GI', 'Master 2', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GI-103', 'Bases de données', 'GI', 'Licence 3', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-103-L1', 'Bases de données', 'GI', 'Licence 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-103-L2', 'Bases de données', 'GI', 'Licence 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-103-M1', 'Bases de données', 'GI', 'Master 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-103-M2', 'Bases de données', 'GI', 'Master 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-104', 'Réseaux informatiques', 'GI', 'Licence 3', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-104-L1', 'Réseaux informatiques', 'GI', 'Licence 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-104-L2', 'Réseaux informatiques', 'GI', 'Licence 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-104-M1', 'Réseaux informatiques', 'GI', 'Master 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GI-104-M2', 'Réseaux informatiques', 'GI', 'Master 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-101', 'Introduction au management', 'GM', 'Licence 3', NULL, 'S1', 4, 'Actif', '2026-12-14 10:49:58'),
('GM-101-L1', 'Introduction au management', 'GM', 'Licence 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-101-L2', 'Introduction au management', 'GM', 'Licence 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-101-M1', 'Introduction au management', 'GM', 'Master 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-101-M2', 'Introduction au management', 'GM', 'Master 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-102', 'Comptabilité', 'GM', 'Licence 3', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GM-102-L1', 'Comptabilité', 'GM', 'Licence 1', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GM-102-L2', 'Comptabilité', 'GM', 'Licence 2', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GM-102-M1', 'Comptabilité', 'GM', 'Master 1', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GM-102-M2', 'Comptabilité', 'GM', 'Master 2', NULL, 'S1', 5, 'Actif', '2026-12-15 11:54:46'),
('GM-103', 'Marketing', 'GM', 'Licence 3', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-103-L1', 'Marketing', 'GM', 'Licence 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-103-L2', 'Marketing', 'GM', 'Licence 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-103-M1', 'Marketing', 'GM', 'Master 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-103-M2', 'Marketing', 'GM', 'Master 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-104', 'Économie', 'GM', 'Licence 3', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-104-L1', 'Économie', 'GM', 'Licence 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-104-L2', 'Économie', 'GM', 'Licence 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-104-M1', 'Économie', 'GM', 'Master 1', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('GM-104-M2', 'Économie', 'GM', 'Master 2', NULL, 'S1', 4, 'Actif', '2026-12-15 11:54:46'),
('MPP', 'matt', 'GI', 'Licence 3', 5, 'S3', 5, 'Actif', '2026-12-16 12:20:16');

-- --------------------------------------------------------

--
-- Structure de la table `students`
--

CREATE TABLE `students` (
  `matricule` varchar(40) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(40) NOT NULL DEFAULT '',
  `field_code` varchar(30) NOT NULL,
  `level` varchar(30) NOT NULL,
  `status` enum('Actif','Inactif') NOT NULL DEFAULT 'Actif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `students`
--

INSERT INTO `students` (`matricule`, `first_name`, `last_name`, `email`, `phone`, `field_code`, `level`, `status`, `created_at`) VALUES
('2026-001', 'Awa', 'Diallo', 'awa.diallo@gradesafe.local', '+221 77 123 45 67', 'GI', 'Licence 3', 'Actif', '2026-12-14 09:34:38'),
('2026-002', 'Mamadou', 'Sow', 'mamadou.sow@gradesafe.local', '+221 78 234 56 78', 'GC', 'Master 1', 'Actif', '2026-12-14 09:34:38'),
('2026-003', 'Fatou', 'Ba', 'fatou.ba@gradesafe.local', '+221 76 345 67 89', 'GM', 'Licence 2', 'Inactif', '2026-12-14 09:34:38'),
('2026-004', 'Mariama', 'Ndiaye', 'mariama.ndiaye@gradesafe.local', '+221 70 000 00 04', 'GI', 'Licence 1', 'Actif', '2026-12-14 10:45:01'),
('2026-005', 'Ibrahima', 'Fall', 'ibrahima.fall@gradesafe.local', '+221 70 000 00 05', 'GI', 'Licence 2', 'Actif', '2026-12-14 10:45:01'),
('2026-006', 'Khady', 'Diop', 'khady.diop@gradesafe.local', '+221 70 000 00 06', 'GI', 'Licence 3', 'Actif', '2026-12-14 10:45:01'),
('2026-007', 'Cheikh', 'Ba', 'cheikh.ba@gradesafe.local', '+221 70 000 00 07', 'GI', 'Master 1', 'Actif', '2026-12-14 10:45:01'),
('2026-008', 'Aminata', 'Sarr', 'aminata.sarr@gradesafe.local', '+221 70 000 00 08', 'GC', 'Licence 1', 'Actif', '2026-12-14 10:45:01'),
('2026-009', 'Ousmane', 'Gueye', 'ousmane.gueye@gradesafe.local', '+221 70 000 00 09', 'GC', 'Licence 2', 'Actif', '2026-12-14 10:45:01'),
('2026-010', 'Aissatou', 'Diallo', 'aissatou.diallo@gradesafe.local', '+221 70 000 00 10', 'GC', 'Licence 3', 'Actif', '2026-12-14 10:45:01'),
('2026-011', 'Pape', 'Mbaye', 'pape.mbaye@gradesafe.local', '+221 70 000 00 11', 'GC', 'Master 1', 'Actif', '2026-12-14 10:45:01'),
('2026-012', 'Sokhna', 'Faye', 'sokhna.faye@gradesafe.local', '+221 70 000 00 12', 'GM', 'Licence 1', 'Actif', '2026-12-14 10:45:01'),
('2026-013', 'Abdoulaye', 'Seck', 'abdoulaye.seck@gradesafe.local', '+221 70 000 00 13', 'GM', 'Licence 2', 'Actif', '2026-12-14 10:45:01'),
('2026-014', 'Bineta', 'Gning', 'bineta.gning@gradesafe.local', '+221 70 000 00 14', 'GM', 'Licence 3', 'Actif', '2026-12-14 10:45:01'),
('2026-015', 'Moussa', 'Thiam', 'moussa.thiam@gradesafe.local', '+221 70 000 00 15', 'GM', 'Master 1', 'Actif', '2026-12-14 10:45:01'),
('2026-016', 'Coumba', 'Kane', 'coumba.kane@gradesafe.local', '+221 70 000 00 16', 'GI', 'Master 2', 'Actif', '2026-12-14 10:45:01'),
('2026-017', 'Babacar', 'Sy', 'babacar.sy@gradesafe.local', '+221 70 000 00 17', 'GC', 'Master 2', 'Actif', '2026-12-14 10:45:01'),
('2026-018', 'Adama', 'Cisse', 'adama.cisse@gradesafe.local', '+221 70 000 00 18', 'GM', 'Licence 2', 'Actif', '2026-12-14 10:45:01'),
('2026-019', 'Yacine', 'Sow', 'yacine.sow@gradesafe.local', '+221 70 000 00 19', 'GI', 'Licence 1', 'Actif', '2026-12-14 10:45:01'),
('2026-020', 'Samba', 'Diouf', 'samba.diouf@gradesafe.local', '+221 70 000 00 20', 'GC', 'Licence 3', 'Actif', '2026-12-14 10:45:01'),
('250328', 'Ibrahim', 'Yassine', 'yassibrahim116@gmail.com', '785531512', 'GI', 'Licence 3', 'Actif', '2026-12-15 11:39:01');

-- --------------------------------------------------------

--
-- Structure de la table `student_subject_grades`
--

CREATE TABLE `student_subject_grades` (
  `student_id` varchar(40) NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `cc` decimal(4,2) DEFAULT NULL,
  `exam` decimal(4,2) DEFAULT NULL,
  `status` enum('pending','validated','rejected') NOT NULL DEFAULT 'pending',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `student_subject_grades`
--

INSERT INTO `student_subject_grades` (`student_id`, `subject_id`, `cc`, `exam`, `status`, `updated_at`) VALUES
('2026-001', 1, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-001', 2, 15.00, 16.50, 'validated', '2026-12-15 11:54:46'),
('2026-001', 3, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('2026-001', 4, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-001', 5, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-001', 6, 17.00, 10.00, 'validated', '2026-12-15 11:54:46'),
('2026-001', 7, 17.50, 10.50, 'validated', '2026-12-15 11:54:46'),
('2026-001', 8, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-002', 27, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-002', 31, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-002', 35, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-002', 39, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-002', 43, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-002', 47, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-002', 51, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-002', 55, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-004', 57, 17.00, 10.00, 'validated', '2026-12-15 11:54:46'),
('2026-004', 61, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-004', 65, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-004', 69, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-004', 73, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-004', 77, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-004', 81, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-004', 85, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-005', 58, 17.50, 10.50, 'validated', '2026-12-15 11:54:46'),
('2026-005', 62, 11.00, 12.50, 'validated', '2026-12-15 11:54:46'),
('2026-005', 66, 13.00, 14.50, 'validated', '2026-12-15 11:54:46'),
('2026-005', 70, 15.00, 16.50, 'validated', '2026-12-15 11:54:46'),
('2026-005', 74, 17.00, 10.00, 'validated', '2026-12-15 11:54:46'),
('2026-005', 78, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-005', 82, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-005', 86, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-006', 1, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-006', 2, 15.00, 16.50, 'validated', '2026-12-15 11:54:46'),
('2026-006', 3, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('2026-006', 4, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-006', 5, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-006', 6, 17.00, 10.00, 'validated', '2026-12-15 11:54:46'),
('2026-006', 7, 17.50, 10.50, 'validated', '2026-12-15 11:54:46'),
('2026-006', 8, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-007', 59, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-007', 63, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-007', 67, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('2026-007', 71, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('2026-007', 75, 17.50, 10.50, 'validated', '2026-12-15 11:54:46'),
('2026-007', 79, 11.00, 12.50, 'validated', '2026-12-15 11:54:46'),
('2026-007', 83, 13.00, 14.50, 'validated', '2026-12-15 11:54:46'),
('2026-007', 87, 15.00, 16.50, 'validated', '2026-12-15 11:54:46'),
('2026-008', 25, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-008', 29, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-008', 33, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('2026-008', 37, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('2026-008', 41, 17.50, 10.50, 'validated', '2026-12-15 11:54:46'),
('2026-008', 45, 11.00, 12.50, 'validated', '2026-12-15 11:54:46'),
('2026-008', 49, 13.00, 14.50, 'validated', '2026-12-15 11:54:46'),
('2026-008', 53, 15.00, 16.50, 'validated', '2026-12-15 11:54:46'),
('2026-009', 26, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-009', 30, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-009', 34, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-009', 38, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-009', 42, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-009', 46, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-009', 50, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('2026-009', 54, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('2026-010', 9, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-010', 10, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-010', 11, 11.00, 12.50, 'validated', '2026-12-15 11:54:46'),
('2026-010', 12, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-010', 13, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-010', 14, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-010', 15, 13.00, 14.50, 'validated', '2026-12-15 11:54:46'),
('2026-010', 16, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('2026-011', 27, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-011', 31, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-011', 35, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-011', 39, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-011', 43, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-011', 47, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-011', 51, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-011', 55, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-012', 89, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-012', 93, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-012', 97, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-012', 101, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('2026-012', 105, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('2026-012', 109, 17.50, 10.50, 'validated', '2026-12-15 11:54:46'),
('2026-012', 113, 11.00, 12.50, 'validated', '2026-12-15 11:54:46'),
('2026-012', 117, 13.00, 14.50, 'validated', '2026-12-15 11:54:46'),
('2026-013', 90, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-013', 94, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-013', 98, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-013', 102, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-013', 106, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-013', 110, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-013', 114, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-013', 118, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('2026-014', 17, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-014', 18, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-014', 19, 15.00, 16.50, 'validated', '2026-12-15 11:54:46'),
('2026-014', 20, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('2026-014', 21, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-014', 22, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-014', 23, 17.00, 10.00, 'validated', '2026-12-15 11:54:46'),
('2026-014', 24, 17.50, 10.50, 'validated', '2026-12-15 11:54:46'),
('2026-015', 91, 17.00, 10.00, 'validated', '2026-12-15 11:54:46'),
('2026-015', 95, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-015', 99, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-015', 103, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-015', 107, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-015', 111, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-015', 115, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-015', 119, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-016', 60, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-016', 64, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-016', 68, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-016', 72, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-016', 76, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-016', 80, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-016', 84, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('2026-016', 88, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('2026-017', 28, 11.00, 12.50, 'validated', '2026-12-15 11:54:46'),
('2026-017', 32, 13.00, 14.50, 'validated', '2026-12-15 11:54:46'),
('2026-017', 36, 15.00, 16.50, 'validated', '2026-12-15 11:54:46'),
('2026-017', 40, 17.00, 10.00, 'validated', '2026-12-15 11:54:46'),
('2026-017', 44, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-017', 48, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-017', 52, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-017', 56, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-018', 90, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-018', 94, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-018', 98, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-018', 102, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-018', 106, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('2026-018', 110, 18.00, 11.00, 'validated', '2026-12-15 11:54:46'),
('2026-018', 114, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-018', 118, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('2026-019', 57, 17.00, 10.00, 'validated', '2026-12-15 11:54:46'),
('2026-019', 61, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-019', 65, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-019', 69, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('2026-019', 73, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('2026-019', 77, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-019', 81, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-019', 85, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('2026-020', 9, 10.00, 11.50, 'validated', '2026-12-15 11:54:46'),
('2026-020', 10, 10.50, 12.00, 'validated', '2026-12-15 11:54:46'),
('2026-020', 11, 11.00, 12.50, 'validated', '2026-12-15 11:54:46'),
('2026-020', 12, 11.50, 13.00, 'validated', '2026-12-15 11:54:46'),
('2026-020', 13, 12.00, 13.50, 'validated', '2026-12-15 11:54:46'),
('2026-020', 14, 12.50, 14.00, 'validated', '2026-12-15 11:54:46'),
('2026-020', 15, 13.00, 14.50, 'validated', '2026-12-15 11:54:46'),
('2026-020', 16, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('250328', 1, 13.50, 15.00, 'validated', '2026-12-15 11:54:46'),
('250328', 2, 14.00, 15.50, 'validated', '2026-12-15 11:54:46'),
('250328', 3, 14.50, 16.00, 'validated', '2026-12-15 11:54:46'),
('250328', 4, 15.00, 16.50, 'validated', '2026-12-15 11:54:46'),
('250328', 5, 15.50, 17.00, 'validated', '2026-12-15 11:54:46'),
('250328', 6, 16.00, 17.50, 'validated', '2026-12-15 11:54:46'),
('250328', 7, 16.50, 18.00, 'validated', '2026-12-15 11:54:46'),
('250328', 8, 17.00, 10.00, 'validated', '2026-12-15 11:54:46');

-- --------------------------------------------------------

--
-- Structure de la table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(10) UNSIGNED NOT NULL,
  `module_code` varchar(30) NOT NULL,
  `name` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `subjects`
--

INSERT INTO `subjects` (`id`, `module_code`, `name`, `created_at`) VALUES
(1, 'GI-101', 'Algorithmique', '2026-12-15 11:54:46'),
(2, 'GI-101', 'Structures de données', '2026-12-15 11:54:46'),
(3, 'GI-102', 'Programmation procédurale', '2026-12-15 11:54:46'),
(4, 'GI-102', 'Programmation orientée objet', '2026-12-15 11:54:46'),
(5, 'GI-103', 'Modélisation relationnelle', '2026-12-15 11:54:46'),
(6, 'GI-103', 'SQL et bases de données', '2026-12-15 11:54:46'),
(7, 'GI-104', 'Architecture des réseaux', '2026-12-15 11:54:46'),
(8, 'GI-104', 'Protocoles réseaux', '2026-12-15 11:54:46'),
(9, 'GC-101', 'Mathématiques appliquées', '2026-12-15 11:54:46'),
(10, 'GC-101', 'Mécanique générale', '2026-12-15 11:54:46'),
(11, 'GC-102', 'Résistance des matériaux', '2026-12-15 11:54:46'),
(12, 'GC-102', 'Matériaux de construction', '2026-12-15 11:54:46'),
(13, 'GC-103', 'Topographie générale', '2026-12-15 11:54:46'),
(14, 'GC-103', 'Dessin assisté par ordinateur', '2026-12-15 11:54:46'),
(15, 'GC-104', 'Hydraulique générale', '2026-12-15 11:54:46'),
(16, 'GC-104', 'Géotechnique', '2026-12-15 11:54:46'),
(17, 'GM-101', 'Fondamentaux du management', '2026-12-15 11:54:46'),
(18, 'GM-101', 'Organisation des entreprises', '2026-12-15 11:54:46'),
(19, 'GM-102', 'Comptabilité générale', '2026-12-15 11:54:46'),
(20, 'GM-102', 'Comptabilité financière', '2026-12-15 11:54:46'),
(21, 'GM-103', 'Marketing fondamental', '2026-12-15 11:54:46'),
(22, 'GM-103', 'Comportement du consommateur', '2026-12-15 11:54:46'),
(23, 'GM-104', 'Microéconomie', '2026-12-15 11:54:46'),
(24, 'GM-104', 'Macroéconomie', '2026-12-15 11:54:46'),
(25, 'GC-101-L1', 'Mathématiques appliquées', '2026-12-15 11:54:46'),
(26, 'GC-101-L2', 'Mathématiques appliquées', '2026-12-15 11:54:46'),
(27, 'GC-101-M1', 'Mathématiques appliquées', '2026-12-15 11:54:46'),
(28, 'GC-101-M2', 'Mathématiques appliquées', '2026-12-15 11:54:46'),
(29, 'GC-101-L1', 'Mécanique générale', '2026-12-15 11:54:46'),
(30, 'GC-101-L2', 'Mécanique générale', '2026-12-15 11:54:46'),
(31, 'GC-101-M1', 'Mécanique générale', '2026-12-15 11:54:46'),
(32, 'GC-101-M2', 'Mécanique générale', '2026-12-15 11:54:46'),
(33, 'GC-102-L1', 'Matériaux de construction', '2026-12-15 11:54:46'),
(34, 'GC-102-L2', 'Matériaux de construction', '2026-12-15 11:54:46'),
(35, 'GC-102-M1', 'Matériaux de construction', '2026-12-15 11:54:46'),
(36, 'GC-102-M2', 'Matériaux de construction', '2026-12-15 11:54:46'),
(37, 'GC-102-L1', 'Résistance des matériaux', '2026-12-15 11:54:46'),
(38, 'GC-102-L2', 'Résistance des matériaux', '2026-12-15 11:54:46'),
(39, 'GC-102-M1', 'Résistance des matériaux', '2026-12-15 11:54:46'),
(40, 'GC-102-M2', 'Résistance des matériaux', '2026-12-15 11:54:46'),
(41, 'GC-103-L1', 'Dessin assisté par ordinateur', '2026-12-15 11:54:46'),
(42, 'GC-103-L2', 'Dessin assisté par ordinateur', '2026-12-15 11:54:46'),
(43, 'GC-103-M1', 'Dessin assisté par ordinateur', '2026-12-15 11:54:46'),
(44, 'GC-103-M2', 'Dessin assisté par ordinateur', '2026-12-15 11:54:46'),
(45, 'GC-103-L1', 'Topographie générale', '2026-12-15 11:54:46'),
(46, 'GC-103-L2', 'Topographie générale', '2026-12-15 11:54:46'),
(47, 'GC-103-M1', 'Topographie générale', '2026-12-15 11:54:46'),
(48, 'GC-103-M2', 'Topographie générale', '2026-12-15 11:54:46'),
(49, 'GC-104-L1', 'Géotechnique', '2026-12-15 11:54:46'),
(50, 'GC-104-L2', 'Géotechnique', '2026-12-15 11:54:46'),
(51, 'GC-104-M1', 'Géotechnique', '2026-12-15 11:54:46'),
(52, 'GC-104-M2', 'Géotechnique', '2026-12-15 11:54:46'),
(53, 'GC-104-L1', 'Hydraulique générale', '2026-12-15 11:54:46'),
(54, 'GC-104-L2', 'Hydraulique générale', '2026-12-15 11:54:46'),
(55, 'GC-104-M1', 'Hydraulique générale', '2026-12-15 11:54:46'),
(56, 'GC-104-M2', 'Hydraulique générale', '2026-12-15 11:54:46'),
(57, 'GI-101-L1', 'Algorithmique', '2026-12-15 11:54:46'),
(58, 'GI-101-L2', 'Algorithmique', '2026-12-15 11:54:46'),
(59, 'GI-101-M1', 'Algorithmique', '2026-12-15 11:54:46'),
(60, 'GI-101-M2', 'Algorithmique', '2026-12-15 11:54:46'),
(61, 'GI-101-L1', 'Structures de données', '2026-12-15 11:54:46'),
(62, 'GI-101-L2', 'Structures de données', '2026-12-15 11:54:46'),
(63, 'GI-101-M1', 'Structures de données', '2026-12-15 11:54:46'),
(64, 'GI-101-M2', 'Structures de données', '2026-12-15 11:54:46'),
(65, 'GI-102-L1', 'Programmation orientée objet', '2026-12-15 11:54:46'),
(66, 'GI-102-L2', 'Programmation orientée objet', '2026-12-15 11:54:46'),
(67, 'GI-102-M1', 'Programmation orientée objet', '2026-12-15 11:54:46'),
(68, 'GI-102-M2', 'Programmation orientée objet', '2026-12-15 11:54:46'),
(69, 'GI-102-L1', 'Programmation procédurale', '2026-12-15 11:54:46'),
(70, 'GI-102-L2', 'Programmation procédurale', '2026-12-15 11:54:46'),
(71, 'GI-102-M1', 'Programmation procédurale', '2026-12-15 11:54:46'),
(72, 'GI-102-M2', 'Programmation procédurale', '2026-12-15 11:54:46'),
(73, 'GI-103-L1', 'Modélisation relationnelle', '2026-12-15 11:54:46'),
(74, 'GI-103-L2', 'Modélisation relationnelle', '2026-12-15 11:54:46'),
(75, 'GI-103-M1', 'Modélisation relationnelle', '2026-12-15 11:54:46'),
(76, 'GI-103-M2', 'Modélisation relationnelle', '2026-12-15 11:54:46'),
(77, 'GI-103-L1', 'SQL et bases de données', '2026-12-15 11:54:46'),
(78, 'GI-103-L2', 'SQL et bases de données', '2026-12-15 11:54:46'),
(79, 'GI-103-M1', 'SQL et bases de données', '2026-12-15 11:54:46'),
(80, 'GI-103-M2', 'SQL et bases de données', '2026-12-15 11:54:46'),
(81, 'GI-104-L1', 'Architecture des réseaux', '2026-12-15 11:54:46'),
(82, 'GI-104-L2', 'Architecture des réseaux', '2026-12-15 11:54:46'),
(83, 'GI-104-M1', 'Architecture des réseaux', '2026-12-15 11:54:46'),
(84, 'GI-104-M2', 'Architecture des réseaux', '2026-12-15 11:54:46'),
(85, 'GI-104-L1', 'Protocoles réseaux', '2026-12-15 11:54:46'),
(86, 'GI-104-L2', 'Protocoles réseaux', '2026-12-15 11:54:46'),
(87, 'GI-104-M1', 'Protocoles réseaux', '2026-12-15 11:54:46'),
(88, 'GI-104-M2', 'Protocoles réseaux', '2026-12-15 11:54:46'),
(89, 'GM-101-L1', 'Fondamentaux du management', '2026-12-15 11:54:46'),
(90, 'GM-101-L2', 'Fondamentaux du management', '2026-12-15 11:54:46'),
(91, 'GM-101-M1', 'Fondamentaux du management', '2026-12-15 11:54:46'),
(92, 'GM-101-M2', 'Fondamentaux du management', '2026-12-15 11:54:46'),
(93, 'GM-101-L1', 'Organisation des entreprises', '2026-12-15 11:54:46'),
(94, 'GM-101-L2', 'Organisation des entreprises', '2026-12-15 11:54:46'),
(95, 'GM-101-M1', 'Organisation des entreprises', '2026-12-15 11:54:46'),
(96, 'GM-101-M2', 'Organisation des entreprises', '2026-12-15 11:54:46'),
(97, 'GM-102-L1', 'Comptabilité financière', '2026-12-15 11:54:46'),
(98, 'GM-102-L2', 'Comptabilité financière', '2026-12-15 11:54:46'),
(99, 'GM-102-M1', 'Comptabilité financière', '2026-12-15 11:54:46'),
(100, 'GM-102-M2', 'Comptabilité financière', '2026-12-15 11:54:46'),
(101, 'GM-102-L1', 'Comptabilité générale', '2026-12-15 11:54:46'),
(102, 'GM-102-L2', 'Comptabilité générale', '2026-12-15 11:54:46'),
(103, 'GM-102-M1', 'Comptabilité générale', '2026-12-15 11:54:46'),
(104, 'GM-102-M2', 'Comptabilité générale', '2026-12-15 11:54:46'),
(105, 'GM-103-L1', 'Comportement du consommateur', '2026-12-15 11:54:46'),
(106, 'GM-103-L2', 'Comportement du consommateur', '2026-12-15 11:54:46'),
(107, 'GM-103-M1', 'Comportement du consommateur', '2026-12-15 11:54:46'),
(108, 'GM-103-M2', 'Comportement du consommateur', '2026-12-15 11:54:46'),
(109, 'GM-103-L1', 'Marketing fondamental', '2026-12-15 11:54:46'),
(110, 'GM-103-L2', 'Marketing fondamental', '2026-12-15 11:54:46'),
(111, 'GM-103-M1', 'Marketing fondamental', '2026-12-15 11:54:46'),
(112, 'GM-103-M2', 'Marketing fondamental', '2026-12-15 11:54:46'),
(113, 'GM-104-L1', 'Macroéconomie', '2026-12-15 11:54:46'),
(114, 'GM-104-L2', 'Macroéconomie', '2026-12-15 11:54:46'),
(115, 'GM-104-M1', 'Macroéconomie', '2026-12-15 11:54:46'),
(116, 'GM-104-M2', 'Macroéconomie', '2026-12-15 11:54:46'),
(117, 'GM-104-L1', 'Microéconomie', '2026-12-15 11:54:46'),
(118, 'GM-104-L2', 'Microéconomie', '2026-12-15 11:54:46'),
(119, 'GM-104-M1', 'Microéconomie', '2026-12-15 11:54:46'),
(120, 'GM-104-M2', 'Microéconomie', '2026-12-15 11:54:46'),
(152, 'MPP', 'analyse', '2026-12-16 12:20:16'),
(153, 'MPP', 'algebre', '2026-12-16 12:20:16');

-- --------------------------------------------------------

--
-- Structure de la table `teachers`
--

CREATE TABLE `teachers` (
  `id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(40) NOT NULL DEFAULT '',
  `specialization` varchar(150) NOT NULL,
  `status` enum('Actif','Inactif') NOT NULL DEFAULT 'Actif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `teachers`
--

INSERT INTO `teachers` (`id`, `first_name`, `last_name`, `email`, `phone`, `specialization`, `status`, `created_at`) VALUES
(5, 'ibrahim', 'chiffay', 'ibrahimchiffay@gmail.com', '78 445 12 16', 'data science', 'Actif', '2026-12-16 12:18:29');

-- --------------------------------------------------------

--
-- Structure de la table `timetable_entries`
--

CREATE TABLE `timetable_entries` (
  `id` int(10) UNSIGNED NOT NULL,
  `module_code` varchar(30) NOT NULL,
  `weekday` tinyint(3) UNSIGNED NOT NULL,
  `starts_at` time NOT NULL,
  `ends_at` time NOT NULL,
  `room` varchar(80) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `timetable_entries`
--

INSERT INTO `timetable_entries` (`id`, `module_code`, `weekday`, `starts_at`, `ends_at`, `room`, `created_at`, `updated_at`) VALUES
(1, 'GC-101', 1, '08:00:00', '10:00:00', 'Salle GC-101-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(2, 'GC-101-L1', 1, '08:00:00', '10:00:00', 'Salle GC-101-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(3, 'GC-101-L2', 1, '08:00:00', '10:00:00', 'Salle GC-101-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(4, 'GC-101-M1', 1, '08:00:00', '10:00:00', 'Salle GC-101-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(5, 'GC-101-M2', 1, '08:00:00', '10:00:00', 'Salle GC-101-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(6, 'GC-102', 2, '10:00:00', '12:00:00', 'Salle GC-102-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(7, 'GC-102-L1', 2, '10:00:00', '12:00:00', 'Salle GC-102-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(8, 'GC-102-L2', 2, '10:00:00', '12:00:00', 'Salle GC-102-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(9, 'GC-102-M1', 2, '10:00:00', '12:00:00', 'Salle GC-102-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(10, 'GC-102-M2', 2, '10:00:00', '12:00:00', 'Salle GC-102-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(11, 'GC-103', 3, '13:00:00', '15:00:00', 'Salle GC-103-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(12, 'GC-103-L1', 3, '13:00:00', '15:00:00', 'Salle GC-103-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(13, 'GC-103-L2', 3, '13:00:00', '15:00:00', 'Salle GC-103-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(14, 'GC-103-M1', 3, '13:00:00', '15:00:00', 'Salle GC-103-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(15, 'GC-103-M2', 3, '13:00:00', '15:00:00', 'Salle GC-103-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(16, 'GC-104', 4, '15:00:00', '17:00:00', 'Salle GC-104-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(17, 'GC-104-L1', 4, '15:00:00', '17:00:00', 'Salle GC-104-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(18, 'GC-104-L2', 4, '15:00:00', '17:00:00', 'Salle GC-104-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(19, 'GC-104-M1', 4, '15:00:00', '17:00:00', 'Salle GC-104-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(20, 'GC-104-M2', 4, '15:00:00', '17:00:00', 'Salle GC-104-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(21, 'GI-101', 1, '08:00:00', '10:00:00', 'Salle GI-101-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(22, 'GI-101-L1', 1, '08:00:00', '10:00:00', 'Salle GI-101-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(23, 'GI-101-L2', 1, '08:00:00', '10:00:00', 'Salle GI-101-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(24, 'GI-101-M1', 1, '08:00:00', '10:00:00', 'Salle GI-101-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(25, 'GI-101-M2', 1, '08:00:00', '10:00:00', 'Salle GI-101-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(26, 'GI-102', 2, '10:00:00', '12:00:00', 'Salle GI-102-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(27, 'GI-102-L1', 2, '10:00:00', '12:00:00', 'Salle GI-102-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(28, 'GI-102-L2', 2, '10:00:00', '12:00:00', 'Salle GI-102-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(29, 'GI-102-M1', 2, '10:00:00', '12:00:00', 'Salle GI-102-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(30, 'GI-102-M2', 2, '10:00:00', '12:00:00', 'Salle GI-102-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(31, 'GI-103', 3, '13:00:00', '15:00:00', 'Salle GI-103-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(32, 'GI-103-L1', 3, '13:00:00', '15:00:00', 'Salle GI-103-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(33, 'GI-103-L2', 3, '13:00:00', '15:00:00', 'Salle GI-103-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(34, 'GI-103-M1', 3, '13:00:00', '15:00:00', 'Salle GI-103-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(35, 'GI-103-M2', 3, '13:00:00', '15:00:00', 'Salle GI-103-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(36, 'GI-104', 4, '15:00:00', '17:00:00', 'Salle GI-104-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(37, 'GI-104-L1', 4, '15:00:00', '17:00:00', 'Salle GI-104-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(38, 'GI-104-L2', 4, '15:00:00', '17:00:00', 'Salle GI-104-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(39, 'GI-104-M1', 4, '15:00:00', '17:00:00', 'Salle GI-104-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(40, 'GI-104-M2', 4, '15:00:00', '17:00:00', 'Salle GI-104-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(41, 'GM-101', 1, '08:00:00', '10:00:00', 'Salle GM-101-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(42, 'GM-101-L1', 1, '08:00:00', '10:00:00', 'Salle GM-101-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(43, 'GM-101-L2', 1, '08:00:00', '10:00:00', 'Salle GM-101-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(44, 'GM-101-M1', 1, '08:00:00', '10:00:00', 'Salle GM-101-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(45, 'GM-101-M2', 1, '08:00:00', '10:00:00', 'Salle GM-101-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(46, 'GM-102', 2, '10:00:00', '12:00:00', 'Salle GM-102-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(47, 'GM-102-L1', 2, '10:00:00', '12:00:00', 'Salle GM-102-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(48, 'GM-102-L2', 2, '10:00:00', '12:00:00', 'Salle GM-102-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(49, 'GM-102-M1', 2, '10:00:00', '12:00:00', 'Salle GM-102-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(50, 'GM-102-M2', 2, '10:00:00', '12:00:00', 'Salle GM-102-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(51, 'GM-103', 3, '13:00:00', '15:00:00', 'Salle GM-103-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(52, 'GM-103-L1', 3, '13:00:00', '15:00:00', 'Salle GM-103-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(53, 'GM-103-L2', 3, '13:00:00', '15:00:00', 'Salle GM-103-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(54, 'GM-103-M1', 3, '13:00:00', '15:00:00', 'Salle GM-103-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(55, 'GM-103-M2', 3, '13:00:00', '15:00:00', 'Salle GM-103-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(56, 'GM-104', 4, '15:00:00', '17:00:00', 'Salle GM-104-Licence3', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(57, 'GM-104-L1', 4, '15:00:00', '17:00:00', 'Salle GM-104-Licence1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(58, 'GM-104-L2', 4, '15:00:00', '17:00:00', 'Salle GM-104-Licence2', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(59, 'GM-104-M1', 4, '15:00:00', '17:00:00', 'Salle GM-104-Master1', '2026-12-15 12:17:20', '2026-12-15 12:22:47'),
(60, 'GM-104-M2', 4, '15:00:00', '17:00:00', 'Salle GM-104-Master2', '2026-12-15 12:17:20', '2026-12-15 12:22:47');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `role` varchar(40) NOT NULL DEFAULT 'Administrateur',
  `email_verified_at` datetime DEFAULT NULL,
  `email_verification_token_hash` char(64) DEFAULT NULL,
  `email_verification_expires_at` datetime DEFAULT NULL,
  `email_verification_sent_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `email`, `password_hash`, `full_name`, `role`, `email_verified_at`, `email_verification_token_hash`, `email_verification_expires_at`, `email_verification_sent_at`, `created_at`) VALUES
(1, 'admin@gradesafe.local', '$2y$12$ceT8R3chFafM7DN901nC.O/d6rp1TZReSg2pmUfiI.XQ.daLNTwee', 'Jean Dupont', 'Administrateur', '2026-12-14 09:31:55', NULL, NULL, NULL, '2026-12-14 09:31:55');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `app_state`
--
ALTER TABLE `app_state`
  ADD PRIMARY KEY (`user_id`,`name`);

--
-- Index pour la table `fields`
--
ALTER TABLE `fields`
  ADD PRIMARY KEY (`code`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`student_id`);

--
-- Index pour la table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`code`),
  ADD KEY `fk_modules_field` (`field_code`),
  ADD KEY `fk_modules_teacher` (`teacher_id`);

--
-- Index pour la table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`matricule`),
  ADD UNIQUE KEY `uq_students_email` (`email`),
  ADD KEY `fk_students_field` (`field_code`);

--
-- Index pour la table `student_subject_grades`
--
ALTER TABLE `student_subject_grades`
  ADD PRIMARY KEY (`student_id`,`subject_id`),
  ADD KEY `fk_subject_grades_subject` (`subject_id`);

--
-- Index pour la table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_subjects_module_name` (`module_code`,`name`);

--
-- Index pour la table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `timetable_entries`
--
ALTER TABLE `timetable_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_timetable_weekday_time` (`weekday`,`starts_at`,`ends_at`),
  ADD KEY `fk_timetable_module` (`module_code`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `uq_users_email_verification_token` (`email_verification_token_hash`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT pour la table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `timetable_entries`
--
ALTER TABLE `timetable_entries`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `app_state`
--
ALTER TABLE `app_state`
  ADD CONSTRAINT `app_state_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `modules`
--
ALTER TABLE `modules`
  ADD CONSTRAINT `fk_modules_field` FOREIGN KEY (`field_code`) REFERENCES `fields` (`code`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_modules_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Contraintes pour la table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_students_field` FOREIGN KEY (`field_code`) REFERENCES `fields` (`code`) ON UPDATE CASCADE;

--
-- Contraintes pour la table `student_subject_grades`
--
ALTER TABLE `student_subject_grades`
  ADD CONSTRAINT `fk_subject_grades_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`matricule`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_subject_grades_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON UPDATE CASCADE;

--
-- Contraintes pour la table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `fk_subjects_module` FOREIGN KEY (`module_code`) REFERENCES `modules` (`code`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `timetable_entries`
--
ALTER TABLE `timetable_entries`
  ADD CONSTRAINT `fk_timetable_module` FOREIGN KEY (`module_code`) REFERENCES `modules` (`code`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
