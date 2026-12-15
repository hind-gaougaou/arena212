USE arena212;
     


    --  ajoute un condidat dans une tournois
-- SELECT * FROM inscriptions WHERE tournoi_id = 6;

-- INSERT INTO inscriptions (joueur_id,tournoi_id)
-- VALUES(19,6);

-- SELECT * FROM inscriptions WHERE tournoi_id = 6;

--   modifier statut
SELECT id, nom, statut FROM tournois WHERE id = 6;


UPDATE tournois
SET statut = 'en_cours'
WHERE id = 6;


SELECT id, nom, statut FROM tournois WHERE id = 6;


    -- modifier la ville d'un jouer
SELECT id, pseudo, ville FROM joueurs WHERE id = 19;
 


 UPDATE joueurs
 SET ville='youssoufia'

SELECT id, pseudo, ville FROM joueurs WHERE id = 19;



SELECT * FROM inscriptions WHERE joueur_id = 19 AND tournoi_id = 6;

 DELETE FROM inscriptions
  WHERE joueur_id =19 AND tournoi_id=6




SELECT * FROM inscriptions WHERE joueur_id = 19 AND tournoi_id = 6;