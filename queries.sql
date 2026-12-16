-- **Niveau 1 — Lire**
--  voir tout le catalogue
SELECT * from morceaux;

--  voir le titre et l'artiste de chaque morceau
SELECT title, artiste FROM morceaux;

-- je veux voir les playlists avec leur mood
SELECT name, mood FROM playlists;

-- je veux voir les genres, sans doublon.
SELECT DISTINCT genre FROM morceaux;

-- **Niveau 2 — Filtrer**

--  voir les morceaux de Rap
SELECT * FROM morceaux WHERE genre = "Rap";
--  voir les morceaux d'un artiste précis.
SELECT * FROM morceaux WHERE artiste = "rami";

-- voir les morceaux de plus de 4 minutes.
SELECT * FROM morceaux WHERE duree > 4 * 60;

-- voir les morceaux sortis entre 2020 et 2024.
SELECT * FROM morceaux WHERE annee_sortie BETWEEN 2020 AND 2024;

-- cherche les titres qui contiennent « nuit ».
SELECT * FROM morceaux WHERE title LIKE '%nuit%';

-- voir le Raï, le Gnaoua et le Chaâbi en une seule requête.
SELECT * FROM morceaux WHERE genre IN ('Rai', 'Gnaoua', 'Chaabi');

-- voir les playlists privées au mood study.

SELECT * FROM playlists WHERE is_public = TRUE AND mood = 'study';

-- **Niveau 3 — Trier et limiter**

--  voir les morceaux du plus récent au plus ancien.
SELECT * FROM morceaux ORDER BY date_ajoute DESC;

--  voir le Top 5 des morceaux les plus écoutés.
SELECT * FROM morceaux ORDER BY nombre_ecoute DESC LIMIT 5;
--  voir les 3 morceaux les plus courts.
SELECT * FROM morceaux ORDER BY duree LIMIT 3;
--  voir les morceaux triés par genre, puis par titre.
SELECT * FROM morceaux ORDER BY genre, title;

--   voir les 10 derniers morceaux ajoutés.
SELECT * FROM morceaux ORDER BY date_ajoute DESC LIMIT 10;

**Niveau 4 — Calculer**

--  connaître le nombre total de morceaux.
SELECT COUNT(*) AS total FROM morceaux;

--  connaître la durée moyenne, en secondes puis en minutes arrondies.
SELECT ROUND(AVG(duree),2) AS moyenne_sec, ROUND(AVG(duree)/60,2) AS moyenne_min FROM morceaux;

--  connaître la durée du morceau le plus long et du plus court.

SELECT MAX(duree) AS plus_long , MIN(duree) AS plus_court FROM morceaux;
--   connaître le total des écoutes de la plateforme.
SELECT  SUM(nombre_ecoute) AS nb_ecoute FROM morceaux ;
--   connaître la durée totale du catalogue en minutes.
 SELECT  ROUND(SUM(duree)/60,2) AS nb_ecoute FROM morceaux ;
--   combien de morceaux contient la playlist n°1.
SELECT COUNT(*) AS nb FROM morceaux WHERE playlist_id=1;



-- **Niveau 5 — Regrouper :**

-- connaître le nombre de morceaux par genre.
SELECT genre , COUNT(*) AS nb FROM morceaux GROUP BY genre;

-- connaître les écoutes par artiste, du plus au moins
 SELECT artiste , SUM(nombre_ecoute) AS ecoute_totale FROM morceaux GROUP BY artiste ORDER BY ecoute_totale DESC;

-- voir les genres qui ont au moins 3 morceaux.
SELECT genre , COUNT(*) AS nb FROM morceaux GROUP BY genre HAVING nb>=3;

-- connaître le nombre de morceaux de chaque playlist

-- **Niveau 5 — Regrouper :**

-- connaître le nombre de morceaux par genre.
SELECT genre , COUNT(*) AS nb FROM morceaux GROUP BY genre;

-- connaître les écoutes par artiste, du plus au moins
 SELECT artiste , SUM(nombre_ecoute) AS ecoute_totale FROM morceaux GROUP BY artiste ORDER BY ecoute_totale DESC;

-- voir les genres qui ont au moins 3 morceaux.
SELECT genre , COUNT(*) AS nb FROM morceaux GROUP BY genre HAVING nb>=3;

-- connaître le nombre de morceaux de chaque playlist

SELECT playlist_id , COUNT(*) AS morceau_totale FROM morceaux GROUP BY playlist_id ;

-- voir les playlists d'au moins 5 morceaux.
SELECT playlist_id , COUNT(*) AS morceau_totale FROM morceaux GROUP BY playlist_id HAVING morceau_totale>=5;SELECT playlist_id , COUNT(*) AS morceau_totale FROM morceaux GROUP BY playlist_id ;

-- voir les playlists d'au moins 5 morceaux.
SELECT playlist_id , COUNT(*) AS morceau_totale FROM morceaux GROUP BY playlist_id HAVING morceau_totale>=5;