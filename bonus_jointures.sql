-- Bonus— bonus_jointures.sql

-- voir les morceaux avec le nom et le mood de leur playlist.
SELECT playlists.name, playlists.mood, morceaux.title FROM playlists
JOIN morceaux
ON playlists.id = morceaux.playlist_id;

-- connaître la durée totale de chaque playlist, avec son nom.
SELECT playlists.name , SUM(morceaux.duree) AS duree_totale 
FROM playlists 
JOIN morceaux 
ON playlists.id = morceaux.playlist_id 
GROUP BY playlists.name ;

-- voir les playlists vides.

SELECT playlists.name ,COUNT(morceaux.id) AS total 
FROM playlists
LEFT JOIN morceaux
ON playlists.id = morceaux.playlist_id 
GROUP BY playlists.id, playlists.name
HAVING COUNT(morceaux.id)=0;


-- connaître le nombre de morceaux par mood.
SELECT playlists.mood , COUNT(morceaux.title) AS total 
FROM playlists
INNER JOIN morceaux 
ON playlists.id =morceaux.playlist_id 
GROUP BY playlists.mood;