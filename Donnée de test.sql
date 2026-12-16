-- 1. Insertion de 4 Entreprises Clientes
INSERT INTO client (id_client, nom_client, email_contact, tel_contact) VALUES
(1, 'ACME Corp', 'contact@acme.fr', '0140000001'),
(2, 'Nexus Security', 'admin@nexus-sec.fr', '0140000002'),
(3, 'BatiReno', 'it@batireno.fr', '0140000003'),
(4, 'PharmAlliance', 'support@pharmalliance.fr', '0140000004');

-- 2. Insertion de 6 Sites
INSERT INTO site (id_site, nom_site, adresse, code_postal, ville, id_client) VALUES
(1, 'Paris-Siège', '10 Rue de la Paix', '75002', 'Paris', 1),
(2, 'Lyon-Agence', '25 Avenue Jean Jaurès', '69007', 'Lyon', 1),
(3, 'Lille-Entrepôt', '5 Rue du Port', '59000', 'Lille', 2),
(4, 'Marseille-Lab', '40 Boulevard Duguay', '13002', 'Marseille', 3),
(5, 'Nantes-Bureau', '12 Allée Duguay-Trouin', '44000', 'Nantes', 3),
(6, 'Bordeaux-Agence', '8 Cours Intendance', '33000', 'Bordeaux', 4);

-- 3. Insertion de 20 Équipements
-- Note : EQ-20 est inséré mais ne sera rattaché à aucun incident (Cas particulier).
INSERT INTO equipement (id_equipement, nom_equipement, type_equipement, adresse_ip, id_site) VALUES
('EQ-01', 'SRV-WEB-01', 'Serveur Web', '192.168.1.10', 1),
('EQ-02', 'SRV-DB-01', 'Serveur SGBD', '192.168.1.11', 1),
('EQ-03', 'SW-CORE-01', 'Switch Core', '192.168.1.254', 1),
('EQ-04', 'FW-PARIS', 'Pare-feu', '192.168.1.1', 1),
('EQ-05', 'SRV-WEB-02', 'Serveur Web', '192.168.2.10', 2),
('EQ-06', 'NAS-BACKUP-01', 'Stockage NAS', '192.168.2.20', 2),
('EQ-07', 'SW-LYON', 'Switch', '192.168.2.254', 2),
('EQ-08', 'SRV-APP-01', 'Serveur App', '192.168.3.10', 3),
('EQ-09', 'SW-LILLE', 'Switch', '192.168.3.254', 3),
('EQ-10', 'AP-WIFI-01', 'Borne Wifi', '192.168.3.50', 3),
('EQ-11', 'SRV-LAB-01', 'Serveur Calcul', '192.168.4.10', 4),
('EQ-12', 'FW-MARSEILLE', 'Pare-feu', '192.168.4.1', 4),
('EQ-13', 'SW-MARSEILLE', 'Switch', '192.168.4.254', 4),
('EQ-14', 'SRV-ERP-01', 'Serveur ERP', '192.168.5.10', 5),
('EQ-15', 'NAS-NANTES', 'Stockage NAS', '192.168.5.20', 5),
('EQ-16', 'SW-NANTES', 'Switch', '192.168.5.254', 5),
('EQ-17', 'AP-WIFI-02', 'Borne Wifi', '192.168.5.50', 5),
('EQ-18', 'SRV-BDX-01', 'Serveur Web', '192.168.6.10', 6),
('EQ-19', 'FW-BORDEAUX', 'Pare-feu', '192.168.6.1', 6),
('EQ-20', 'SRV-TEST-20', 'Serveur Test', '192.168.6.99', 6);

-- 4. Insertion de 8 Vulnérabilités dans le Catalogue
INSERT INTO vulnerabilite (ref_vulnerabilite, intitule, description, niveau_criticite) VALUES
('CVE-2024-0001', 'OpenSSL Buffer Overflow', 'Dépassement de tampon dans la bibliothèque OpenSSL.', 'Critique'),
('CVE-2024-0002', 'Apache HTTPD RCE', 'Exécution de code à distance via module mal configuré.', 'Critique'),
('CVE-2024-0003', 'MySQL Auth Bypass', 'Contournement d authentification sur service MySQL.', 'Élevé'),
('CVE-2024-0004', 'SSH Weak Ciphers', 'Utilisation d algorithmes de chiffrement obsolètes.', 'Moyen'),
('CVE-2024-0005', 'Nginx Directory Traversal', 'Traversée de répertoire autorisant l accès aux fichiers.', 'Élevé'),
('CVE-2024-0006', 'Samba Remote Code Exec', 'Faille critique dans le partage de fichiers Samba.', 'Élevé'),
('CVE-2024-0007', 'SUDO Privilege Escalation', 'Élévation de privilèges locale via la commande sudo.', 'Moyen'),
('CVE-2024-0008', 'TLS 1.0 Enabled', 'Protocole de chiffrement TLS obsolète encore actif.', 'Faible');

