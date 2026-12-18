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


--  Je veux voir la liste des tournois avec le titre du jeu associé.
SELECT tournois.* ,jeux.titre

FROM tournois
INNER JOIN jeux
ON tournois.jeu_id=jeux.id;



-- Je veux voir les pseudos des joueurs inscrits à un tournoi donné.


select joueurs.pseudo 
FROM  joueurs
INNER JOIN  inscriptions
 ON joueurs.id = inscriptions.joueur_id
WHERE inscriptions.tournoi_id = 1;



-- Je veux voir le pseudo de chaque joueur, le nom des tournois auxquels il participe et le titre des jeux associés.

SELECT  joueurs.pseudo ,tournois.nom AS tourn,jeux.titre AS jeu
 FROM inscriptions
 INNER JOIN  joueurs
 ON  inscriptions.joueur_id =joueurs.id
 
 INNER JOIN tournois
  ON inscriptions.tournoi_id = tournois.id
INNER JOIN jeux
    ON tournois.jeu_id = jeux.id;

-- Je veux voir les joueurs inscrits aux tournois à venir, avec le nom et la date de chaque tournoi.
SELECT joueurs.pseudo,tournois.nom AS tournoi,tournois.date_tournoi
FROM inscriptions
INNER JOIN joueurs
    ON inscriptions.joueur_id = joueurs.id
INNER JOIN tournois
    ON inscriptions.tournoi_id = tournois.id
WHERE tournois.statut = 'a_venir';



-- Je veux voir les gagnants des tournois terminés, avec leur pseudo, le nom du tournoi et les points remportés.


SELECT joueurs.pseudo,tournois.nom AS tournoi,inscriptions.points
FROM inscriptions
INNER JOIN joueurs
    ON inscriptions.joueur_id = joueurs.id
INNER JOIN tournois
    ON inscriptions.tournoi_id = tournois.id
WHERE tournois.statut = 'termine'
ORDER BY inscriptions.points DESC;

-- Je veux connaître le nombre d'inscrits de chaque tournoi, y compris les tournois sans inscrit.
SELECT
    tournois.nom AS tournoi,
    COUNT(inscriptions.joueur_id) AS nb_inscrits
FROM tournois
LEFT JOIN inscriptions
    ON tournois.id = inscriptions.tournoi_id
GROUP BY tournois.id, tournois.nom; 




-- Je veux connaître le nombre de tournois organisés pour chaque jeu, y compris les jeux sans 


SELECT
    jeux.id AS jeu_id,
    jeux.titre AS jeu,
    COUNT(tournois.id) AS nombre_tournois
FROM jeux
LEFT JOIN tournois
    ON tournois.jeu_id = jeux.id
GROUP BY jeux.id, jeux.titre
ORDER BY nombre_tournois DESC, jeux.titre ASC;



-- Je veux connaître le nombre de participations de chaque joueur, y compris les joueurs n'ayant jamais participé.

SELECT
    tournois.id AS tournoi_id,tournois.nom AS tournoi,
    COUNT(inscriptions.id) AS nombre_inscrits
FROM tournois
LEFT JOIN inscriptions ON inscriptions.tournoi_id = tournois.id
GROUP BY tournois.id, tournois.nom
ORDER BY nombre_inscrits DESC, tournois.nom ASC;


-- Je veux identifier les joueurs ayant participé à au moins 3 tournois terminés.

SELECT joueurs.id AS joueur_id,joueurs.pseudo AS joueur,COUNT(inscriptions.id) AS nombre_participations
FROM joueurs
LEFT JOIN inscriptions
ON inscriptions.joueur_id = joueurs.id
GROUP BY joueurs.id, joueurs.pseudo
ORDER BY nombre_participations DESC, joueurs.pseudo ASC;

-- Je veux connaître le nombre total de points remportés par les joueurs de chaque ville.
SELECT
       joueurs.ville,
    COALESCE(SUM(inscriptions.points), 0) AS total_points
FROM joueurs
LEFT JOIN inscriptions
    ON inscriptions.joueur_id = joueurs.id
GROUP BY joueurs.ville
ORDER BY total_points DESC;

-- Je veux connaître le prize pool total des tournois pour chaque jeu.

SELECT
    jeux.nom AS jeu,
    COALESCE(SUM(tournois.prize_pool), 0) AS total_prize_pool
FROM jeux
LEFT JOIN tournois
    ON tournois.jeu_id = jeux.id
GROUP BY jeux.id, jeux.nom
ORDER BY total_prize_pool DESC;
