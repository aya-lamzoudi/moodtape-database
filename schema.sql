DROP DATABASE IF EXISTS moodtape;

CREATE DATABASE moodtape;

USE moodtape;

-- **creation des tables**
CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    pseudo_createur VARCHAR(100) NOT NULL,
    mood ENUM(
        'study',
        'gym',
        'chill',
        'road_trip',
        'party'
    ) NOT NULL,
    is_public BOOLEAN DEFAULT TRUE,
    date_creation DATE DEFAULT(CURRENT_DATE)
);

CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    artiste VARCHAR(100) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duree INT NOT NULL CHECK (duree > 0),
    annee_sortie INT,
    nombre_ecoute INT DEFAULT 0 CHECK (nombre_ecoute >= 0),
    date_ajoute DATE DEFAULT(CURRENT_DATE),
    playlist_id INT NOT NULL,
    FOREIGN KEY (playlist_id) REFERENCES playlists (id) ON DELETE CASCADE
);