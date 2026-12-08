-- TP7 : Application MVC en PHP (BiblioMVC)
-- Script de création de la base de données

CREATE DATABASE IF NOT EXISTS biblio_mvc
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE biblio_mvc;

CREATE TABLE IF NOT EXISTS livre (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    auteur VARCHAR(100) NOT NULL,
    annee YEAR NULL,
    cree_le TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO livre (titre, auteur, annee) VALUES
('Le Petit Prince', 'Antoine de Saint-Exupéry', 1943),
('L''Alchimiste', 'Paulo Coelho', 1988),
('Clean Code', 'Robert C. Martin', 2008);
