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



SELECT * FROM tournois
ORDER BY  date_tournoi DESC;


SELECT * FROM tournois
ORDER BY prize_pool DESC
LIMIT 3;

SELECT * FROM joueurs
ORDER BY date_inscription DESC, id DESC
LIMIT 5;

