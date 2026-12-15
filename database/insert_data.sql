use `livraison_tana`;
-- 1. Motos
INSERT INTO `moto` (`immatriculation`, `marque`, `modele`, `date_acquisition`) VALUES
('4521 TBE', 'Yamaha', 'Crypton', '2024-02-10'),
('7834 TBF', 'Honda', 'Wave 110', '2024-05-18'),
('9102 TBG', 'TVS', 'HLX 125', '2025-01-12'),
('2468 TBH', 'Suzuki', 'GN 125', '2025-03-20');
INSERT INTO `livreur` (`nom`, `prenom`, `telephone`, `date_embauche`) VALUES
('Rakoto', 'Jean', '0341234567', '2024-03-01'),
('Rabe', 'Hery', '0329876543', '2024-06-15'),
('Andria', 'Miora', '0334567890', '2025-02-01')
('Randria', 'Fidy', '0387654321', '2025-04-10');
-- 3. Dépôts
INSERT INTO `depot` (`nom`, `adresse`) VALUES
('Dépôt Analakely', 'Rue Rainitovo, Analakely'),
('Dépôt Ankorondrano', 'Boulevard de l\'Europe, Ankorondrano');

-- 4. Zones de livraison
INSERT INTO `zone_livraison` (`code`, `nom`) VALUES
('Z-67', '67Ha et alentours'),
('Z-IV', 'Ivandry'),
('Z-ANJ', 'Analamahitsy');
-- 3. Dépôts
INSERT INTO `depot` (`nom`, `adresse`) VALUES
('Dépôt Analakely', 'Rue Rainitovo, Analakely'),
('Dépôt Ankorondrano', 'Boulevard de l\'Europe, Ankorondrano');

-- 4. Zones de livraison
INSERT INTO `zone_livraison` (`code`, `nom`) VALUES
('Z-67', '67Ha et alentours'),
('Z-IV', 'Ivandry'),
('Z-ANJ', 'Analamahitsy');