-- Database Final Project Rami and Abhinav 
-- Topic: Magic The Gathering Inventory Manager



DROP DATABASE IF EXISTS mtg_inventory_db;
CREATE DATABASE mtg_inventory_db;
USE mtg_inventory_db;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS Inventory;
DROP TABLE IF EXISTS CardPrint;
DROP TABLE IF EXISTS Card_Name;
DROP TABLE IF EXISTS Card_Rarity;
DROP TABLE IF EXISTS Card_Condition;
DROP TABLE IF EXISTS Sets;
DROP TABLE IF EXISTS Language;

SET FOREIGN_KEY_CHECKS = 1;




CREATE TABLE Sets (
    set_id INT AUTO_INCREMENT PRIMARY KEY,
    set_code VARCHAR(10) NOT NULL UNIQUE,
    set_name VARCHAR(100) NOT NULL
);


CREATE TABLE Card_Rarity (
    rarity_id INT AUTO_INCREMENT PRIMARY KEY,
    rarity_type VARCHAR(30) NOT NULL UNIQUE
);


CREATE TABLE Card_Name (
    card_name_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE
);


CREATE TABLE Language (
    language_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE
);


CREATE TABLE Card_Condition (
    condition_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL UNIQUE
);


CREATE TABLE CardPrint (
    print_id INT AUTO_INCREMENT PRIMARY KEY,
    card_name_id INT NOT NULL,
    set_id INT NOT NULL,
    rarity_id INT NOT NULL,

    collector_number VARCHAR(20) NOT NULL,
    scryfall_id VARCHAR(36) NOT NULL UNIQUE,
    foil_possible BOOLEAN NOT NULL DEFAULT 0,

    FOREIGN KEY (card_name_id) REFERENCES Card_Name(card_name_id),
    FOREIGN KEY (set_id) REFERENCES Sets(set_id),
    FOREIGN KEY (rarity_id) REFERENCES Card_Rarity(rarity_id)
);

CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    print_id INT NOT NULL,
    language_id INT NOT NULL,
    condition_id INT NOT NULL,

    foil BOOLEAN NOT NULL DEFAULT 0,
    quantity INT NOT NULL DEFAULT 1,

    mana_box_id VARCHAR(50),
    altered BOOLEAN NOT NULL DEFAULT 0,
    misprint BOOLEAN NOT NULL DEFAULT 0,

    purchase_price DECIMAL(10,2),
    purchase_currency VARCHAR(10),

    FOREIGN KEY (print_id) REFERENCES CardPrint(print_id),
    FOREIGN KEY (language_id) REFERENCES Language(language_id),
    FOREIGN KEY (condition_id) REFERENCES Card_Condition(condition_id)
);



INSERT INTO Sets (set_code, set_name) VALUES
('MH2', 'Modern Horizons 2'),
('BRO', 'The Brothers'' War'),
('ONE', 'Phyrexia: All Will Be One');

INSERT INTO Card_Rarity (rarity_type) VALUES
('common'), ('uncommon'), ('rare'), ('mythic');

INSERT INTO Language (code) VALUES
('en'), ('jp'), ('fr');

INSERT INTO Card_Condition (name) VALUES
('near_mint'), ('lightly_played'), ('moderately_played');



INSERT INTO Card_Name (name) VALUES
('Foundry Helix'), ('Aeromoeba'), ('Phantasmal Dreadmaw'),
('Steelfin Whale'), ('Viashino Lashclaw'), ('Tavern Scoundrel'),
('Skophos Reaver'), ('Arcbound Slasher'), ('Battle Plan'),
('Faithless Salvaging'), ('Unholy Heat'), ('Hard Evidence');



