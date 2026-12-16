-- execute container 

docker exec -it houssam_container psql -U postgres   

-- use yalla_eats Database

\c yalla_eats;

CREATE TYPE type_cuisine_enum AS ENUM ('marocaine','italienne','street_food','healthy','dessert');


CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    pseudo_gerant VARCHAR(50) NOT NULL,
    type_cuisine type_cuisine_enum NOT NULL,
    ouvert BOOLEAN DEFAULT TRUE,
    date_inscription DATE DEFAULT CURRENT_DATE
);

CREATE TABLE plats (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    categorie VARCHAR(50) NOT NULL,
    prix INT NOT NULL CHECK (prix > 0),
    temps_preparation INT NOT NULL CHECK (temps_preparation > 0),
    calories INT,
    nombre_commandes INT DEFAULT 0 CHECK (nombre_commandes >= 0),
    date_ajout DATE DEFAULT CURRENT_DATE,
    restaurant_id INT NOT NULL,

    CONSTRAINT fk_restaurant
        FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(id)
);


