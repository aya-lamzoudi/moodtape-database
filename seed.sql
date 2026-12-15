-- 'insère au moins 5 playlists

INSERT INTO playlists (name,pseudo_createur ,mood ,is_public ,date_creation)
 VALUES
('Nuit Marocaine', 'ayamusic', 'chill', TRUE, '2026-09-10'),
('Focus Time', 'lhssen', 'study', TRUE, '2026-10-05'),
('Sport Energy', 'youssef', 'gym', TRUE, '2026-11-12'),
('Road Trip Safi', 'salma', 'road_trip', FALSE, '2026-12-01'),
('Party music', 'youcode', 'party', TRUE, '2026-12-10');

-- j'insère au moins 20 morceaux :

INSERT INTO morceaux (title, artiste, genre,duree,annee_sortie,nombre_ecoute,date_ajoute,playlist_id)
VALUES
-- Playlist 1 : Nuit Marocaine
('Lune', 'amine', 'rai', 215, 2022, 120, '2026-09-12', 1),
('le soir', 'rami', 'Lo-fi', 185, 2023, 85, '2026-09-18', 1),
('casa', 'amrani', 'Rap', 240, 2021, 200, '2026-10-02', 1),
('le dernier', 'idrissi', 'Pop', 198, 2024, 60, '2026-10-15', 1),

-- Playlist 2 : Focus Time
('Matin Calme', 'rami', 'Lo-fi', 190, 2023, 45, '2026-10-06', 2),
('libres', 'omar', 'R&B', 225, 2022, 90, '2026-05-20', 2),
('Concentration', 'zahra', 'electro', 205, 2024, 75, '2026-11-03', 2),
('stars', 'amine', 'Pop', 180, 2021, 30, '2026-11-15', 2),

-- Playlist 3 : Sport Energy
('Fort', 'kadi', 'Rap', 210, 2022, 2, '2026-11-13', 3),
('Sans Limites', 'rami', 'electro', 230, 2023, 6, '2026-11-20', 3),
('Force Intérieure', 'naciri', 'rai', 245, 2021, 7, '2026-12-02', 3),
('Dernier Sprint', 'kadi', 'Rap', 195, 2018, 10, '2026-12-08', 3),

-- Playlist 4 : Road Trip Safi
('Route de l Océan', 'naciri', 'chaabi', 260, 2020, 1, '2026-12-02', 4),
('Vent', 'zahra', 'Pop', 220, 2022, 95, '2026-12-04', 4),
('Voyage Sans Fin', 'naciri', 'Gnaoua', 280, 2023, 140, '2026-12-06', 4),
('Sur la Route', 'amrani', 'Rap', 205, 2024, 80, '2026-12-09', 4),

-- Playlist 5 : Party Darija
('Layali Casa', 'zahra', 'chaabi', 235, 2021, 400, '2026-12-11', 5),
('Danse du Maroc', 'naciri', 'Gnaoua', 250, 2022, 350, '2026-12-12', 5),
('Ambiance Safi', 'kadi', 'rai', 215, 2023, 280, '2026-12-13', 5),
('Minuit à Rabat', 'omar', 'R&B', 225, 2026, 190, '2026-12-14', 5);


INSERT INTO morceaux (title, artiste, genre,duree,annee_sortie,nombre_ecoute,date_ajoute,playlist_id)
VALUES

('jamila', 'rami', 'chaabi', 215, 2022, 120, '2026-09-15', 1)