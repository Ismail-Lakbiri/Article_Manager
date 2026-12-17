--CREATE THE DATABASE
CREATE DATABASE IF NOT EXISTS article_manager;

--select that database for usage
USE article_manager;

--create tables
CREATE TABLE IF NOT EXISTS categories(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    descreption VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS article(
    id INT AUTO_INCREMENT PRIMARY KEY,
    reference INT UNIQUE,
    nom VARCHAR(100) NOT NULL,
    descreption VARCHAR(200) NOT NULL,
    prix_unitaire DECIMAL(10, 2) NOT NULL,
    quantite INT NOT NULL,
    date_creation DATE,
    id_categorie INT NOT NULL,
    FOREIGN KEY (id_categorie) REFERENCES categories(id)
);

--add data into the tables
INSERT INTO categories (nom, descreption) 
VALUES
('Smartphones & Tablettes', 'Téléphones intelligents, tablettes tactiles et liseuses numériques.'), 
('Ordinateurs & Périphériques', 'Ordinateurs portables, PC de bureau, moniteurs, claviers et souris.'), 
('Audio & Son', 'Casques sans fil, écouteurs Bluetooth, enceintes portables et barres de son.'), 
('TV & Home Cinéma', 'Téléviseurs 4K/OLED, vidéoprojecteurs et lecteurs multimédias'), 
('Accessoires & Connectique', 'Chargeurs rapides, câbles, batteries externes et adaptateurs.');

INSERT INTO article (reference, nom, descreption, prix_unitaire, quantite, date_creation, id_categorie) 
VALUES
(001, 'Galaxy S24 Ultra', 'Smartphone 6,8" AMOLED, 256 Go, stylet intégré et capteur 200 MP.', 1299.00, 18, '2026-01-12', 1),
(002, 'iPhone 15 Pro', 'Smartphone titane 6,1", puce A17 Pro, 128 Go, triple capteur photo.', 1199.00, 25, '2026-01-15', 1),
(003, 'iPad Air 11"', 'Tablette tactile puce M2, écran Liquid Retina, 128 Go Wi-Fi.', 699.00, 14, '2026-02-03', 1),
(004, 'Redmi Note 13 Pro', 'Smartphone 6,67" 120 Hz, 256 Go, charge rapide 67W.', 349.00, 40, '2026-02-18', 1), 3546
(005, 'MacBook Air 13" M3', 'Ultrabook 13,6", 16 Go RAM, SSD 512 Go, autonomie 18 heures.', 1499.00, 10, '2026-03-01', 2),
(006, 'Dell XPS 15', 'PC portable 15,6" OLED, Intel Core i7, 16 Go RAM, SSD 1 To.', 1850.00, 0, '2026-03-10', 2),
(007, 'Écran LG UltraGear 27"', 'Moniteur gaming QHD IPS 165 Hz, temps de réponse 1 ms.', 329.00, 22, '2026-03-22', 2),
(008, 'Clavier Logitech MX Keys S', 'Clavier sans fil rétroéclairé multi-appareils avec frappe silencieuse.', 119.00, 35, '2026-04-05', 2),
(009, 'Sony WH-1000XM5', 'Casque Bluetooth circum-aural à réduction de bruit active avancée.', 379.00, 0, '2026-04-14', 3),
(010, 'AirPods Pro 2', 'Écouteurs sans fil avec boîtier MagSafe USB-C et audio spatial.', 279.00, 30, '2026-05-02', 3),
(011, 'Enceinte JBL Charge 5', 'Enceinte Bluetooth portable étanche IP67 avec batterie intégrée.', 179.00, 28, '2026-05-19', 3),
(012, 'Barre de son Sonos Beam', 'Barre de son compacte connectée compatible Dolby Atmos.', 499.00, 9, '2026-06-08', 3),
(013, 'TV LG OLED C4 55"', 'Téléviseur 4K OLED 120 Hz, Dolby Vision, HDR10 et WebOS.', 1590.00, 6, '2026-06-25', 4),
(014, 'TV Samsung QLED 65"', 'Téléviseur 4K QLED, processeur Quantum 4K, design ultra-fin.', 1150.00, 8, '2026-07-11', 4),
(015, 'Vidéoprojecteur XGIMI Halo+', 'Projecteur portable Full HD 1080p, autofocus et Android TV intégré.', 799.00, 11, '2026-07-29', 4),
(016, 'Apple TV 4K', 'Boîtier multimédia 128 Go Wi-Fi + Ethernet, HDR10+ et Dolby Atmos.', 189.00, 24, '2026-08-14', 4),
(017, 'Chargeur Anker 65W GaN', 'Chargeur secteur compact 3 ports (2x USB-C, 1x USB-A) charge rapide.', 45.00, 60, '2026-09-01', 5),
(018, 'Batterie Externe 20000mAh', 'Powerbank haute capacité 22,5W avec affichage LED du niveau de charge.', 39.90, 50, '2026-09-18', 5),
(019, 'Câble HDMI 2.1 2m', 'Câble HDMI tressé haute vitesse supportant la 8K@60Hz et 4K@120Hz.', 19.90, 85, '2026-10-04', 5),
(020, 'Hub USB-C 7-en-1', 'Adaptateur multiport avec HDMI 4K, 3x USB 3.0, lecteur SD et PD 100W.', 49.90, 42, '2026-10-20', 5);

--JOINING THE TWO TABLES
SELECT art.id AS id_produit, art.nom AS nom_produits, cat.nom AS nom_categorie FROM article AS art INNER JOIN categories as cat ON art.id_categorie = cat.id;

--START OF CRUD FOR CATEGORIES

--create
INSERT INTO categories (nom, descreption)  VALUES ('Gaming & Consoles', 'Consoles de jeux vidéo, manettes sans fil, casques gaming et accessoires.');

--read
SELECT * FROM categories WHERE id = 2;
SELECT descreption FROM categories WHERE id = 1;

--modifier
UPDATE categories SET descreption = 'very good quality and very cheap price' WHERE id = 1;

--supprimmer
DELETE FROM categories WHERE id NOT IN (SELECT id_categorie FROM article);

--CRUD FOR ARTICLES

--create
INSERT INTO article (reference, nom, descreption, prix_unitaire, quantite, date_creation, id_categorie) 
VALUES 
(012, 'Barre de son Sonos Beam', 'Barre de son compacte connectée compatible Dolby Atmos.', 499.00, 9, '2026-06-08', 3);

--read
SELECT * FROM article WHERE id_categorie = 2;
SELECT descreption FROM article WHERE id_categorie = 2;

--modifier
UPDATE article SET prix_unitaire = 599.99, quantite = 100, id_categorie = 1 WHERE reference = 15;

--supprimer
DELETE FROM article WHERE id = 22;

--Requêtes de consultation des données

--Afficher tous les articles avec le nom de leur catégorie.
SELECT article.nom, categories.nom FROM article INNER JOIN categories ON article.id_categorie = categories.id;

--Afficher les articles appartenant à une catégorie donnée.
SELECT * FROM article WHERE id_categorie = (SELECT id FROM categories WHERE nom = 'Ordinateurs & Périphériques');

--Afficher les articles dont le prix est compris entre 100 et 500 DH.
SELECT * FROM article WHERE prix_unitaire BETWEEN 100 AND 500;

--Afficher les articles en rupture de stock.
SELECT * FROM article WHERE quantite = 0;

--Afficher les articles dont le nom contient un mot-clé donné.
SELECT * FROM article WHERE nom LIKE '%iphone%';

--Afficher les 5 articles les plus chers par ordre décroissant.
SELECT * FROM article ORDER BY prix_unitaire DESC LIMIT 5;

--Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides.
SELECT nom_categorie, COUNT(*) AS product_in_categorie FROM (SELECT art.id AS id_produit, art.id_categorie AS id_categorie_produit, art.nom AS nom_produits, cat.nom AS nom_categorie FROM categories AS cat LEFT JOIN article as art ON art.id_categorie = cat.id) AS joined_table GROUP BY id_categorie_produit;

--Afficher le prix moyen des articles pour chaque catégorie.
SELECT id_categorie, SUM(prix_unitaire) / COUNT(*) AS average_price FROM article GROUP BY id_categorie;
SELECT id_categorie, AVG(prix_unitaire) AS average_price FROM article GROUP BY id_categorie;

--Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).
SELECT id_categorie, SUM(prix_unitaire) * SUM(quantite) AS average_price FROM article GROUP BY id_categorie;

--Afficher les catégories contenant plus de 3 articles.
SELECT nom_categorie, COUNT(*) AS product_in_categorie FROM (SELECT art.id AS id_produit, art.id_categorie AS id_categorie_produit, art.nom AS nom_produits, cat.nom AS nom_categorie FROM article AS art INNER JOIN categories as cat ON art.id_categorie = cat.id) AS joined_table GROUP BY id_categorie_produit HAVING COUNT(product_in_categorie) > 3;