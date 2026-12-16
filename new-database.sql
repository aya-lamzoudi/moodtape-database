DROP DATABASE IF EXISTS moodbase;

CREATE DATABASE moodbase;

USE moodbase;

-- ###########################schemaa

-- 1. Table utilisateurs ()
CREATE TABLE utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    pays VARCHAR(50) DEFAULT 'maroc',
    date_inscription DATE DEFAULT(CURRENT_DATE)
);

-- 2. Table playlist (1:N m3a utilisateurs)
CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    mood ENUM(
        'study',
        'gym',
        'chill',
        'road_trip',
        'party'
    ),
    is_public BOOLEAN DEFAULT TRUE,
    date_creation DATE DEFAULT(CURRENT_DATE),
    utilisateur_id INT NOT NULL,
    CONSTRAINT fk_playlist_user 
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs (id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 3. Table morceaux (catalogue indépendant)
CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    artiste VARCHAR(100) NOT NULL,
    genre ENUM(
        'Rap',
        'Pop',
        'Rai',
        'Gnaoua',
        'Chaabi',
        'Electro',
        'Lo-fi',
        'R&B'
    ) NOT NULL,
    duree INT NOT NULL CHECK (duree > 0),
    annee_sortie DATE,
    date_ajout DATE DEFAULT(CURRENT_DATE),
    ecoutes INT NOT NULL DEFAULT 0 CHECK (ecoutes >= 0),
    playlist_id INT NOT NULL
);

