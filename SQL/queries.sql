--        LIRE       --


-- Afficher le nom et le prix des plats.
SELECT nom, prix
FROM plats;

-- Afficher les restaurants de type  cuisine.
SELECT nom, typecuisine
FROM restaurants;


--        FILTRER       --

--afficher tout les categorie = dessert--

SELECT *
FROM plats
WHERE categorie = 'Dessert';

--afficher tout les plats du restaurant 4--

SELECT *
FROM plats
WHERE restaurant_id = 4;


-- Afficher les plats nécessitant plus de 45 minutes--

SELECT *
FROM plats
WHERE temps_preparation > 45;


-- Afficher les plats entre 30 et 80 DH.

SELECT *
FROM plats
WHERE prix BETWEEN 30 AND 80;

-- Rechercher les plats contenant "poulet" dans leur nom.

SELECT *
FROM plats
WHERE nom ILIKE '%poulet%';

-- Afficher les Tajines, Couscous et Pastillas en une requête.

SELECT *
FROM plats
WHERE categorie IN ('Tajine', 'Couscous', 'Pastilla');

-- Afficher les restaurants fermés de type healthy.

SELECT *
FROM restaurants
WHERE ouvert = FALSE
AND typecuisine = 'healthy';


--        TRIER ET LIMITER       --

-- Afficher les 3 plats les moins chers.
SELECT *
FROM plats
ORDER BY prix ASC
LIMIT 3;

-- Trier par catégorie, puis par nom.
SELECT *
FROM plats
ORDER BY categorie ASC, nom ASC;

-- Afficher les 10 derniers plats ajoutés.
SELECT *
FROM plats
ORDER BY date_ajout DESC
LIMIT 10;

