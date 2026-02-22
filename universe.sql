-- ===============================================
-- Database: universe
-- This script creates all tables and sample data
-- ===============================================

-- Drop database if it exists
DROP DATABASE IF EXISTS universe;

-- Create the database
CREATE DATABASE universe;

-- Connect to the database
\c universe;

-- ===============================================
-- Table: galaxy
-- ===============================================
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    galaxy_type VARCHAR(30) NOT NULL,
    num_stars INT,
    distance_from_earth NUMERIC,
    has_life BOOLEAN DEFAULT FALSE
);

-- Sample data for galaxy
INSERT INTO galaxy (name, galaxy_type, num_stars, distance_from_earth, has_life)
VALUES 
('Milky Way', 'Spiral', 250000000000, 0, TRUE),
('Andromeda', 'Spiral', 1000000000000, 2537000, FALSE),
('Sombrero', 'Elliptical', 80000000000, 31000000, FALSE),
('Whirlpool', 'Spiral', 100000000000, 23000000, FALSE),
('Triangulum', 'Spiral', 40000000000, 3000000, FALSE),
('Messier 81', 'Spiral', 250000000000, 12000000, FALSE);

-- ===============================================
-- Table: star
-- ===============================================
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    galaxy_id INT REFERENCES galaxy(galaxy_id),
    mass NUMERIC NOT NULL,
    radius NUMERIC,
    is_supernova BOOLEAN DEFAULT FALSE
);

-- Sample data for star
INSERT INTO star (name, galaxy_id, mass, radius, is_supernova)
VALUES
('Sun', 1, 1.0, 696340, FALSE),
('Proxima Centauri', 1, 0.123, 100800, FALSE),
('Sirius', 1, 2.02, 1189640, FALSE),
('Betelgeuse', 1, 11.6, 617100000, TRUE),
('Rigel', 1, 21.0, 78400000, FALSE),
('Vega', 1, 2.135, 2036000, FALSE);

-- ===============================================
-- Table: planet
-- ===============================================
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    star_id INT REFERENCES star(star_id),
    mass NUMERIC NOT NULL,
    radius NUMERIC,
    has_life BOOLEAN DEFAULT FALSE,
    age_in_millions_of_years INT
);

-- Sample data for planet
INSERT INTO planet (name, star_id, mass, radius, has_life, age_in_millions_of_years)
VALUES
('Mercury', 1, 0.055, 2439, FALSE, 4500),
('Venus', 1, 0.815, 6051, FALSE, 4500),
('Earth', 1, 1.0, 6371, TRUE, 4500),
('Mars', 1, 0.107, 3389, FALSE, 4500),
('Jupiter', 1, 317.8, 69911, FALSE, 4500),
('Saturn', 1, 95.2, 58232, FALSE, 4500),
('Uranus', 1, 14.5, 25362, FALSE, 4500),
('Neptune', 1, 17.1, 24622, FALSE, 4500),
('Kepler-22b', 2, 2.4, 12000, FALSE, 6000),
('Proxima b', 2, 1.27, 7000, FALSE, 4500),
('HD 209458 b', 2, 220, 80000, FALSE, 5000),
('Gliese 667 Cc', 2, 4.5, 10000, FALSE, 5500);

-- ===============================================
-- Table: moon
-- ===============================================
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    planet_id INT REFERENCES planet(planet_id),
    radius NUMERIC NOT NULL,
    has_life BOOLEAN DEFAULT FALSE,
    orbit_period_days NUMERIC
);

-- Sample data for moon
INSERT INTO moon (name, planet_id, radius, has_life, orbit_period_days)
VALUES
('Moon', 3, 1737, FALSE, 27.3),
('Phobos', 4, 11.3, FALSE, 0.3),
('Deimos', 4, 6.2, FALSE, 1.3),
('Europa', 5, 1560, FALSE, 3.55),
('Ganymede', 5, 2631, FALSE, 7.15),
('Callisto', 5, 2410, FALSE, 16.69),
('Io', 5, 1821, FALSE, 1.77),
('Titan', 6, 2575, FALSE, 15.95),
('Enceladus', 6, 252, FALSE, 1.37),
('Triton', 8, 1353, FALSE, -5.88),
('Charon', 8, 606, FALSE, 6.4),
('Miranda', 7, 235, FALSE, 1.41),
('Oberon', 7, 761, FALSE, 13.46),
('Umbriel', 7, 584, FALSE, 4.14),
('Titania', 7, 788, FALSE, 8.7),
('Rhea', 6, 764, FALSE, 4.52),
('Dione', 6, 561, FALSE, 2.74),
('Iapetus', 6, 734, FALSE, 79.33),
('Mimas', 6, 198, FALSE, 0.94),
('Hyperion', 6, 135, FALSE, 21.28);

-- ===============================================
-- Table: comet (extra table to reach 5+ tables)
-- ===============================================
CREATE TABLE comet (
    comet_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    tail_length_km NUMERIC,
    orbit_period_years NUMERIC,
    discovered_by VARCHAR(50)
);

-- Sample data for comet
INSERT INTO comet (name, tail_length_km, orbit_period_years, discovered_by)
VALUES
('Halley', 24, 75.3, 'Edmond Halley'),
('Encke', 16, 3.3, 'Pierre Méchain'),
('Hale-Bopp', 40, 253.0, 'Alan Hale & Thomas Bopp'),
('Hyakutake', 25, 70.5, 'Yuji Hyakutake'),
('Tempel 1', 15, 5.5, 'Deep Impact Team');