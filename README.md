# Celestial Bodies Database

A relational PostgreSQL database built as part of the [freeCodeCamp Relational Database Certification](https://www.freecodecamp.org/learn/relational-databases-v9/). The database models celestial bodies across the universe—including galaxies, stars, planets, moons, and Solar System objects—using primary keys, foreign key constraints, and data integrity rules.

## Database Schema

The `universe` database consists of five interconnected tables:

### 1. `galaxy`
Stores information about galaxies in the universe.
- `galaxy_id` (`SERIAL`, `PRIMARY KEY`): Unique identifier for each galaxy.
- `name` (`VARCHAR(100)`, `NOT NULL`, `UNIQUE`): Name of the galaxy.
- `galaxy_shape` (`TEXT`): Structural classification (e.g., Spiral, Barred Spiral, Elliptical, Irregular).
- `number_of_star` (`INT`): Estimated star count (in millions).
- `distance_of_galaxy_in_light_years` (`NUMERIC`): Distance from Earth in light-years.

### 2. `star`
Stores stars and links each star to its parent galaxy.
- `star_id` (`INT`, `PRIMARY KEY`): Unique identifier for each star.
- `name` (`VARCHAR(100)`, `NOT NULL`, `UNIQUE`): Name of the star.
- `belongs_to_milkyway` (`BOOLEAN`): Indicates whether the star resides in the Milky Way.
- `distance_of_star_from_earth_in_light_years` (`NUMERIC`): Distance from Earth in light-years.
- `galaxy_id` (`INT`, `NOT NULL`, `FOREIGN KEY`): References `galaxy(galaxy_id)`.

### 3. `planet`
Stores planets and exoplanets orbiting stars.
- `planet_id` (`SERIAL`, `PRIMARY KEY`): Unique identifier for each planet.
- `name` (`VARCHAR(100)`, `NOT NULL`, `UNIQUE`): Name of the planet.
- `number_of_moon` (`INT`): Number of known natural satellites.
- `distance_from_earth` (`NUMERIC`, `NOT NULL`): Distance from Earth in light-years.
- `belongs_to_solar_system` (`BOOLEAN`): Indicates whether the planet belongs to our Solar System.
- `star_id` (`INT`, `NOT NULL`, `FOREIGN KEY`): References `star(star_id)`.

### 4. `moon`
Stores natural satellites orbiting planets.
- `moon_id` (`INT`, `PRIMARY KEY`): Unique identifier for each moon.
- `name` (`VARCHAR(100)`, `NOT NULL`, `UNIQUE`): Name of the moon.
- `distance_from_planet` (`NUMERIC`, `NOT NULL`): Orbital distance from its parent planet in kilometers.
- `size_of_moon_in_km` (`NUMERIC`, `NOT NULL`): Diameter of the moon in kilometers.
- `planet_id` (`INT`, `NOT NULL`, `FOREIGN KEY`): References `planet(planet_id)`.

### 5. `solar_system`
Stores planets specifically belonging to our Solar System (`belongs_to_solar_system = true`) along with their orbital order and ring status.
- `solar_system_id` (`SERIAL`, `PRIMARY KEY`): Unique identifier for each Solar System entry.
- `name` (`VARCHAR(100)`, `NOT NULL`, `UNIQUE`): Name of the Solar System planet.
- `orbital_order` (`INT`, `NOT NULL`): Position in order from the Sun.
- `has_rings` (`BOOLEAN`, `NOT NULL`, `DEFAULT false`): Indicates whether the planet has a planetary ring system.
- `planet_id` (`INT`, `NOT NULL`, `FOREIGN KEY`): References `planet(planet_id)`.

## How to Rebuild the Database

To restore the `universe` database locally using the included `universe.sql` dump file:

```bash
psql -U postgres < universe.sql

To connect and explore the database in psql:
psql --username=freecodecamp --dbname=universe
