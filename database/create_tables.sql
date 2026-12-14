CREATE DATABASE IF NOT EXISTS `livraison_tana`;
USE `livraison_tana`;

CREATE TABLE `moto` (
    `id`               INT          AUTO_INCREMENT PRIMARY KEY,
    `immatriculation`  VARCHAR(30)  NOT NULL UNIQUE,
    `marque`           VARCHAR(100) NOT NULL,
    `modele`           VARCHAR(100) NOT NULL,
    `date_acquisition` DATE         NOT NULL
);

CREATE TABLE `livreur` (
    `id`            INT          AUTO_INCREMENT PRIMARY KEY,
    `nom`           VARCHAR(100) NOT NULL,
    `prenom`        VARCHAR(100) NOT NULL,
    `telephone`     VARCHAR(30)  NOT NULL UNIQUE,
    `date_embauche` DATE         NOT NULL
);

CREATE TABLE `depot` (
    `id`      INT          AUTO_INCREMENT PRIMARY KEY,
    `nom`     VARCHAR(100) NOT NULL UNIQUE,
    `adresse` VARCHAR(255) NOT NULL
);

CREATE TABLE `zone_livraison` (
    `id`   INT          AUTO_INCREMENT PRIMARY KEY,
    `code` VARCHAR(30)  NOT NULL UNIQUE,
    `nom`  VARCHAR(100) NOT NULL
);

CREATE TABLE `affectation` (
    `id`               INT  AUTO_INCREMENT PRIMARY KEY,
    `date_affectation` DATE NOT NULL,
    `moto_id`          INT  NOT NULL,
    `livreur_id`       INT  NOT NULL,
    UNIQUE (`date_affectation`, `moto_id`),
    UNIQUE (`date_affectation`, `livreur_id`),
    CONSTRAINT `fk_affectation_moto` FOREIGN KEY (`moto_id`) REFERENCES `moto`(`id`),
    CONSTRAINT `fk_affectation_livreur` FOREIGN KEY (`livreur_id`) REFERENCES `livreur`(`id`)
);

CREATE TABLE `tournee` (
    `id`               INT      AUTO_INCREMENT PRIMARY KEY,
    `affectation_id`   INT      NOT NULL,
    `date_heure_debut` DATETIME NOT NULL,
    `date_heure_fin`   DATETIME NOT NULL,
    CONSTRAINT `fk_tournee_affectation` FOREIGN KEY (`affectation_id`) REFERENCES `affectation`(`id`),
    CONSTRAINT `chk_tournee_dates` CHECK (`date_heure_fin` > `date_heure_debut`)
);

CREATE TABLE `depot_zone_distance` (
    `id`          INT           AUTO_INCREMENT PRIMARY KEY,
    `depot_id`    INT           NOT NULL,
    `zone_id`     INT           NOT NULL,
    `distance_km` DECIMAL(8, 2) NOT NULL,
    UNIQUE (`depot_id`, `zone_id`),
    CONSTRAINT `fk_dzd_depot` FOREIGN KEY (`depot_id`) REFERENCES `depot`(`id`),
    CONSTRAINT `fk_dzd_zone`  FOREIGN KEY (`zone_id`)  REFERENCES `zone_livraison`(`id`),
    CONSTRAINT `chk_distance_positive` CHECK (`distance_km` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `panne_moto` (
    `id`             INT          AUTO_INCREMENT PRIMARY KEY,
    `moto_id`        INT          NOT NULL,
    `date_debut`     DATETIME     NOT NULL,
    `date_fin`       DATETIME     NULL,
    `description`    VARCHAR(255) NULL,
    CONSTRAINT `fk_panne_moto` FOREIGN KEY (`moto_id`) REFERENCES `moto`(`id`),
    CONSTRAINT `chk_panne_dates` CHECK (`date_fin` IS NULL OR `date_fin` > `date_debut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `parametre_salaire` (
    `id`                INT           AUTO_INCREMENT PRIMARY KEY,
    `moto_id`           INT           NOT NULL,
    `versement_minimum` DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    `pourcentage_1`     DECIMAL(5, 2)  NOT NULL DEFAULT 25.00,
    `pourcentage_2`     DECIMAL(5, 2)  NOT NULL DEFAULT 8.00,
    `date_debut`        DATE          NOT NULL,
    `date_fin`          DATE          NULL,
    CONSTRAINT `fk_param_salaire_moto` FOREIGN KEY (`moto_id`) REFERENCES `moto`(`id`),
    CONSTRAINT `chk_param_salaire_dates` CHECK (`date_fin` IS NULL OR `date_fin` >= `date_debut`),
    CONSTRAINT `chk_param_salaire_vals` CHECK (`versement_minimum` >= 0 AND `pourcentage_1` >= 0 AND `pourcentage_2` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;