-- 5. Insertion de 25 Détections
-- Note : CVE-2024-0001 est détectée sur plusieurs équipements (EQ-01, EQ-02, EQ-05) -> Cas particulier.
INSERT INTO detection (id_equipement, ref_vulnerabilite, date_detection, etat_traitement, date_correction) VALUES
('EQ-01', 'CVE-2024-0001', '2026-01-05 10:00:00', 'Corrigé', '2026-01-10 14:00:00'),
('EQ-02', 'CVE-2024-0001', '2026-01-06 11:30:00', 'En cours', NULL),
('EQ-05', 'CVE-2024-0001', '2026-01-07 09:15:00', 'En cours', NULL),
('EQ-01', 'CVE-2024-0002', '2026-01-10 08:00:00', 'Corrigé', '2026-01-12 16:30:00'),
('EQ-02', 'CVE-2024-0003', '2026-01-12 14:20:00', 'Corrigé', '2026-01-15 11:00:00'),
('EQ-03', 'CVE-2024-0004', '2026-01-15 16:00:00', 'Ignoré', NULL),
('EQ-04', 'CVE-2024-0007', '2026-01-18 10:10:00', 'Corrigé', '2026-01-20 09:00:00'),
('EQ-05', 'CVE-2024-0002', '2026-01-20 13:45:00', 'En cours', NULL),
('EQ-06', 'CVE-2024-0006', '2026-01-22 15:00:00', 'Corrigé', '2026-01-25 10:00:00'),
('EQ-07', 'CVE-2024-0008', '2026-01-25 11:00:00', 'Ignoré', NULL),
('EQ-08', 'CVE-2024-0005', '2026-02-01 09:00:00', 'Corrigé', '2026-02-03 17:00:00'),
('EQ-09', 'CVE-2024-0004', '2026-02-02 10:30:00', 'En cours', NULL),
('EQ-10', 'CVE-2024-0008', '2026-02-04 14:00:00', 'En cours', NULL),
('EQ-11', 'CVE-2024-0002', '2026-02-05 08:30:00', 'Corrigé', '2026-02-08 12:00:00'),
('EQ-12', 'CVE-2024-0007', '2026-02-08 16:15:00', 'Corrigé', '2026-02-10 11:30:00'),
('EQ-13', 'CVE-2024-0004', '2026-02-10 11:00:00', 'En cours', NULL),
('EQ-14', 'CVE-2024-0003', '2026-02-12 13:20:00', 'Corrigé', '2026-02-14 15:00:00'),
('EQ-15', 'CVE-2024-0006', '2026-02-15 09:45:00', 'En cours', NULL),
('EQ-16', 'CVE-2024-0008', '2026-02-18 10:00:00', 'Ignoré', NULL),
('EQ-17', 'CVE-2024-0004', '2026-02-20 14:30:00', 'En cours', NULL),
('EQ-18', 'CVE-2024-0002', '2026-02-22 08:15:00', 'Corrigé', '2026-02-25 16:00:00'),
('EQ-19', 'CVE-2024-0007', '2026-02-24 11:50:00', 'En cours', NULL),
('EQ-01', 'CVE-2024-0003', '2026-03-01 09:00:00', 'En cours', NULL),
('EQ-08', 'CVE-2024-0001', '2026-03-03 15:10:00', 'En cours', NULL),
('EQ-14', 'CVE-2024-0005', '2026-03-05 10:20:00', 'En cours', NULL);

-- 6. Insertion de 12 Incidents
INSERT INTO incident (id_incident, date_declaration, description, gravite, statut) VALUES
(1, '2026-02-01 08:30:00', 'Attaque DDoS détectée sur serveur web principal.', 'Critique', 'Clôturé'),
(2, '2026-02-03 10:15:00', 'Tentative d intrusion brute-force sur SGBD.', 'Élevée', 'Clôturé'),
(3, '2026-02-05 14:00:00', 'Latence anormale et perte de paquets sur switch.', 'Moyenne', 'Clôturé'),
(4, '2026-02-10 09:45:00', 'Infection Ransonware arrêtée par le pare-feu.', 'Critique', 'Clôturé'),
(5, '2026-02-12 11:20:00', 'Accès non autorisé détecté sur NAS de secours.', 'Élevée', 'Clôturé'),
(6, '2026-02-15 16:30:00', 'Dysfonctionnement de la borne Wifi visiteurs.', 'Faible', 'Clôturé'),
(7, '2026-02-20 08:00:00', 'Consommation CPU anormale sur serveur applicatif.', 'Moyenne', 'En cours'),
(8, '2026-02-22 13:10:00', 'Tentative de spoofing IP sur réseau Lille.', 'Élevée', 'En cours'),
(9, '2026-02-25 15:40:00', 'Panne matérielle suspecte sur serveur labo.', 'Moyenne', 'En cours'),
(10, '2026-03-01 10:00:00', 'Erreur de réplication BDD sur serveur ERP.', 'Élevée', 'Ouvert'),
(11, '2026-03-02 11:30:00', 'Alerte certulat SSH sur passerelle Bordeaux.', 'Faible', 'Ouvert'),
(12, '2026-03-04 16:00:00', 'Alerte de sécurité non confirmée sur FW-MARSEILLE.', 'Faible', 'Ouvert');

