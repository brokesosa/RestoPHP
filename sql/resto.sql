-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : ven. 20 mars 2026 à 14:21
-- Version du serveur : 9.1.0
-- Version de PHP : 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `resto`
--

-- --------------------------------------------------------

--
-- Structure de la table `achat`
--

DROP TABLE IF EXISTS `achat`;
CREATE TABLE IF NOT EXISTS `achat` (
  `num_ticket` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `num_prest` int NOT NULL,
  `nb_prest` int NOT NULL,
  PRIMARY KEY (`num_ticket`,`num_prest`),
  KEY `num_prest` (`num_prest`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `achat`
--

INSERT INTO `achat` (`num_ticket`, `num_prest`, `nb_prest`) VALUES
('T01', 1, 1),
('T01', 7, 2),
('T02', 1, 1),
('T02', 4, 2),
('T02', 9, 3),
('T03', 6, 1),
('T03', 8, 1),
('T04', 1, 1),
('T04', 4, 2),
('T04', 7, 1),
('T05', 6, 3),
('T06', 3, 1),
('T07', 2, 3),
('T08', 1, 2),
('T08', 7, 3),
('T09', 1, 1),
('T09', 5, 2),
('T09', 8, 3),
('T10', 1, 1),
('T10', 9, 4),
('T11', 3, 1),
('T11', 7, 2),
('T12', 1, 2),
('T12', 4, 3),
('T13', 9, 4),
('T14', 6, 4),
('T15', 2, 1),
('T15', 7, 3),
('T15', 8, 2),
('T16', 2, 1),
('T16', 9, 2),
('T17', 6, 2),
('T18', 6, 1),
('T19', 1, 2),
('T19', 9, 4),
('T20', 6, 2),
('T21', 1, 3),
('T21', 8, 3),
('T22', 2, 1),
('T22', 7, 1),
('T22', 8, 1),
('T23', 6, 2),
('T24', 1, 3),
('T25', 3, 2),
('T25', 9, 2),
('T26', 6, 1),
('T27', 2, 1),
('T27', 7, 2),
('T28', 6, 4),
('T29', 3, 3),
('T29', 9, 3),
('T30', 1, 1),
('T30', 7, 1),
('T30', 9, 1),
('T31', 6, 1),
('T32', 2, 1),
('T33', 3, 2),
('T34', 6, 1),
('T34', 7, 1),
('T35', 3, 1),
('T35', 7, 1),
('T36', 6, 1),
('T37', 3, 1),
('T37', 8, 2),
('T38', 2, 1),
('T38', 7, 1),
('T39', 1, 1),
('T39', 5, 2),
('T40', 1, 3),
('T40', 4, 4);

-- --------------------------------------------------------

--
-- Structure de la table `archives`
--

DROP TABLE IF EXISTS `archives`;
CREATE TABLE IF NOT EXISTS `archives` (
  `num_carte` int NOT NULL DEFAULT '0',
  `nom` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `num_categ` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `caution` int DEFAULT NULL,
  `date_carte` date DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `archives`
--

INSERT INTO `archives` (`num_carte`, `nom`, `num_categ`, `caution`, `date_carte`) VALUES
(19, 'Mazur Tyméo', '1', 2, '2026-03-20');

-- --------------------------------------------------------

--
-- Structure de la table `categorie`
--

DROP TABLE IF EXISTS `categorie`;
CREATE TABLE IF NOT EXISTS `categorie` (
  `num_categ` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `lib_categ` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`num_categ`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `categorie`
--

INSERT INTO `categorie` (`num_categ`, `lib_categ`) VALUES
('1', 'Petits revenus'),
('2', 'Revenus moyens'),
('3', 'Gros revenus'),
('4', 'Visiteurs');

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

DROP TABLE IF EXISTS `client`;
CREATE TABLE IF NOT EXISTS `client` (
  `num_carte` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `num_categ` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `caution` int DEFAULT NULL,
  `date_carte` date DEFAULT NULL,
  PRIMARY KEY (`num_carte`),
  KEY `num_categ` (`num_categ`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`num_carte`, `nom`, `num_categ`, `caution`, `date_carte`) VALUES
(1, 'Nina Mcdowell', '3', 6, '2022-08-27'),
(2, 'Francesca Briggs', '2', 9, '2022-08-16'),
(3, 'Abdul Weiss', '2', 9, '2022-09-19'),
(4, 'Rinah Reilly', '1', 8, '2022-09-11'),
(5, 'Kimberley Bryan', '1', 9, '2022-09-17'),
(6, 'Galena Keller', '1', 7, '2022-08-16'),
(7, 'Francesca Briggs', '1', 9, '2022-08-16'),
(8, 'Murphy Lane', '2', 9, '2022-08-15'),
(9, 'Hillary Garza', '2', 7, '2022-09-07'),
(10, 'Ciaran Ball', '3', 6, '2022-09-11'),
(11, 'Kirsten Norton', '3', 7, '2022-09-28'),
(12, 'Abdul Weiss', '3', 9, '2022-09-19'),
(13, 'Rinah Reilly', '1', 8, '2022-09-11'),
(14, 'Kimberley Bryan', '3', 9, '2022-09-17'),
(15, 'Galena Keller', '4', 7, '2022-08-16');

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `clients_supplement_entree`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `clients_supplement_entree`;
CREATE TABLE IF NOT EXISTS `clients_supplement_entree` (
`nom` varchar(30)
);

-- --------------------------------------------------------

--
-- Structure de la table `depot`
--

DROP TABLE IF EXISTS `depot`;
CREATE TABLE IF NOT EXISTS `depot` (
  `num_carte` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `date_depot` date NOT NULL,
  `montant` int NOT NULL,
  PRIMARY KEY (`num_carte`,`date_depot`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `depot`
--

INSERT INTO `depot` (`num_carte`, `date_depot`, `montant`) VALUES
('C1', '2022-09-01', 5),
('C1', '2022-10-13', 30),
('C10', '2022-08-18', 5),
('C10', '2022-09-01', 25),
('C10', '2022-09-14', 30),
('C10', '2022-10-14', 25),
('C12', '2022-09-14', 80),
('C12', '2022-09-16', 30),
('C13', '2022-09-23', 40),
('C13', '2022-10-01', 20),
('C14', '2022-08-17', 20),
('C14', '2022-09-14', 30),
('C15', '2022-08-18', 30),
('C15', '2022-09-23', 30),
('C15', '2022-12-01', 45),
('C2', '2022-09-05', 20),
('C2', '2022-09-07', 30),
('C2', '2022-11-03', 15),
('C3', '2022-09-10', 40),
('C4', '2022-09-12', 20),
('C4', '2022-10-03', 30),
('C6', '2022-09-23', 60),
('C7', '2022-09-14', 5),
('C7', '2022-10-05', 20),
('C7', '2022-11-14', 30),
('C8', '2022-09-22', 20),
('C8', '2022-09-30', 30),
('C9', '2022-08-20', 5),
('C9', '2022-09-02', 20);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `depots_par_usager`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `depots_par_usager`;
CREATE TABLE IF NOT EXISTS `depots_par_usager` (
`num_carte` varchar(5)
,`total_depose` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `depots_usager`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `depots_usager`;
CREATE TABLE IF NOT EXISTS `depots_usager` (
`num_carte` varchar(5)
,`total` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `moyenne_depots`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `moyenne_depots`;
CREATE TABLE IF NOT EXISTS `moyenne_depots` (
`moyenne_montant` decimal(14,4)
);

-- --------------------------------------------------------

--
-- Structure de la table `prestation`
--

DROP TABLE IF EXISTS `prestation`;
CREATE TABLE IF NOT EXISTS `prestation` (
  `num_prest` int NOT NULL,
  `lib_prest` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`num_prest`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `prestation`
--

INSERT INTO `prestation` (`num_prest`, `lib_prest`) VALUES
(1, 'Plat principal'),
(2, 'Entrée'),
(3, 'Dessert'),
(4, 'Boisson'),
(5, 'Café'),
(6, 'Alcool'),
(7, 'Apéritif'),
(8, 'Soda'),
(9, 'Supplément entrée');

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `recette_supplement_entree`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `recette_supplement_entree`;
CREATE TABLE IF NOT EXISTS `recette_supplement_entree` (
`total_recette` decimal(36,2)
);

-- --------------------------------------------------------

--
-- Structure de la table `tarif`
--

DROP TABLE IF EXISTS `tarif`;
CREATE TABLE IF NOT EXISTS `tarif` (
  `num_prest` int NOT NULL,
  `num_categ` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `prix` decimal(4,2) NOT NULL,
  PRIMARY KEY (`num_prest`,`num_categ`),
  KEY `num_categ` (`num_categ`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `tarif`
--

INSERT INTO `tarif` (`num_prest`, `num_categ`, `prix`) VALUES
(1, '1', 2.50),
(2, '1', 1.20),
(3, '1', 1.00),
(4, '1', 0.80),
(5, '1', 0.50),
(6, '1', 2.00),
(7, '1', 1.50),
(8, '1', 1.20),
(9, '1', 1.00),
(1, '2', 3.50),
(2, '2', 1.50),
(3, '2', 1.20),
(4, '2', 1.00),
(5, '2', 0.60),
(6, '2', 2.50),
(7, '2', 1.80),
(8, '2', 1.50),
(9, '2', 1.20),
(1, '3', 4.50),
(2, '3', 1.80),
(3, '3', 1.50),
(4, '3', 1.20),
(5, '3', 0.80),
(6, '3', 3.50),
(7, '3', 2.50),
(8, '3', 1.80),
(9, '3', 1.50),
(1, '4', 7.00),
(2, '4', 2.50),
(3, '4', 2.00),
(4, '4', 1.50),
(5, '4', 1.00),
(6, '4', 5.00),
(7, '4', 3.50),
(8, '4', 2.50),
(9, '4', 2.00);

-- --------------------------------------------------------

--
-- Structure de la table `ticket`
--

DROP TABLE IF EXISTS `ticket`;
CREATE TABLE IF NOT EXISTS `ticket` (
  `num_ticket` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `num_carte` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `date_achat` date NOT NULL,
  PRIMARY KEY (`num_ticket`),
  KEY `num_carte` (`num_carte`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ticket`
--

INSERT INTO `ticket` (`num_ticket`, `num_carte`, `date_achat`) VALUES
('T01', 'C1', '2022-10-03'),
('T02', 'C1', '2022-10-05'),
('T03', 'C1', '2022-10-10'),
('T04', 'C1', '2022-10-11'),
('T05', 'C1', '2022-11-02'),
('T06', 'C2', '2022-10-11'),
('T07', 'C2', '2022-10-13'),
('T08', 'C2', '2022-11-02'),
('T09', 'C2', '2022-11-10'),
('T10', 'C2', '2022-11-14'),
('T11', 'C3', '2022-10-11'),
('T12', 'C3', '2022-10-20'),
('T13', 'C3', '2022-10-24'),
('T14', 'C4', '2022-11-02'),
('T15', 'C4', '2022-11-14'),
('T16', 'C4', '2022-11-24'),
('T17', 'C4', '2022-12-12'),
('T18', 'C6', '2022-12-27'),
('T19', 'C6', '2022-11-14'),
('T20', 'C7', '2022-12-19'),
('T21', 'C7', '2022-11-22'),
('T22', 'C7', '2022-11-10'),
('T23', 'C7', '2022-11-08'),
('T24', 'C7', '2022-10-12'),
('T25', 'C8', '2022-11-22'),
('T26', 'C8', '2022-10-18'),
('T27', 'C9', '2022-12-19'),
('T28', 'C9', '2022-11-22'),
('T29', 'C10', '2022-10-20'),
('T30', 'C10', '2022-10-17'),
('T31', 'C10', '2022-10-14'),
('T32', 'C12', '2022-12-08'),
('T33', 'C12', '2022-11-23'),
('T34', 'C12', '2022-11-21'),
('T35', 'C12', '2022-10-19'),
('T36', 'C13', '2022-11-23'),
('T37', 'C13', '2022-11-15'),
('T38', 'C14', '2022-10-12'),
('T39', 'C14', '2022-09-21'),
('T40', 'C15', '2022-09-01');

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `vue_client_supp`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `vue_client_supp`;
CREATE TABLE IF NOT EXISTS `vue_client_supp` (
`nom` varchar(30)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `vue_moyenne_depots`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `vue_moyenne_depots`;
CREATE TABLE IF NOT EXISTS `vue_moyenne_depots` (
`AVG(montant)` decimal(14,4)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `vue_recette_supp`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `vue_recette_supp`;
CREATE TABLE IF NOT EXISTS `vue_recette_supp` (
`recette_totale` decimal(36,2)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `vue_somme_depots`
-- (Voir ci-dessous la vue réelle)
--
DROP VIEW IF EXISTS `vue_somme_depots`;
CREATE TABLE IF NOT EXISTS `vue_somme_depots` (
`num_carte` varchar(5)
,`total_depose` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Structure de la vue `clients_supplement_entree`
--
DROP TABLE IF EXISTS `clients_supplement_entree`;

DROP VIEW IF EXISTS `clients_supplement_entree`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `clients_supplement_entree`  AS SELECT DISTINCT `client`.`nom` AS `nom` FROM (((`client` join `ticket` on((`client`.`num_carte` = `ticket`.`num_carte`))) join `achat` on((`ticket`.`num_ticket` = `achat`.`num_ticket`))) join `prestation` on((`achat`.`num_prest` = `prestation`.`num_prest`))) WHERE (`prestation`.`lib_prest` = 'Supplément entrée') ;

-- --------------------------------------------------------

--
-- Structure de la vue `depots_par_usager`
--
DROP TABLE IF EXISTS `depots_par_usager`;

DROP VIEW IF EXISTS `depots_par_usager`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `depots_par_usager`  AS SELECT `depot`.`num_carte` AS `num_carte`, sum(`depot`.`montant`) AS `total_depose` FROM `depot` GROUP BY `depot`.`num_carte` ;

-- --------------------------------------------------------

--
-- Structure de la vue `depots_usager`
--
DROP TABLE IF EXISTS `depots_usager`;

DROP VIEW IF EXISTS `depots_usager`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `depots_usager`  AS SELECT `depot`.`num_carte` AS `num_carte`, sum(`depot`.`montant`) AS `total` FROM `depot` GROUP BY `depot`.`num_carte` ;

-- --------------------------------------------------------

--
-- Structure de la vue `moyenne_depots`
--
DROP TABLE IF EXISTS `moyenne_depots`;

DROP VIEW IF EXISTS `moyenne_depots`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `moyenne_depots`  AS SELECT avg(`depot`.`montant`) AS `moyenne_montant` FROM `depot` ;

-- --------------------------------------------------------

--
-- Structure de la vue `recette_supplement_entree`
--
DROP TABLE IF EXISTS `recette_supplement_entree`;

DROP VIEW IF EXISTS `recette_supplement_entree`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `recette_supplement_entree`  AS SELECT sum((`achat`.`nb_prest` * `tarif`.`prix`)) AS `total_recette` FROM (((`achat` join `ticket` on((`achat`.`num_ticket` = `ticket`.`num_ticket`))) join `client` on((`ticket`.`num_carte` = `client`.`num_carte`))) join `tarif` on(((`achat`.`num_prest` = `tarif`.`num_prest`) and (`client`.`num_categ` = `tarif`.`num_categ`)))) WHERE (`achat`.`num_prest` = 4) ;

-- --------------------------------------------------------

--
-- Structure de la vue `vue_client_supp`
--
DROP TABLE IF EXISTS `vue_client_supp`;

DROP VIEW IF EXISTS `vue_client_supp`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vue_client_supp`  AS SELECT DISTINCT `client`.`nom` AS `nom` FROM ((`client` join `ticket` on((`client`.`num_carte` = `ticket`.`num_carte`))) join `achat` on((`ticket`.`num_ticket` = `achat`.`num_ticket`))) WHERE (`achat`.`num_prest` = 9) ;

-- --------------------------------------------------------

--
-- Structure de la vue `vue_moyenne_depots`
--
DROP TABLE IF EXISTS `vue_moyenne_depots`;

DROP VIEW IF EXISTS `vue_moyenne_depots`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vue_moyenne_depots`  AS SELECT avg(`depot`.`montant`) AS `AVG(montant)` FROM `depot` ;

-- --------------------------------------------------------

--
-- Structure de la vue `vue_recette_supp`
--
DROP TABLE IF EXISTS `vue_recette_supp`;

DROP VIEW IF EXISTS `vue_recette_supp`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vue_recette_supp`  AS SELECT sum((`achat`.`nb_prest` * `tarif`.`prix`)) AS `recette_totale` FROM (((`achat` join `ticket` on((`achat`.`num_ticket` = `ticket`.`num_ticket`))) join `client` on((`ticket`.`num_carte` = `client`.`num_carte`))) join `tarif` on(((`achat`.`num_prest` = `tarif`.`num_prest`) and (`client`.`num_categ` = `tarif`.`num_categ`)))) WHERE (`achat`.`num_prest` = 9) ;

-- --------------------------------------------------------

--
-- Structure de la vue `vue_somme_depots`
--
DROP TABLE IF EXISTS `vue_somme_depots`;

DROP VIEW IF EXISTS `vue_somme_depots`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vue_somme_depots`  AS SELECT `depot`.`num_carte` AS `num_carte`, sum(`depot`.`montant`) AS `total_depose` FROM `depot` GROUP BY `depot`.`num_carte` ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