-- 4. Table pivot playlist_morceaux (relation N:N)
CREATE TABLE playlist_morceaux (
    playlist_id INT NOT NULL,
    morceau_id INT NOT NULL,
    position INT DEFAULT 1,
    date_ajout DATE DEFAULT(CURRENT_DATE),
    PRIMARY KEY (playlist_id, morceau_id),
    CONSTRAINT fk_pm_playlist FOREIGN KEY (playlist_id) REFERENCES playlists (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_pm_morceau FOREIGN KEY (morceau_id) REFERENCES morceaux (id) ON DELETE CASCADE ON UPDATE CASCADE
);


-- ==========================================
-- MOODBASE - INSERTION DES DONNEES
-- ==========================================

USE moodbase;

-- ==========================================
-- 1. UTILISATEURS
-- ==========================================

INSERT INTO utilisateurs (id, user_name, email, pays, date_inscription)
VALUES
(1, 'aya_dev', 'aya@moodbase.ma', 'Maroc', '2026-01-10'),
(2, 'youssef_dev', 'youssef@moodbase.ma', 'Maroc', '2026-02-15'),
(3, 'salma_music', 'salma@gmail.com', 'France', '2026-03-01'),
(4, 'nadia_chill', 'nadia@moodbase.ma', 'Maroc', '2026-04-20'),
(5, 'mehdi_silent', 'mehdi@gmail.com', 'Canada', '2026-05-05');

-- ==========================================
-- 2. PLAYLISTS
-- ==========================================

INSERT INTO playlists (id, nom, mood, is_public, date_creation, utilisateur_id)
VALUES
(1, 'Late Night Coding', 'study', TRUE, '2026-06-01', 1),
(2, 'Casa Gym Beast', 'gym', TRUE, '2026-06-05', 1),
(3, 'Sunset Corniche', 'chill', TRUE, '2026-06-10', 2),
(4, 'Focus Mode Pro', 'study', TRUE, '2026-06-12', 2),
(5, 'Autoroute Casa-Marrakech', 'road_trip', TRUE, '2026-06-15', 3),
(6, 'Secret Rooftop', 'party', FALSE, '2026-06-18', 3),
(7, 'Sahara Gnaoua Vibes', 'chill', TRUE, '2026-06-20', 4),
(8, 'Empty Future Mix', 'party', TRUE, '2026-06-25', 1);

-- ==========================================
-- 3. MORCEAUX
-- ==========================================

INSERT INTO morceaux (titre, artiste, genre, duree, annee_sortie, date_ajout, playlist_id)
VALUES
('Midnight Commit', 'Kaito Beats', 'Lo-fi', 145, '2024-03-15', '2026-07-10', 1),
('Syntax Error', 'Kaito Beats', 'Lo-fi', 162, '2024-03-15', '2026-07-12', 1),
('Coffee & Loops', 'Nora Wave', 'Lo-fi', 180, '2025-01-20', '2026-07-18', 1),
('Terminal Flow', 'Nora Wave', 'Lo-fi', 154, '2025-06-10', '2026-08-02', 1),
('Dark Mode', 'Zed K', 'Rap', 210, '2023-11-05', '2026-08-14', 2),
('No Mercy', 'Zed K', 'Rap', 195, '2024-05-12', '2026-08-19', 2),
('Iron Pulse', 'Vortex DJ', 'Electro', 240, '2025-02-28', '2026-08-25', 2),
('Heavy Reps', 'Vortex DJ', 'Electro', 225, '2025-07-01', '2026-09-03', 2),
('Cardio Rush', 'Rami X', 'Rap', 188, '2024-09-14', '2026-09-09', 2),
('Ocean Breeze', 'Lina Sol', 'Pop', 205, '2023-07-22', '2026-09-15', 3),
('Velvet Sky', 'Lina Sol', 'R&B', 218, '2024-04-18', '2026-09-21', 3),
('Slow Motion', 'Sami Soul', 'R&B', 232, '2025-03-30', '2026-10-01', 3),
('Moonlight Echo', 'Sami Soul', 'R&B', 198, '2025-08-11', '2026-10-07', 3),
('Sahara Wind', 'Tariq Gnawi', 'Gnaoua', 275, '2022-10-05', '2026-10-14', 4),
('Desert Caravan', 'Tariq Gnawi', 'Gnaoua', 290, '2023-12-19', '2026-10-20', 4),
('Oran Nights', 'Cheb Rayan', 'Rai', 245, '2024-06-08', '2026-10-28', 4),
('Route 66 Maghreb', 'Cheb Rayan', 'Rai', 230, '2025-04-25', '2026-11-02', 4),
('Horizon Bleu', 'Mina Star', 'Pop', 192, '2024-08-17', '2026-11-08', 4),
('Sunset Drive', 'Mina Star', 'Pop', 214, '2025-05-03', '2026-11-15', 4),
('Deep Focus', 'Kaito Beats', 'Lo-fi', 170, '2026-01-12', '2026-11-22', 1);

-- ==========================================
-- 4. PLAYLIST_MORCEAUX (TABLE PIVOT)
-- ==========================================

INSERT INTO playlist_morceaux (playlist_id, morceau_id, position, date_ajout)
VALUES
(1, 7, 1, '2026-06-01'),
(1, 8, 2, '2026-06-01'),
(1, 6, 3, '2026-06-02'),
(1, 1, 4, '2026-06-03'),

(2, 1, 1, '2026-06-05'),
(2, 2, 2, '2026-06-05'),
(2, 3, 3, '2026-06-06'),
(2, 9, 4, '2026-06-07'),

(3, 4, 1, '2026-06-10'),
(3, 11, 2, '2026-06-10'),
(3, 7, 3, '2026-06-11'),

(4, 7, 1, '2026-06-12'),
(4, 8, 2, '2026-06-12'),
(4, 4, 3, '2026-06-13'),

(5, 1, 1, '2026-06-15'),
(5, 5, 2, '2026-06-15'),
(5, 9, 3, '2026-06-16'),
(5, 10, 4, '2026-06-16'),
(5, 11, 5, '2026-06-17'),

(6, 1, 1, '2026-06-18'),
(6, 6, 2, '2026-06-18'),
(6, 9, 3, '2026-06-19'),

(7, 4, 1, '2026-06-20'),
(7, 5, 2, '2026-06-21');


