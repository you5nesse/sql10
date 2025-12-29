-- Dump created by MySQL pump utility, version: 8.0.44, Win64 (x86_64)
-- Dump start time: Mon Dec 29 13:11:05 2025
-- Server version: 8.0.44

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE;
SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET @@SESSION.SQL_LOG_BIN= 0;
SET @OLD_TIME_ZONE=@@TIME_ZONE;
SET TIME_ZONE='+00:00';
SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION;
SET NAMES utf8mb4;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `banque_demo` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
CREATE TABLE `banque_demo`.`compte` (
`id` int NOT NULL AUTO_INCREMENT,
`titulaire` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
`solde` decimal(10,2) NOT NULL DEFAULT '0.00',
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `bibliotheque` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
CREATE TABLE `bibliotheque`.`auteur` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `bibliotheque`.`abonne` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
`email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `bibliotheque`.`emprunt` (
`ouvrage_id` int NOT NULL,
`abonne_id` int NOT NULL,
`date_debut` date NOT NULL DEFAULT (curdate()),
`date_fin` date DEFAULT NULL,
PRIMARY KEY (`ouvrage_id`,`abonne_id`,`date_debut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `bibliotheque`.`ouvrage` (
`id` int NOT NULL AUTO_INCREMENT,
`titre` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
`disponible` tinyint(1) NOT NULL DEFAULT '1',
`auteur_id` int NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `boutique_online` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
INSERT INTO `banque_demo`.`compte` VALUES (1,"Alice",1020.00),(2,"Bob",700.00);
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `shop` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bibliotheque`;
ALTER TABLE `bibliotheque`.`abonne` ADD UNIQUE KEY `email` (`email`);
CREATE TABLE `boutique_online`.`clients` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
`prenom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
`email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
`telephone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
`ville` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT 'Paris',
`code_postal` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
`date_inscription` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
`statut` enum('actif','inactif','suspendu') COLLATE utf8mb4_unicode_ci DEFAULT 'actif',
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `boutique_online`.`produits` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
`prix` decimal(10,2) NOT NULL,
`stock` int DEFAULT '0',
`date_creation` date DEFAULT (curdate()),
`categorie` enum('Electronique','Vetement','Alimentation') COLLATE utf8mb4_unicode_ci NOT NULL,
`poids` decimal(8,3) DEFAULT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
USE `bibliotheque`;
ALTER TABLE `bibliotheque`.`emprunt` ADD KEY `indx_emprunt_abonne_id` (`abonne_id`);
ALTER TABLE `bibliotheque`.`emprunt` ADD KEY `idx_emprunt_abonne_id` (`abonne_id`);
ALTER TABLE `bibliotheque`.`emprunt` ADD KEY `id_emprunt_abonne_id` (`abonne_id`);
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `universite` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
ALTER TABLE `bibliotheque`.`emprunt` ADD CONSTRAINT `fk_emprunt_abonne` FOREIGN KEY (`abonne_id`) REFERENCES `abonne` (`id`) ON DELETE CASCADE;
ALTER TABLE `bibliotheque`.`emprunt` ADD CONSTRAINT `fk_emprunt_ouvrage` FOREIGN KEY (`ouvrage_id`) REFERENCES `ouvrage` (`id`) ON DELETE RESTRICT;
ALTER TABLE `bibliotheque`.`emprunt` ADD CONSTRAINT `ck_date_emprunt` CHECK (((`date_fin` is null) or (`date_fin` >= `date_debut`)));
CREATE TABLE `shop`.`client` (
`idclient` int NOT NULL AUTO_INCREMENT,
`nom` varchar(45) NOT NULL,
`prenom` varchar(45) NOT NULL,
`idville` int NOT NULL,
PRIMARY KEY (`idclient`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
USE `bibliotheque`;
CREATE TABLE `shop`.`vile` (
`idvile` int NOT NULL,
`nom` varchar(45) NOT NULL,
PRIMARY KEY (`idvile`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
ALTER TABLE `bibliotheque`.`ouvrage` ADD KEY `fk_ouvrage_auteur` (`auteur_id`);
ALTER TABLE `bibliotheque`.`ouvrage` ADD CONSTRAINT `fk_ouvrage_auteur` FOREIGN KEY (`auteur_id`) REFERENCES `auteur` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
INSERT INTO `boutique_online`.`clients` VALUES (1,"Dupont","Jean","jean.dupont@email.com",NULL,"Paris","75001","2025-12-16 16:21:32","actif"),(2,"Martin","Sophie","sophie.martin@email.com",NULL,"Paris","69001","2025-12-16 16:21:32","actif");
CREATE TABLE `universite`.`cours` (
`id` int NOT NULL AUTO_INCREMENT,
`titre` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`credits` int NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `universite`.`enseignement` (
`id` int NOT NULL AUTO_INCREMENT,
`cours_id` int DEFAULT NULL,
`professeur_id` int DEFAULT NULL,
`semestre` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `universite`.`etudiant` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
INSERT INTO `boutique_online`.`produits` VALUES (1,"Smartphone",699.99,50,"2025-12-16","Electronique",NULL),(2,"T-shirt",29.99,100,"2025-12-16","Vetement",NULL),(3,"Lait",1.20,200,"2025-12-16","Alimentation",NULL);
CREATE TABLE `universite`.`inscription` (
`id` int NOT NULL AUTO_INCREMENT,
`etudiant_id` int NOT NULL,
`enseignement_id` int NOT NULL,
`date_inscription` date NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `universite`.`examen` (
`id` int NOT NULL AUTO_INCREMENT,
`inscription_id` int NOT NULL,
`date_examen` date NOT NULL,
`score` decimal(4,2) DEFAULT NULL,
`commentaire` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `universite`.`professeur` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`departement` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
DROP VIEW IF EXISTS `universite`.`vue_etudiant_charges`;
CREATE VIEW `universite`.`vue_etudiant_charges` AS SELECT
 1 AS `id`,
 1 AS `nom`,
 1 AS `nb_inscriptions`,
 1 AS `total_credits`;
DROP VIEW IF EXISTS `universite`.`vue_performances`;
CREATE VIEW `universite`.`vue_performances` AS SELECT
 1 AS `etudiant_id`,
 1 AS `nom`,
 1 AS `moyenne_score`;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `universite_dev` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `universite_prod` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `universite_test` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `boutique_online`;
ALTER TABLE `boutique_online`.`clients` ADD UNIQUE KEY `email` (`email`);
ALTER TABLE `boutique_online`.`clients` ADD CONSTRAINT `clients_chk_2` CHECK (regexp_like(`code_postal`,_utf8mb4'^[0-9]{5}$'));
ALTER TABLE `boutique_online`.`clients` ADD CONSTRAINT `clients_chk_3` CHECK (((length(`nom`) >= 2) and (length(`prenom`) >= 2)));
ALTER TABLE `boutique_online`.`clients` ADD CONSTRAINT `clients_chk_4` CHECK ((((`statut` = _utf8mb4'actif') and (`date_inscription` is not null)) or (`statut` <> _utf8mb4'actif')));
INSERT INTO `shop`.`client` VALUES (1,"hamza","dlej",1),(2,"ahmed","jenf",2),(4,"ali","ejnfl",3);
INSERT INTO `shop`.`vile` VALUES (1,"marrakech"),(2,"agadir"),(3,"fes");
INSERT INTO `universite`.`etudiant` VALUES (1,"Alice","alice@etu.fr"),(2,"Bob","bob@etu.fr");
INSERT INTO `universite`.`cours` VALUES (1,"Programmation","CS101",5),(2,"Bases de données","CS102",6),(3,"Algèbre","MA101",4);
INSERT INTO `universite`.`enseignement` VALUES (1,1,1,"S1"),(2,2,1,"S1");
USE `boutique_online`;
ALTER TABLE `boutique_online`.`produits` ADD UNIQUE KEY `nom` (`nom`);
ALTER TABLE `boutique_online`.`produits` ADD CONSTRAINT `produits_chk_1` CHECK ((`prix` > 0));
ALTER TABLE `boutique_online`.`produits` ADD CONSTRAINT `produits_chk_2` CHECK ((`stock` >= 0));
ALTER TABLE `boutique_online`.`produits` ADD CONSTRAINT `produits_chk_3` CHECK (((`poids` is null) or (`poids` > 0)));
ALTER TABLE `boutique_online`.`produits` ADD CONSTRAINT `produits_chk_4` CHECK ((`nom` <> _utf8mb4''));
INSERT INTO `universite`.`inscription` VALUES (1,1,1,"2025-09-01"),(2,1,2,"2025-09-02"),(3,2,1,"2025-09-01"),(4,2,2,"2025-09-02");
INSERT INTO `universite`.`professeur` VALUES (1,"Dupont","dupont@uni.fr","Informatique"),(2,"Martin","martin@uni.fr","Mathématiques");
INSERT INTO `universite`.`examen` VALUES (1,1,"2025-12-24",15.00,NULL),(2,2,"2025-12-24",12.00,NULL),(3,3,"2025-12-24",18.00,NULL),(4,4,"2025-12-24",10.00,NULL);
USE `shop`;
ALTER TABLE `shop`.`client` ADD KEY `idvile_idx` (`idclient`);
ALTER TABLE `shop`.`client` ADD KEY `idville_idx` (`idville`);
ALTER TABLE `shop`.`client` ADD CONSTRAINT `idville` FOREIGN KEY (`idville`) REFERENCES `vile` (`idvile`) ON DELETE CASCADE ON UPDATE CASCADE;
USE `universite`;
USE `universite`;
ALTER TABLE `universite`.`etudiant` ADD UNIQUE KEY `email` (`email`);
ALTER TABLE `universite`.`enseignement` ADD KEY `cours_id` (`cours_id`);
ALTER TABLE `universite`.`enseignement` ADD KEY `professeur_id` (`professeur_id`);
USE `universite`;
ALTER TABLE `universite`.`cours` ADD UNIQUE KEY `code` (`code`);
ALTER TABLE `universite`.`enseignement` ADD CONSTRAINT `enseignement_ibfk_1` FOREIGN KEY (`cours_id`) REFERENCES `cours` (`id`);
ALTER TABLE `universite`.`enseignement` ADD CONSTRAINT `enseignement_ibfk_2` FOREIGN KEY (`professeur_id`) REFERENCES `professeur` (`id`) ON DELETE SET NULL;
USE `universite`;
USE `universite`;
USE `universite`;
ALTER TABLE `universite`.`examen` ADD KEY `inscription_id` (`inscription_id`);
ALTER TABLE `universite`.`professeur` ADD UNIQUE KEY `email` (`email`);
ALTER TABLE `universite`.`inscription` ADD UNIQUE KEY `etudiant_id` (`etudiant_id`,`enseignement_id`);
ALTER TABLE `universite`.`examen` ADD CONSTRAINT `examen_ibfk_1` FOREIGN KEY (`inscription_id`) REFERENCES `inscription` (`id`);
DROP VIEW IF EXISTS `universite`.`vue_etudiant_charges`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `universite`.`vue_etudiant_charges` AS select `e`.`id` AS `id`,`e`.`nom` AS `nom`,count(`i`.`id`) AS `nb_inscriptions`,sum(`c`.`credits`) AS `total_credits` from (((`universite`.`etudiant` `e` left join `universite`.`inscription` `i` on((`e`.`id` = `i`.`etudiant_id`))) left join `universite`.`enseignement` `en` on((`i`.`enseignement_id` = `en`.`id`))) left join `universite`.`cours` `c` on((`en`.`cours_id` = `c`.`id`))) group by `e`.`id`,`e`.`nom`;
ALTER TABLE `universite`.`inscription` ADD KEY `enseignement_id` (`enseignement_id`);
ALTER TABLE `universite`.`examen` ADD CONSTRAINT `examen_chk_1` CHECK ((`score` between 0 and 20));
ALTER TABLE `universite`.`inscription` ADD CONSTRAINT `inscription_ibfk_1` FOREIGN KEY (`etudiant_id`) REFERENCES `etudiant` (`id`);
ALTER TABLE `universite`.`inscription` ADD CONSTRAINT `inscription_ibfk_2` FOREIGN KEY (`enseignement_id`) REFERENCES `enseignement` (`id`);
DROP VIEW IF EXISTS `universite`.`vue_performances`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `universite`.`vue_performances` AS select `e`.`id` AS `etudiant_id`,`e`.`nom` AS `nom`,avg(`ex`.`score`) AS `moyenne_score` from ((`universite`.`etudiant` `e` left join `universite`.`inscription` `i` on((`e`.`id` = `i`.`etudiant_id`))) left join `universite`.`examen` `ex` on((`i`.`id` = `ex`.`inscription_id`))) group by `e`.`id`,`e`.`nom`;
SET TIME_ZONE=@OLD_TIME_ZONE;
SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS;
SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
SET SQL_MODE=@OLD_SQL_MODE;
-- Dump end time: Mon Dec 29 13:11:05 2025