INSERT INTO CardPrint (card_name_id, set_id, collector_number, rarity_id, scryfall_id, foil_possible)
VALUES
((SELECT card_name_id FROM Card_Name WHERE name='Foundry Helix'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '196',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '9c54b7c6-f94c-4349-8725-319c54240409', TRUE),

((SELECT card_name_id FROM Card_Name WHERE name='Aeromoeba'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '37',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '2a304f7e-0b9e-4ef6-9ad8-34350839f7d9', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Phantasmal Dreadmaw'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '55',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 'a7f09ddb-0dec-47a7-92d4-efbeaf8cd85c', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Steelfin Whale'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '65',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '7e7ca8b6-d7e0-4af2-a578-bf45a8731c19', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Viashino Lashclaw'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '146',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '3457e346-a5de-4624-b577-f59d4c186537', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Tavern Scoundrel'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '144',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '55082c8a-d792-4cd8-94b1-d80c65804463', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Skophos Reaver'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '140',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '32691e3f-dea9-45ac-96fe-96b34d5116a9', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Arcbound Slasher'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '111',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 'dcafff1a-e220-40ff-8c00-de6037219bc6', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Battle Plan'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '114',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '2bc1e907-0e77-42ee-9eca-eae632020204', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Faithless Salvaging'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '122',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 'c6ed4077-4ed5-48fb-91c9-a9195d652978', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Unholy Heat'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '145',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '2b73d294-6ab1-4051-9b0f-d8e335d37674', FALSE),

((SELECT card_name_id FROM Card_Name WHERE name='Hard Evidence'),
 (SELECT set_id FROM Sets WHERE set_code='MH2'), '46',
 (SELECT rarity_id FROM Card_Rarity WHERE rarity_type='common'),
 '501599d6-1072-4124-b05d-01f96de153f3', TRUE);



INSERT INTO Inventory (print_id, language_id, condition_id, foil, quantity,
                       mana_box_id, altered, misprint, purchase_price, purchase_currency)
VALUES
(1,1,1,FALSE,8,'59701',FALSE,FALSE,0.04,'CAD'),
(2,1,1,FALSE,12,'59465',FALSE,FALSE,0.04,'CAD'),
(3,1,1,FALSE,14,'59730',FALSE,FALSE,0.07,'CAD'),
(4,1,1,FALSE,7,'59638',FALSE,FALSE,0.08,'CAD'),
(5,1,1,FALSE,5,'59492',FALSE,FALSE,0.03,'CAD'),
(6,1,1,FALSE,7,'59560',FALSE,FALSE,0.14,'CAD'),
(7,1,1,FALSE,7,'59486',FALSE,FALSE,0.05,'CAD'),
(8,1,1,FALSE,12,'59834',FALSE,FALSE,0.08,'CAD'),
(9,1,1,FALSE,8,'59470',FALSE,FALSE,0.04,'CAD'),
(10,1,1,FALSE,19,'59796',FALSE,FALSE,0.11,'CAD'),
(11,1,1,FALSE,7,'59468',FALSE,FALSE,0.21,'CAD'),
(12,1,1,TRUE,3,'59553',FALSE,FALSE,0.16,'CAD'),

(12,1,1,FALSE,5,'59553',FALSE,FALSE,0.07,'CAD'),
(9,1,1,FALSE,4,'59471',FALSE,FALSE,0.03,'CAD'),
(5,1,1,FALSE,6,'59490',FALSE,FALSE,0.02,'CAD'),
(6,1,1,FALSE,9,'59561',FALSE,FALSE,0.05,'CAD'),
(10,1,1,FALSE,10,'59795',FALSE,FALSE,0.08,'CAD'),
(11,1,1,FALSE,11,'59467',FALSE,FALSE,0.09,'CAD'),
(3,1,1,FALSE,8,'59731',FALSE,FALSE,0.04,'CAD'),
(4,1,1,FALSE,7,'59639',FALSE,FALSE,0.05,'CAD'),
(1,1,1,TRUE,2,'59702',FALSE,FALSE,0.10,'CAD'),
(7,1,1,FALSE,6,'59487',FALSE,FALSE,0.04,'CAD'),
(8,1,1,FALSE,4,'59835',FALSE,FALSE,0.09,'CAD'),
(9,1,1,FALSE,7,'59472',FALSE,FALSE,0.13,'CAD'),
(2,1,1,FALSE,5,'59466',FALSE,FALSE,0.04,'CAD'),
(5,1,1,FALSE,3,'59493',FALSE,FALSE,0.03,'CAD'),
(4,1,1,FALSE,4,'59640',FALSE,FALSE,0.05,'CAD'),
(10,1,1,FALSE,6,'59797',FALSE,FALSE,0.06,'CAD'),
(11,1,1,FALSE,3,'59469',FALSE,FALSE,0.11,'CAD'),
(12,1,1,TRUE,1,'59554',FALSE,FALSE,0.20,'CAD');




SELECT inventory_id, quantity, quantity + 5 AS new_quantity
FROM Inventory
WHERE inventory_id = 1;

SELECT I.inventory_id, I.altered, TRUE AS new_altered
FROM Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Sets S ON CP.set_id = S.set_id
WHERE S.set_code = 'MH2';


 
SELECT inventory_id
FROM Inventory
WHERE inventory_id = 1;

SELECT inventory_id
FROM Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Card_Name CN ON CP.card_name_id = CN.card_name_id
WHERE CN.name = 'Foundry Helix'
LIMIT 1;





SELECT CN.name AS card_name, S.set_name, CR.rarity_type, I.quantity
FROM Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Card_Name CN ON CP.card_name_id = CN.card_name_id
JOIN Sets S ON CP.set_id = S.set_id
JOIN Card_Rarity CR ON CP.rarity_id = CR.rarity_id;


SELECT S.set_name, SUM(I.quantity) AS total_cards
FROM Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Sets S ON CP.set_id = S.set_id
GROUP BY S.set_name
HAVING SUM(I.quantity) > 20;


SELECT CN.name, I.purchase_price
FROM Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Card_Name CN ON CP.card_name_id = CN.card_name_id
WHERE I.purchase_price > (
    SELECT AVG(purchase_price)
    FROM Inventory
);


SELECT CN.name
FROM Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Card_Name CN ON CP.card_name_id = CN.card_name_id
WHERE I.foil = TRUE
UNION
SELECT CN.name
FROM Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Card_Name CN ON CP.card_name_id = CN.card_name_id
WHERE I.foil = FALSE;

SELECT CR.rarity_type, SUM(I.quantity) AS total_quantity
FROM Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Card_Rarity CR ON CP.rarity_id = CR.rarity_id
GROUP BY CR.rarity_type
ORDER BY total_quantity DESC;




-- Increase quantity of all foils by 2
UPDATE Inventory
SET quantity = quantity + 2
WHERE foil = TRUE;



-- Set condition to 'lightly_played' for all cards whose average purchase price
-- is below the overall average purchase price
UPDATE Inventory
SET condition_id = (
    SELECT condition_id FROM Card_Condition WHERE name = 'lightly_played'
)
WHERE purchase_price < (
    SELECT AVG(purchase_price) FROM Inventory
);



-- Mark all cards from set MH2 as altered = TRUE
UPDATE Inventory I
JOIN CardPrint CP ON I.print_id = CP.print_id
JOIN Sets S ON CP.set_id = S.set_id
SET I.altered = TRUE
WHERE S.set_code = 'MH2';


-- Reduce quantity by 1 for all cards that have the highest quantity in inventory
UPDATE Inventory
SET quantity = quantity - 1
WHERE quantity = (
    SELECT MAX(quantity) FROM Inventory
);




-- Delete all inventory items with quantity = 0
DELETE FROM Inventory
WHERE quantity = 0;


DELETE FROM Inventory
WHERE print_id IN (
    SELECT print_id
    FROM CardPrint CP
    JOIN Sets S ON CP.set_id = S.set_id
    WHERE S.set_code = 'BRO'
);

