--  j'ajoute un morceau dans ma playlist 
INSERT INTO morceaux (title,artiste,genre,duree,annee_sortie,playlist_id)
VALUES ('my best friend','lhssen zeta','pop',190,2026,2);

-- j'écoute un morceau, ses écoutes augmentent de 1
UPDATE morceaux 
SET nombre_ecoute=nombre_ecoute+1 
WHERE id=21;

--  je retire un morceau de ma playlist 
DELETE FROM morceaux 
WHERE id=21;