USE arena212;


INSERT INTO jeux(titre,genre,plateforme) VALUES

('Valorant', 'FPS', 'PC'),
('Counter-Strike 2', 'FPS', 'PC'),
('EA Sports FC 25', 'Sport', 'Console'),
('Tekken 8', 'Combat', 'Console'),
('League of Legends', 'MOBA', 'PC'),
('Free Fire', 'Battle Royale', 'Mobile');


INSERT INTO joueurs(pseudo,nom_complet,email,ville,date_naissance) VALUES

('AtlasKing', 'Youssef Benali', 'youssef.benali@email.ma', 'Casablanca', '2002-05-14'),
('CasaSniper', 'Mehdi El Idrissi', 'mehdi.idrissi@email.ma', 'Casablanca', '2001-11-20'),
('RabatShadow', 'Salma Tazi', 'salma.tazi@email.ma', 'Rabat', '2003-02-10'),
('LionKing212', 'Hamza Berrada', 'hamza.berrada@email.ma', 'Rabat', '2000-08-03'),
('KechViper', 'Othmane Alaoui', 'othmane.alaoui@email.ma', 'Marrakech', '2002-09-18'),
('TangerStorm', 'Amina Chraibi', 'amina.chraibi@email.ma', 'Tanger', '2004-01-25'),
('SoussHunter', 'Karim Amrani', 'karim.amrani@email.ma', 'Agadir', '2001-07-12'),
('OrientalPro', 'Nabil Mansouri', 'nabil.mansouri@email.ma', 'Oujda', '2002-03-30'),
('NightKing', 'Tarik Bennani', 'tarik.bennani@email.ma', 'Casablanca', '2003-06-09'),
('ZayaneBlade', 'Ines Fassi', 'ines.fassi@email.ma', 'Rabat', '2004-04-17'),
('DakhlaWave', 'Anas Lahlou', 'anas.lahlou@email.ma', 'Casablanca', '2001-12-01'),
('AtlasQueen', 'Meryem Bouzidi', 'meryem.bouzidi@email.ma', 'Marrakech', '2003-10-15'),
('RifWolf', 'Soufiane Kabbaj', 'soufiane.kabbaj@email.ma', 'Tanger', '2000-05-22'),
('AgadirAce', 'Hajar Zerouali', 'hajar.zerouali@email.ma', 'Agadir', '2002-08-29'),
('OujdaTitan', 'Reda Slaoui', 'reda.slaoui@email.ma', 'Oujda', '2001-04-04'),
('AnfaGhost', 'Walid Cherkaoui', 'walid.cherkaoui@email.ma', 'Casablanca', '2003-11-11'),
('ChellahFox', 'Kenza Filali', 'kenza.filali@email.ma', 'Rabat', '2002-07-07'),
('MenaraSpark', 'Ilyas Tahiri', 'ilyas.tahiri@email.ma', 'Marrakech', '2004-02-28'),
('SoloRider', 'Ayoub Kettani', 'ayoub.kettani@email.ma', 'Tanger', '2001-09-05'),
('Newbie212', 'Sara Ouazzani', 'sara.ouazzani@email.ma', 'Agadir', '2005-01-19');


INSERT INTO tournois(nom,jeu_id,ville,date_tournoi,prize_pool,statut) VALUES
 ('Casablanca Valorant Open', 1, 'Casablanca', '2026-10-15', 8000.00, 'termine'),
('Rabat FC 25 Cup', 3, 'Rabat', '2026-10-28', 6000.00, 'termine'),
('Marrakech Tekken Clash', 4, 'Marrakech', '2026-11-12', 4500.00, 'termine'),
('Tanger CS2 Masters', 2, 'Tanger', '2026-11-25', 10000.00, 'termine'),
('Agadir LoL Championship', 5, 'Agadir', '2026-12-15', 7500.00, 'en_cours'),
('Winter Free Fire Showdown', 6, 'Casablanca', '2026-12-22', 3500.00, 'a_venir'),
('End of Year Valorant Finals', 1, 'Rabat', '2026-12-30', 12000.00, 'a_venir'),
('Oujda New Year Cup', 3, 'Oujda', '2026-12-31', 5500.00, 'a_venir');



INSERT INTO inscriptions(joueur_id,tournoi_id,classement_final,points)  VALUES



-- Tournoi 1 (termine) : 6 joueurs
(1, 1, 1, 100),
(2, 1, 2, 75),
(3, 1, 3, 50),
(4, 1, 4, 30),
(5, 1, 5, 20),
(6, 1, 6, 10),
-- Tournoi 2 (termine) : 6 joueurs
(3, 2, 1, 100),
(7, 2, 2, 75),
(8, 2, 3, 50),
(9, 2, 4, 30),
(10, 2, 5, 20),
(11, 2, 6, 10),
-- Tournoi 3 (termine) : 6 joueurs
(5, 3, 1, 100),
(12, 3, 2, 75),
(13, 3, 3, 50),
(14, 3, 4, 30),
(15, 3, 5, 20),
(1, 3, 6, 10),
-- Tournoi 4 (termine) : 6 joueurs
(2, 4, 1, 100),
(6, 4, 2, 75),
(9, 4, 3, 50),
(13, 4, 4, 30),
(16, 4, 5, 20),
(17, 4, 6, 10),
-- Tournoi 5 (en_cours) : 6 joueurs (classement NULL, points 0)
(4, 5, NULL, 0),
(7, 5, NULL, 0),
(10, 5, NULL, 0),
(14, 5, NULL, 0),
(16, 5, NULL, 0),
(18, 5, NULL, 0),
-- Tournoi 6 (a_venir) : 5 joueurs (classement NULL, points 0)
(1, 6, NULL, 0),
(8, 6, NULL, 0),
(11, 6, NULL, 0),
(15, 6, NULL, 0),
(18, 6, NULL, 0),
-- Tournoi 7 (a_venir) : 5 joueurs (classement NULL, points 0)
(2, 7, NULL, 0),
(3, 7, NULL, 0),
(9, 7, NULL, 0),
(12, 7, NULL, 0),
(17, 7, NULL, 0);

--    ajout de condidat dans tournoi
INSERT INTO inscriptions (id, joueur_id, tournoi_id)
VALUES (36, 19, 6);