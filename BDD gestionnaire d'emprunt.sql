-- Création de la base de données
CREATE DATABASE IF NOT EXISTS gestion_materiel
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE gestion_materiel;

-- 1. Table EMPRUNTEUR
CREATE TABLE emprunteur (
    id_emprunteur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    categorie_personne VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- 2. Table GESTIONNAIRE
CREATE TABLE gestionnaire (
    id_gestionnaire INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 3. Table EMPLACEMENT
CREATE TABLE emplacement (
    id_emplacement INT AUTO_INCREMENT PRIMARY KEY,
    batiment VARCHAR(100) NOT NULL,
    salle VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- 4. Table MATERIEL
CREATE TABLE materiel (
    id_materiel INT AUTO_INCREMENT PRIMARY KEY,
    code_inventaire VARCHAR(50) NOT NULL UNIQUE,
    designation VARCHAR(255) NOT NULL,
    categorie_materiel VARCHAR(100) NOT NULL,
    etat_actuel VARCHAR(50) NOT NULL,
    id_emplacement INT NULL,
    CONSTRAINT fk_materiel_emplacement 
        FOREIGN KEY (id_emplacement) REFERENCES emplacement(id_emplacement) 
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Table EMPRUNT
CREATE TABLE emprunt (
    id_emprunt INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATETIME NOT NULL,
    date_retour_prevue DATETIME NOT NULL,
    date_retour_effective DATETIME NULL,
    lieu_utilisation VARCHAR(255) NULL,
    etat_sortie VARCHAR(50) NOT NULL,
    etat_retour VARCHAR(50) NULL,
    id_emprunteur INT NOT NULL,
    id_materiel INT NOT NULL,
    id_gestionnaire INT NOT NULL,
    CONSTRAINT fk_emprunt_emprunteur 
        FOREIGN KEY (id_emprunteur) REFERENCES emprunteur(id_emprunteur) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_emprunt_materiel 
        FOREIGN KEY (id_materiel) REFERENCES materiel(id_materiel) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_emprunt_gestionnaire 
        FOREIGN KEY (id_gestionnaire) REFERENCES gestionnaire(id_gestionnaire) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO gestionnaire (nom, prenom, email) 
VALUES ('Kouassi', 'Junior', 'juniorkouassi1602@gmail.com');

INSERT INTO gestionnaire (nom, prenom, email) 
VALUES ('Lapie', 'Paul', 'Paul@gmail.com');

INSERT INTO gestionnaire (nom, prenom, email) 
VALUES ('Benjamin', 'Yola', 'yola@gmail.com'),
('Leny', 'Congre', 'Lny@gmail.com'),
('Oumar', 'Oudou', 'oudou@gmail.com');

insert into emplacement (batiment,salle)
value ('Batiment 3', '204'),
('Batiment 2', '239'),
('Batiment 3', '325'),
('Batiment 4', '404'),
('Batiment 1', '29'),
('Batiment 5', '574');



INSERT INTO emprunteur (nom, prenom, email, categorie_personne) VALUES
('Dupont', 'Jean', 'jean.dupont@email.com', 'Étudiant'),
('Martin', 'Sophie', 'sophie.martin@email.com', 'Enseignant'),
('Bernard', 'Lucas', 'lucas.bernard@email.com', 'Chercheur'),
('Petit', 'Camille', 'camille.petit@email.com', 'Étudiant');


INSERT INTO gestionnaire (nom, prenom, email) VALUES
('Moreau', 'Pierre', 'pierre.moreau@admin.com'),
('Lefebvre', 'Julie', 'julie.lefebvre@admin.com');


INSERT INTO materiel (code_inventaire, designation, categorie_materiel, etat_actuel, id_emplacement) VALUES
('INV-2024-001', 'PC Portable Dell XPS 15', 'Informatique', 'Bon état', 1),
('INV-2024-002', 'Vidéoprojecteur Epson', 'Audiovisuel', 'Bon état', 2),
('INV-2024-003', 'Appareil Photo Canon EOS', 'Audiovisuel', 'En maintenance', 3),
('INV-2024-004', 'Tablette iPad Pro', 'Informatique', 'Neuf', 1);

INSERT INTO emprunt 
(date_debut, date_retour_prevue, date_retour_effective, lieu_utilisation, etat_sortie, etat_retour, id_emprunteur, id_materiel, id_gestionnaire) 
VALUES
-- Emprunt 1 : Réalisé et retourné en bon état
(
    '2026-09-01 09:00:00', 
    '2026-09-05 17:00:00', 
    '2026-09-05 16:30:00', 
    'Bâtiment A - Amphi 1', 
    'Bon état', 
    'Bon état', 
    1, -- id_emprunteur (Jean Dupont)
    1, -- id_materiel (PC Dell)
    1  -- id_gestionnaire (Pierre Moreau)
);
INSERT INTO emprunteur (nom, prenom, email,categorie_personne) VALUES
('Yaya', 'Rodriguez', 'yaya@admin.com','etudiant');


INSERT INTO emprunt 
(date_debut, date_retour_prevue, date_retour_effective, lieu_utilisation, etat_sortie, etat_retour, id_emprunteur, id_materiel, id_gestionnaire) 
VALUES
-- 1. Emprunt terminé sans problème
(
    '2026-09-01 08:30:00', 
    '2026-09-03 17:00:00', 
    '2026-09-03 16:45:00', 
    'Amphi A - Campus Principal', 
    'Bon état', 
    'Bon état', 
    1, -- Jean Dupont
    1, -- PC Portable Dell XPS 15
    1  -- Pierre Moreau
),

-- 2. Emprunt en cours (non restitué)
(
    '2026-09-20 09:00:00', 
    '2026-09-28 18:00:00', 
    NULL, 
    'Salle de réunion B2', 
    'Bon état', 
    NULL, 
    2, -- Sophie Martin
    2, -- Vidéoprojecteur Epson
    2  -- Julie Lefebvre
),

-- 3. Emprunt en cours avec du matériel neuf
(
    '2026-09-22 14:00:00', 
    '2026-09-30 12:00:00', 
    NULL, 
    'Laboratoire de recherche', 
    'Neuf', 
    NULL, 
    3, -- Lucas Bernard
    4, -- Tablette iPad Pro
    1  -- Pierre Moreau
),

-- 4. Emprunt rendu avec rayures / dégradation légere
(
    '2026-09-05 10:00:00', 
    '2026-09-10 17:00:00', 
    '2026-09-10 16:15:00', 
    'Tournage extérieur', 
    'Bon état', 
    'Rayures sur écran', 
    4, -- Camille Petit
    3, -- Appareil Photo Canon EOS
    2  -- Julie Lefebvre
),

-- 5. Emprunt en retard (date prévue dépassée, pas encore rendu)
(
    '2026-09-10 09:00:00', 
    '2026-09-15 17:00:00', 
    NULL, 
    'Travail à domicile', 
    'Bon état', 
    NULL, 
    1, -- Jean Dupont
    2, -- Vidéoprojecteur Epson
    1  -- Pierre Moreau
);

SELECT 
    e.id_emprunt,
    -- Informations sur l'emprunteur
    CONCAT(emp.nom, ' ', emp.prenom) AS emprunteur,
    emp.email AS email_emprunteur,
    emp.categorie_personne,
    
    -- Informations sur le matériel
    m.code_inventaire,
    m.designation AS materiel,
    m.categorie_materiel,
    
    -- Emplacement du matériel
    loc.batiment,
    loc.salle,
    
    -- Informations sur l'emprunt
    e.date_debut,
    e.date_retour_prevue,
    e.date_retour_effective,
    e.lieu_utilisation,
    e.etat_sortie,
    e.etat_retour,
    
    -- Informations sur le gestionnaire
    CONCAT(g.nom, ' ', g.prenom) AS gestionnaire

FROM emprunt e
-- Jointure avec l'emprunteur
INNER JOIN emprunteur emp ON e.id_emprunteur = emp.id_emprunteur

-- Jointure avec le matériel
INNER JOIN materiel m ON e.id_materiel = m.id_materiel

-- Jointure avec le gestionnaire
INNER JOIN gestionnaire g ON e.id_gestionnaire = g.id_gestionnaire

-- LEFT JOIN avec l'emplacement (au cas où un matériel n'a pas d'emplacement attribué)
LEFT JOIN emplacement loc ON m.id_emplacement = loc.id_emplacement

ORDER BY e.date_debut DESC;


SELECT 
    emp.id_emprunteur,
    emp.nom,
    emp.prenom,
    emp.email,
    emp.categorie_personne,
    COUNT(e.id_emprunt) AS nombre_emprunts
FROM emprunteur emp
INNER JOIN emprunt e ON emp.id_emprunteur = e.id_emprunteur
WHERE emp.categorie_personne = 'Étudiant' -- Filtre uniquement sur les étudiants
GROUP BY emp.id_emprunteur, emp.nom, emp.prenom, emp.email, emp.categorie_personne
HAVING COUNT(e.id_emprunt) > 1
ORDER BY nombre_emprunts DESC;