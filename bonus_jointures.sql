-- Bonus— bonus_jointures.sql

-- voir les morceaux avec le nom et le mood de leur playlist.
SELECT playlists.name, playlists.mood, morceaux.title FROM playlists
JOIN morceaux
ON playlists.id = morceaux.playlist_id;

-- connaître la durée totale de chaque playlist, avec son nom.

-- voir les playlists vides.

-- connaître le nombre de morceaux par mood.
SELECT  name , mood, morceaux.title  FROM playlists
RIGHT JOIN morceaux
ON playlists.id = morceaux.playlist_id;