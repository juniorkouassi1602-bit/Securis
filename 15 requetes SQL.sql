-- 1. Afficher les équipements d’un site donné, triés par type puis par nom
SELECT id_equipement, nom_equipement, type_equipement, adresse_ip
FROM equipement
WHERE id_site = 1
ORDER BY type_equipement ASC, nom_equipement ASC;

-- 2. Lister les incidents ouverts dont la gravité est élevée ou critique
SELECT id_incident, description, gravite, date_declaration, statut
FROM incident
WHERE statut != 'Clôturé'
  AND gravite IN ('Élevé', 'Élevée', 'Critique');

-- 3. Afficher les détections de vulnérabilités non corrigées depuis une date donnée
SELECT d.id_equipement, e.nom_equipement, d.ref_vulnerabilite, v.intitule, d.date_detection
FROM detection d
JOIN equipement e ON d.id_equipement = e.id_equipement
JOIN vulnerabilite v ON d.ref_vulnerabilite = v.ref_vulnerabilite
WHERE d.etat_traitement != 'Corrigé'
  AND d.date_detection >= '2026-01-01';

-- 4. Afficher chaque équipement avec son site et son entreprise cliente
SELECT e.id_equipement, e.nom_equipement, s.nom_site, c.nom_client
FROM equipement e
JOIN site s ON e.id_site = s.id_site
JOIN client c ON s.id_client = c.id_client;

-- 5. Lister, pour chaque incident, les équipements concernés et leurs sites
SELECT i.id_incident, i.description AS incident_description, e.nom_equipement, s.nom_site
FROM incident i
JOIN incident_equipement ie ON i.id_incident = ie.id_incident
JOIN equipement e ON ie.id_equipement = e.id_equipement
JOIN site s ON e.id_site = s.id_site;

-- 6. Afficher les interventions avec leur incident et les techniciens participants
SELECT inter.id_intervention, i.description AS incident, t.prenom, t.nom AS nom_technicien, inter.date_intervention
FROM intervention inter
JOIN incident i ON inter.id_incident = i.id_incident
JOIN intervention_technicien it ON inter.id_intervention = it.id_intervention
JOIN technicien t ON it.id_technicien = t.id_technicien;

-- 7. Calculer le nombre d’équipements par entreprise, y compris les entreprises sans équipement
SELECT c.id_client, c.nom_client, COUNT(e.id_equipement) AS nombre_equipements
FROM client c
LEFT JOIN site s ON c.id_client = s.id_client
LEFT JOIN equipement e ON s.id_site = e.id_site
GROUP BY c.id_client, c.nom_client;

-- 8. Identifier les entreprises possédant au moins trois équipements présentant chacun au moins deux vulnérabilités critiques non corrigées
SELECT c.id_client, c.nom_client
FROM client c
JOIN site s ON c.id_client = s.id_client
JOIN equipement e ON s.id_site = e.id_site
JOIN (
    SELECT d.id_equipement
    FROM detection d
    JOIN vulnerabilite v ON d.ref_vulnerabilite = v.ref_vulnerabilite
    WHERE v.niveau_criticite = 'Critique' AND d.etat_traitement != 'Corrigé'
    GROUP BY d.id_equipement
    HAVING COUNT(DISTINCT d.ref_vulnerabilite) >= 2
) eq_critiques ON e.id_equipement = eq_critiques.id_equipement
GROUP BY c.id_client, c.nom_client
HAVING COUNT(DISTINCT e.id_equipement) >= 3;

-- 9. Afficher les techniciens ayant participé à des interventions concernant des incidents critiques dans au moins deux entreprises différentes
SELECT t.id_technicien, t.nom, t.prenom
FROM technicien t
JOIN intervention_technicien it ON t.id_technicien = it.id_technicien
JOIN intervention inter ON it.id_intervention = inter.id_intervention
JOIN incident i ON inter.id_incident = i.id_incident
JOIN incident_equipement ie ON i.id_incident = ie.id_incident
JOIN equipement e ON ie.id_equipement = e.id_equipement
JOIN site s ON e.id_site = s.id_site
WHERE i.gravite = 'Critique'
GROUP BY t.id_technicien, t.nom, t.prenom
HAVING COUNT(DISTINCT s.id_client) >= 2;

