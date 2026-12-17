CREATE DATABASE UNIVERSITE;
USE UNIVERSITE;
CREATE TABLE ETUDIANT (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE PROFESSEUR (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    departement VARCHAR(50) NOT NULL
);
CREATE TABLE COURS (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    credits INT NOT NULL
);
CREATE TABLE ENSEIGNEMENT (
    cours_id INT,
    professeur_id INT,
    annee INT,
    PRIMARY KEY (cours_id, professeur_id),
    FOREIGN KEY (cours_id) REFERENCES COURS(id),
    FOREIGN KEY (professeur_id) REFERENCES PROFESSEUR(id)
);
INSERT INTO ETUDIANT (nom, email) VALUES 
('Alice Martin', 'alice@univ.fr'),
('Bob Dupont', 'bob@univ.fr'),
('Charlie Leroy', 'charlie@univ.fr');
INSERT INTO PROFESSEUR (nom, email, departement) VALUES 
('Prof. Smith', 'smith@univ.fr', 'Informatique'),
('Prof. Jones', 'jones@univ.fr', 'Mathématiques');
INSERT INTO COURS (titre, code, credits) VALUES 
('Bases de Données', 'DB101', 5),
('Algèbre Linéaire', 'MATH201', 4);
CREATE TABLE INSCRIPTION (
    etudiant_id INT,
    cours_id INT,
    note DECIMAL(3,1),
    PRIMARY KEY (etudiant_id, cours_id),
    FOREIGN KEY (etudiant_id) REFERENCES ETUDIANT(id),
    FOREIGN KEY (cours_id) REFERENCES COURS(id)
);
SELECT e.nom, c.titre
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id;
SELECT e.nom, c.titre
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id = i.etudiant_id
LEFT JOIN COURS c ON i.cours_id = c.id;SELECT 
    e.nom AS etudiant,
    c.titre AS cours,
    p.nom AS professeur
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id = i.etudiant_id
JOIN COURS c ON i.cours_id = c.id
JOIN ENSEIGNEMENT ens ON c.id = ens.cours_id
JOIN PROFESSEUR p ON ens.professeur_id = p.id;
SELECT e.nom, c.titre
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id = i.etudiant_id
JOIN COURS c ON i.cours_id = c.id
WHERE c.credits > 4;
CREATE VIEW VUE_ETUDIANT_COURS AS
SELECT 
    e.id,
    e.nom,
    COUNT(i.cours_id) AS nombre_cours
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id = i.etudiant_id
GROUP BY e.id, e.nom;
SELECT * FROM VUE_ETUDIANT_COURS WHERE nombre_cours > 1;
CREATE VIEW VUE_NOTES_MOYENNES AS
SELECT 
    e.nom,
    AVG(i.note) AS moyenne
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id = i.etudiant_id
GROUP BY e.nom;
SELECT nom
FROM ETUDIANT
WHERE id IN (
    SELECT etudiant_id
    FROM INSCRIPTION
    WHERE cours_id = (
        SELECT id
        FROM COURS
        WHERE code = 'DB101'
    )
);
SELECT nom
FROM ETUDIANT
WHERE id NOT IN (
    SELECT etudiant_id
    FROM INSCRIPTION
    WHERE cours_id = (
        SELECT id
        FROM COURS
        WHERE code = 'DB101'
    )
);
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id = i.etudiant_id
JOIN COURS c ON i.cours_id = c.id
WHERE i.note = (
    SELECT MAX(note)
    FROM INSCRIPTION
    WHERE cours_id = c.id
);
SELECT 
    e.nom,
    (SELECT COUNT(*) FROM INSCRIPTION WHERE etudiant_id = e.id) AS nombre_cours
FROM ETUDIANT e;
