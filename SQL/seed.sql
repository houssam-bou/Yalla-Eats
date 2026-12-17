



INSERT INTO restaurants
(nom, pseudo_gerant, type_cuisine, ouvert, date_inscription) VALUES
('pizzeria', 'pizza', 'italienne', TRUE, '2026-12-16'),
('andalib', 'and', 'street_food', FALSE, '2026-12-16'),
('otacos', 'otc', 'healthy', FALSE, '2026-12-16'),
('kfc', 'kentaki', 'street_food', TRUE, '2026-12-16'),
('mcdonalds', 'mcd', 'street_food', TRUE, '2026-12-16');


INSERT INTO plats
(nom, categorie, prix, temps_preparation , calories, nombre_commandes, date_ajout, restaurant_id) VALUES
('twijine', 'Tajine', 40, 15, 500, 0,'2026-12-16', 3),
('couscous_djaj', 'Couscous', 60, 15, 600, 15,'2026-12-16', 3),
('couscous_l7em', 'Couscous', 60, 15, 600, 0,'2026-12-16', 3),
('pastilla_djaj', 'Pastila', 200, 20, 700, 4,'2026-12-16', 3),
('pizza_kefta', 'Pizza', 30, 15, 900, 20,'2026-12-16', 1),
('pizza_royale', 'Pizza', 30, 15, 900, 5,'2026-12-16', 1),
('burger_houssam', 'Burger', 40, 15, 900, 0,'2026-12-16', 5),
('salade_marrocan', 'Salade', 20, 5, 80, 20,'2026-12-16',3),
('coca', 'Boisson', 10, 1, 500, 5,'2026-12-16', 4),
('fanta', 'Boisson', 10, 1, 500, 5,'2026-12-16', 4),
('kentaki', 'Burger', 45, 15, 1000, 10,'2026-12-16', 4),
('hawaii', 'Boisson', 10, 1, 500, 15,'2026-12-16', 4),
('glasse_chocolat', 'Dessert', 10, 5, 850, 5,'2026-12-16', 5),
('glasse_vanilla', 'Dessert', 10, 5, 850, 5,'2026-12-16', 5);

-- UPDATE --
UPDATE plats
SET nombre_commandes = nombre_commandes + 1
WHERE id = 1;

-- DELETE --
DELETE FROM plats
WHERE id = 20;