-- 10. Trouver les équipements présentant une vulnérabilité critique non corrigée et n’étant associés à aucune intervention via leurs incidents
SELECT DISTINCT e.id_equipement, e.nom_equipement
FROM equipement e
JOIN detection d ON e.id_equipement = d.id_equipement
JOIN vulnerabilite v ON d.ref_vulnerabilite = v.ref_vulnerabilite
WHERE v.niveau_criticite = 'Critique' 
  AND d.etat_traitement != 'Corrigé'
  AND e.id_equipement NOT IN (
      SELECT ie.id_equipement
      FROM incident_equipement ie
      JOIN intervention inter ON ie.id_incident = inter.id_incident
  );

-- 11. Calculer le nombre d’incidents par entreprise et par niveau de gravité, en évitant de compter deux fois un incident lié à plusieurs équipements
SELECT c.id_client, c.nom_client, i.gravite, COUNT(DISTINCT i.id_incident) AS nombre_incidents
FROM client c
JOIN site s ON c.id_client = s.id_client
JOIN equipement e ON s.id_site = e.id_site
JOIN incident_equipement ie ON e.id_equipement = ie.id_equipement
JOIN incident i ON ie.id_incident = i.id_incident
GROUP BY c.id_client, c.nom_client, i.gravite;

-- 12. Afficher les entreprises n’ayant enregistré aucun incident durant une période donnée
SELECT c.id_client, c.nom_client
FROM client c
WHERE c.id_client NOT IN (
    SELECT DISTINCT s.id_client
    FROM site s
    JOIN equipement e ON s.id_site = e.id_site
    JOIN incident_equipement ie ON e.id_equipement = ie.id_equipement
    JOIN incident i ON ie.id_incident = i.id_incident
    WHERE i.date_declaration BETWEEN '2026-01-01' AND '2026-03-31'
);

-- 13. Identifier les vulnérabilités présentes sur davantage d’équipements que la moyenne des vulnérabilités effectivement détectées
WITH StatsVulnerabilites AS (
    SELECT ref_vulnerabilite, COUNT(DISTINCT id_equipement) AS nb_equipements
    FROM detection
    GROUP BY ref_vulnerabilite
)
SELECT v.ref_vulnerabilite, v.intitule, sv.nb_equipements
FROM StatsVulnerabilites sv
JOIN vulnerabilite v ON sv.ref_vulnerabilite = v.ref_vulnerabilite
WHERE sv.nb_equipements > (SELECT AVG(nb_equipements) FROM StatsVulnerabilites);

-- 14. Afficher, pour chaque entreprise, le nombre d’incidents et le nombre de techniciens distincts intervenus sur ces incidents
SELECT 
    c.id_client, 
    c.nom_client,
    COUNT(DISTINCT i.id_incident) AS nb_incidents_distincts,
    COUNT(DISTINCT it.id_technicien) AS nb_techniciens_distincts
FROM client c
LEFT JOIN site s ON c.id_client = s.id_client
LEFT JOIN equipement e ON s.id_site = e.id_site
LEFT JOIN incident_equipement ie ON e.id_equipement = ie.id_equipement
LEFT JOIN incident i ON ie.id_incident = i.id_incident
LEFT JOIN intervention inter ON i.id_incident = inter.id_incident
LEFT JOIN intervention_technicien it ON inter.id_intervention = it.id_intervention
GROUP BY c.id_client, c.nom_client;

-- 15. Identifier les équipements affectés par toutes les vulnérabilités critiques d’une liste de références fournie en paramètre
SELECT d.id_equipement, e.nom_equipement
FROM detection d
JOIN equipement e ON d.id_equipement = e.id_equipement
WHERE d.ref_vulnerabilite IN ('CVE-2024-0001', 'CVE-2024-0002')
GROUP BY d.id_equipement, e.nom_equipement
HAVING COUNT(DISTINCT d.ref_vulnerabilite) = 2;