-- voir pour chaque playlist son nom, le pseudo de son createur, et les titres des morceaux
--  qu'elle contient, tries par nom de playlist puis par position dans la playlist.

SELECT
    playlists.nom,
    utilisateurs.user_name,
    morceaux.titre
FROM playlists
JOIN utilisateurs
    ON playlists.utilisateur_id = utilisateurs.id
JOIN playlist_morceaux
    ON playlists.id = playlist_morceaux.playlist_id
JOIN morceaux
    ON playlist_morceaux.morceau_id = morceaux.id
ORDER BY playlists.nom, playlist_morceaux.position;


-- je veux voir tous les morceaux du catalogue avec le nombre de playlists 
-- dans lesquelles ils apparaissent (y compris 0 s'ils ne sont dans aucune playlist).

SELECT morceaux.titre , COUNT(playlists.nom) AS total
FROM morceaux
LEFT JOIN playlist_morceaux 
ON  playlist_morceaux.morceau_id = morceaux.id
JOIN playlists
ON playlists.id=playlist_morceaux.playlist_id
GROUP BY morceaux.titre;

 
-- je veux voir les morceaux qui sont presents dans au moins 3 playlists differentes.

SELECT morceaux.titre , COUNT(playlists.nom) AS total_playlist
FROM morceaux
JOIN playlist_morceaux 
ON  playlist_morceaux.morceau_id = morceaux.id
JOIN playlists
ON playlists.id=playlist_morceaux.playlist_id
GROUP BY morceaux.titre
HAVING total_playlist>=3;

--  je veux voir le pseudo de chaque utilisateur, le nombre de playlists qu'il a creees,
--   et le total cumule des ecoutes de tous les morceaux presents dans ses playlists.

SELECT utilisateurs.user_name , COUNT(playlists.nom) AS totale, SUM(morceaux.ecoutes) AS totale_ecoute
FROM utilisateurs
JOIN playlists
ON playlists.utilisateur_id= utilisateurs.id 
JOIN playlist_morceaux
ON playlist_morceaux.playlist_id = playlists.id
JOIN morceaux 
ON playlist_morceaux.morceau_id = morceaux.id
GROUP BY utilisateurs.user_name;

-- veux voir le pseudo et le pays des utilisateurs qui ont cree
-- au moins 2 playlists publiques (status = TRUE) avec le mood 'chill' ou 'study'.

SELECT utilisateurs.user_name, utilisateurs.pays ,COUNT(playlists.nom) AS total_playlists
FROM utilisateurs
JOIN playlists 
ON playlists.utilisateur_id=utilisateurs.id AND playlists.is_public=TRUE AND playlists.mood IN('chill', 'study')
GROUP BY utilisateurs.user_name
HAVING COUNT(playlists.nom)>=2;

-- je veux voir le nom de chaque playlist, le pseudo de son createur, 
-- le nombre de genres musicaux differents qu'elle contient, et sa duree totale en minutes arrondies.

SELECT playlists.nom, utilisateurs.user_name , COUNT(morceaux.genre) AS genres_musicaux , SUM(morceaux.duree) AS duree_totale
FROM playlists
JOIN utilisateurs ON utilisateurs.id = playlists.utilisateur_id
JOIN playlist_morceaux ON playlist_morceaux.playlist_id = playlists.id
JOIN morceaux ON morceaux.id = playlist_morceaux.morceau_id
GROUP BY playlists.nom, utilisateurs.user_name;