-- Création et sélection de la base de données
DROP DATABASE IF EXISTS securis_db;
CREATE DATABASE securis_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE securis_db;

-- Table : CLIENT
CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom_client VARCHAR(100) NOT NULL UNIQUE,
    email_contact VARCHAR(150) NOT NULL,
    tel_contact VARCHAR(20)
) ENGINE=InnoDB;

-- Table : SITE
CREATE TABLE site (
    id_site INT AUTO_INCREMENT PRIMARY KEY,
    nom_site VARCHAR(100) NOT NULL,
    adresse VARCHAR(255) NOT NULL,
    code_postal VARCHAR(10) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    id_client INT NOT NULL,
    CONSTRAINT fk_site_client FOREIGN KEY (id_client) 
        REFERENCES client(id_client) 
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table : EQUIPEMENT
CREATE TABLE equipement (
    id_equipement VARCHAR(50) PRIMARY KEY,
    nom_equipement VARCHAR(100) NOT NULL,
    type_equipement VARCHAR(50) NOT NULL,
    adresse_ip VARCHAR(45),
    id_site INT NOT NULL,
    CONSTRAINT fk_equipement_site FOREIGN KEY (id_site) 
        REFERENCES site(id_site) 
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table : VULNERABILITE
CREATE TABLE vulnerabilite (
    ref_vulnerabilite VARCHAR(50) PRIMARY KEY,
    intitule VARCHAR(150) NOT NULL,
    description TEXT,
    niveau_criticite ENUM('Faible', 'Moyen', 'Élevé', 'Critique') NOT NULL
) ENGINE=InnoDB;

-- Table : DETECTION (Table d'association Équipement - Vulnérabilité)
CREATE TABLE detection (
    id_equipement VARCHAR(50) NOT NULL,
    ref_vulnerabilite VARCHAR(50) NOT NULL,
    date_detection DATETIME NOT NULL,
    etat_traitement ENUM('En cours', 'Corrélé', 'Corrigé', 'Ignoré') NOT NULL DEFAULT 'En cours',
    date_correction DATETIME NULL,
    PRIMARY KEY (id_equipement, ref_vulnerabilite, date_detection),
    CONSTRAINT fk_detection_equipement FOREIGN KEY (id_equipement) 
        REFERENCES equipement(id_equipement) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_detection_vuln FOREIGN KEY (ref_vulnerabilite) 
        REFERENCES vulnerabilite(ref_vulnerabilite) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_date_correction CHECK (date_correction IS NULL OR date_correction >= date_detection)
) ENGINE=InnoDB;

-- Table : INCIDENT
CREATE TABLE incident (
    id_incident INT AUTO_INCREMENT PRIMARY KEY,
    date_declaration DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    description TEXT NOT NULL,
    gravite ENUM('Faible', 'Moyen', 'Élevé', 'Critique') NOT NULL,
    statut ENUM('Ouvert', 'En cours', 'Résolu', 'Clôturé') NOT NULL DEFAULT 'Ouvert'
) ENGINE=InnoDB;

-- Table : INCIDENT_EQUIPEMENT (Table d'association Incident - Équipement)
CREATE TABLE incident_equipement (
    id_incident INT NOT NULL,
    id_equipement VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_incident, id_equipement),
    CONSTRAINT fk_ie_incident FOREIGN KEY (id_incident) 
        REFERENCES incident(id_incident) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ie_equipement FOREIGN KEY (id_equipement) 
        REFERENCES equipement(id_equipement) 
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table : INTERVENTION
CREATE TABLE intervention (
    id_intervention INT AUTO_INCREMENT PRIMARY KEY,
    date_intervention DATETIME NOT NULL,
    compte_rendu TEXT,
    etat_intervention ENUM('Planifiée', 'En cours', 'Terminée', 'Annulée') NOT NULL DEFAULT 'Planifiée',
    id_incident INT NOT NULL,
    CONSTRAINT fk_intervention_incident FOREIGN KEY (id_incident) 
        REFERENCES incident(id_incident) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table : TECHNICIEN
CREATE TABLE technicien (
    id_technicien INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    specialite VARCHAR(100)
) ENGINE=InnoDB;

-- Table : INTERVENTION_TECHNICIEN (Table d'association Intervention - Technicien)
CREATE TABLE intervention_technicien (
    id_intervention INT NOT NULL,
    id_technicien INT NOT NULL,
    PRIMARY KEY (id_intervention, id_technicien),
    CONSTRAINT fk_it_intervention FOREIGN KEY (id_intervention) 
        REFERENCES intervention(id_intervention) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_it_technicien FOREIGN KEY (id_technicien) 
        REFERENCES technicien(id_technicien) 
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;