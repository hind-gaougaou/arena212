USE arena212;

--  Afficher tous les joueurs
SELECT * FROM joueurs;
--  Afficher le pseudo et la ville de chaque joueur
SELECT pseudo, ville FROM joueurs;

-- -Afficher la liste des villes sans doublon
SELECT DISTINCT ville FROM joueurs;

--  Afficher les tournois à venir
SELECT * FROM tournois
WHERE statut = 'a_venir';

--  Afficher les joueurs de Casablanca et de Rabat en une seule requête
SELECT * FROM joueurs
WHERE ville IN ('Casablanca', 'Rabat');

--  Afficher les tournois dont le prize pool dépasse 5 000 DH
SELECT * FROM tournois
WHERE prize_pool > 5000;

--  Afficher les tournois de décembre 2026
SELECT * FROM tournois
WHERE date_tournoi BETWEEN '2026-12-01' AND '2026-12-31';

--  Chercher les joueurs dont le pseudo contient « king »
SELECT * FROM joueurs
WHERE pseudo LIKE '%king%';


--   triie et limitation 
SELECT * FROM tournois
ORDER BY  date_tournoi DESC;


SELECT * FROM tournois
ORDER BY prize_pool DESC
LIMIT 3;

SELECT * FROM joueurs
ORDER BY date_inscription DESC, id DESC
LIMIT 5;


--  calculer 

-- nombre total de joueurs
SELECT COUNT(*) AS total_joueurs
FROM joueurs;

-- prize pool total, moyen, minimum et maximum
SELECT 
    SUM(prize_pool) AS prize_pool_total,
    AVG(prize_pool) AS prize_pool_moyen,
    MIN(prize_pool) AS prize_pool_min,
    MAX(prize_pool) AS prize_pool_max
FROM tournois;

--  combien de joueurs sont inscrits au tournoi 1
SELECT COUNT(*) AS inscrits_tournoi_1
FROM inscriptions
WHERE tournoi_id = 1;

-- le nombre de joueurs par ville
SELECT ville,
 COUNT(*) AS nombre_joueurs
FROM joueurs
GROUP BY ville;

--  le nombre de tournois par jeu
SELECT jeu_id, 
COUNT(*) AS nombre_tournois
FROM tournois
GROUP BY jeu_id;

--  Afficher les villes qui comptent au moins 3 joueurs
SELECT ville, COUNT(*) AS nombre_joueurs
FROM joueurs
GROUP BY ville
HAVING COUNT(*) >= 3;