-- 7. Rapprochement Incidents <-> Équipements
-- Remarque : EQ-20 n'apparaît pas ici (Cas particulier : Équipement sans incident).
INSERT INTO incident_equipement (id_incident, id_equipement) VALUES
(1, 'EQ-01'), (2, 'EQ-02'), (3, 'EQ-03'), (4, 'EQ-04'),
(5, 'EQ-06'), (6, 'EQ-10'), (7, 'EQ-08'), (8, 'EQ-09'),
(9, 'EQ-11'), (10, 'EQ-14'), (11, 'EQ-19'), (12, 'EQ-12');

-- 8. Insertion de 6 Techniciens
INSERT INTO technicien (id_technicien, nom, prenom, specialite) VALUES
(1, 'Dupont', 'Jean', 'Réseau & Pare-feu'),
(2, 'Martin', 'Sophie', 'Systèmes Linux & Cloud'),
(3, 'Bernard', 'Thomas', 'Cybersécurité & SOC'),
(4, 'Petit', 'Lucas', 'Administration BDD'),
(5, 'Robert', 'Julie', 'Infrastructures & Stockage'),
(6, 'Richard', 'Antoine', 'Audit & Vulnérabilités');

-- 9. Insertion de 15 Interventions
-- Remarque : L incident 12 n a aucune intervention rattachée (Cas particulier : Incident sans intervention).
INSERT INTO intervention (id_intervention, date_intervention, compte_rendu, etat_intervention, id_incident) VALUES
(1, '2026-02-01 10:00:00', 'Mitigation DDoS par filtrage d IP et rebalancement.', 'Terminée', 1),
(2, '2026-02-03 11:30:00', 'Blocage IP source et réinitialisation des accès admin.', 'Terminée', 2),
(3, '2026-02-05 15:30:00', 'Remplacement du câble Uplink défectueux.', 'Terminée', 3),
(4, '2026-02-10 10:30:00', 'Mise à jour des règles de filtrage du pare-feu.', 'Terminée', 4),
(5, '2026-02-12 14:00:00', 'Audit des journaux d accès et fermeture du port SMB.', 'Terminée', 5),
(6, '2026-02-15 17:15:00', 'Redémarrage usine et mise à jour firmware borne AP.', 'Terminée', 6),
(7, '2026-02-20 09:30:00', 'Analyse des processus et arrêt du script gourmand.', 'Terminée', 7),
(8, '2026-02-22 14:30:00', 'Configuration de la protection ARP Spoofing sur switch.', 'Terminée', 8),
(9, '2026-02-25 17:00:00', 'Diagnostic matériel en cours avec le constructeur.', 'En cours', 9),
(10, '2026-03-01 11:30:00', 'Vérification de l espace disque et relance des instances.', 'Terminée', 10),
(11, '2026-03-02 14:00:00', 'Renouvellement du certificat TLS expiré.', 'Terminée', 11),
(12, '2026-03-03 09:00:00', 'Seconde passe de contrôle des règles du pare-feu.', 'Terminée', 4),
(13, '2026-03-03 11:00:00', 'Optimisation de la table d indexation BDD.', 'Terminée', 2),
(14, '2026-03-04 10:00:00', 'Planification d une analyse complète de vulnérabilité.', 'Planifiée', 7),
(15, '2026-03-05 14:00:00', 'Inspection physique des baies de brassage Lille.', 'Planifiée', 8);

-- 10. Rapprochement Interventions <-> Techniciens
-- Remarque : L intervention 1 implique 2 techniciens (id_technicien 1 et 3) -> Cas particulier.
INSERT INTO intervention_technicien (id_intervention, id_technicien) VALUES
(1, 1), (1, 3), -- Intervention 1 réalisée par Jean Dupont ET Thomas Bernard
(2, 2), (3, 1), (4, 3), (5, 5), (6, 1),
(7, 2), (8, 1), (9, 5), (10, 4), (11, 3),
(12, 3), (13, 4), (14, 6), (15, 1);

