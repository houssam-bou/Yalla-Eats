# Yalla-Eats

Yalla-Eats is a small data management project for a meal delivery start-up.  
Instead of searching for a dish directly, users choose a restaurant first, then build an order from its menu (Tajine, Pizza, Street food, Healthy, Dessert, etc.).

This repository contains the PostgreSQL schema, seed data, SQL queries, and a simple Docker setup for running the database locally.

## Project Overview

The goal of this project is to model and manage:

- **Restaurants**: name, manager pseudo, cuisine type, open/closed status, registration date.
- **Dishes (plats)**: name, category, price, preparation time, calories, order count, addition date, and the restaurant they belong to.

A dish belongs to one restaurant, and a restaurant can offer multiple dishes.

## Tech Stack

- **PostgreSQL 16** (database)
- **Docker / Docker Compose** (local environment)
- **pgAdmin 4** (database administration UI)
- **SQL** (schema, seed data, CRUD/query examples)

## Project Structure

```text
.
├── README.md
├── docker-compose.yml
├── SQL/
│   ├── schema.sql      # Database schema (types + tables)
│   ├── seed.sql        # Sample data inserts/updates/deletes
│   ├── queries.sql     # Example SELECT queries
│   └── crud.sql        # CRUD script placeholder
└── Yalla-merise/
    ├── Untitled-Diagram.svg  # MLD diagram
    └── YallaEats.md          # Modeling notes
```

## Data Model

### `restaurants`

| Column | Type / Constraint | Description |
|---|---|---|
| `id` | `SERIAL PRIMARY KEY` | Auto-incremented identifier |
| `nom` | `VARCHAR(50) NOT NULL` | Restaurant name |
| `pseudo_gerant` | `VARCHAR(50) NOT NULL` | Manager pseudo |
| `type_cuisine` | `ENUM('marocaine','italienne','street_food','healthy','dessert') NOT NULL` | Cuisine type |
| `ouvert` | `BOOLEAN DEFAULT TRUE` | Whether the restaurant is open |
| `date_inscription` | `DATE DEFAULT CURRENT_DATE` | Registration date |

### `plats`

| Column | Type / Constraint | Description |
|---|---|---|
| `id` | `SERIAL PRIMARY KEY` | Auto-incremented identifier |
| `nom` | `VARCHAR(50) NOT NULL` | Dish name |
| `categorie` | `VARCHAR(50) NOT NULL` | Category (Tajine, Couscous, Pastilla, Pizza, Burger, Salade, Dessert, Boisson, etc.) |
| `prix` | `INT NOT NULL CHECK (prix > 0)` | Price in DH |
| `temps_preparation` | `INT NOT NULL CHECK (temps_preparation > 0)` | Preparation time in minutes |
| `calories` | `INT` | Calories (optional) |
| `nombre_commandes` | `INT DEFAULT 0 CHECK (nombre_commandes >= 0)` | Number of orders |
| `date_ajout` | `DATE DEFAULT CURRENT_DATE` | Date added |
| `restaurant_id` | `INT NOT NULL REFERENCES restaurants(id)` | Foreign key to `restaurants` |

### Relationship

- One **restaurant** can have many **plats**.
- Each **plat** belongs to exactly one **restaurant** (`restaurant_id`).

## MLD Diagram

![Yalla-Eats MLD](/merise-diagrame/Untitled-Diagram.svg)

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/)

## Installation

Clone the repository:

```bash
git clone https://github.com/houssam-bou/Yalla-Eats
cd Yalla-Eats
```

Start the services:

```bash
docker compose up -d
```

This starts:

- **PostgreSQL** on `localhost:5432` (container: `houssam_container`)
- **pgAdmin** on `http://localhost:5051` (default login: `admin@example.com` / `admin`)

> Default database credentials come from `docker-compose.yml` (`postgres` / `postgres`, default DB: `appdb`) unless overridden with environment variables.

## Database Setup

### 1. Connect to PostgreSQL

```bash
docker exec -it houssam_container psql -U postgres
```

### 2. Create and select the database

```sql
CREATE DATABASE yalla_eats;
\c yalla_eats;
```

### 3. Create the schema

Run the contents of `SQL/schema.sql` (the `CREATE TYPE` and `CREATE TABLE` statements).

You can also execute it from your host machine:

```bash
docker exec -i houssam_container psql -U postgres -d yalla_eats < SQL/schema.sql
```

### 4. Insert sample data

```bash
docker exec -i houssam_container psql -U postgres -d yalla_eats < SQL/seed.sql
```

## Usage

The `SQL/queries.sql` file contains example queries for reading and filtering data.

Run it with:

```bash
docker exec -i houssam_container psql -U postgres -d yalla_eats < SQL/queries.sql
```

### Example queries

Show dish names and prices:

```sql
SELECT nom, prix
FROM plats;
```

Show restaurants by cuisine type:

```sql
SELECT nom, type_cuisine
FROM restaurants;
```

Show dishes in a price range:

```sql
SELECT *
FROM plats
WHERE prix BETWEEN 30 AND 80;
```

Show the 3 cheapest dishes:

```sql
SELECT *
FROM plats
ORDER BY prix ASC
LIMIT 3;
```

## Notes

- `SQL/schema.sql` defines the database structure used by the project.
- `SQL/seed.sql` includes sample inserts and a few update/delete examples.
- `SQL/crud.sql` is currently empty and can be extended with CRUD operations.
- If you use pgAdmin, you can connect it to the `postgres` service using the credentials from `docker-compose.yml`.

## License

This project is licensed under the MIT License. © 2026 Houssam Bounar
