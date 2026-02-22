-- =========================================
-- Drop and Create Database
-- =========================================
DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;
\c universe;

-- =========================================
-- GALAXY TABLE
-- =========================================
CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  description TEXT NOT NULL,
  galaxy_type VARCHAR(30) NOT NULL,
  distance_from_earth NUMERIC,
  age_in_millions_of_years INT,
  has_life BOOLEAN NOT NULL
);

-- =========================================
-- STAR TABLE
-- =========================================
CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  description TEXT NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  mass NUMERIC,
  age_in_millions_of_years INT,
  is_spherical BOOLEAN NOT NULL
);

-- =========================================
-- PLANET TABLE
-- =========================================
CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  description TEXT NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id),
  diameter INT,
  age_in_millions_of_years INT,
  has_life BOOLEAN NOT NULL
);

-- =========================================
-- MOON TABLE
-- =========================================
CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  description TEXT NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  diameter INT,
  age_in_millions_of_years INT,
  is_spherical BOOLEAN NOT NULL
);

-- =========================================
-- ASTEROID TABLE (5th table requirement)
-- =========================================
CREATE TABLE asteroid (
  asteroid_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  description TEXT NOT NULL,
  diameter INT,
  is_spherical BOOLEAN NOT NULL
);

-- =========================================
-- INSERT GALAXIES (6 required)
-- =========================================
INSERT INTO galaxy (name, description, galaxy_type, distance_from_earth, age_in_millions_of_years, has_life)
VALUES
('Milky Way', 'Our home galaxy', 'Spiral', 0, 13600, TRUE),
('Andromeda', 'Nearest major galaxy', 'Spiral', 2537000, 10000, FALSE),
('Triangulum', 'Small spiral galaxy', 'Spiral', 3000000, 12000, FALSE),
('Sombrero', 'Bright nucleus galaxy', 'Elliptical', 29000000, 12000, FALSE),
('Whirlpool', 'Interacting grand-design galaxy', 'Spiral', 23000000, 13000, FALSE),
('Messier 81', 'Large spiral galaxy', 'Spiral', 12000000, 14000, FALSE);

-- =========================================
-- INSERT STARS (6 required)
-- =========================================
INSERT INTO star (name, description, galaxy_id, mass, age_in_millions_of_years, is_spherical)
VALUES
('Sun', 'Star of the Solar System', 1, 1.0, 4600, TRUE),
('Sirius', 'Brightest star in the night sky', 1, 2.0, 242, TRUE),
('Proxima Centauri', 'Closest known star to the Sun', 1, 0.123, 4500, TRUE),
('Rigel', 'Blue supergiant star', 2, 21.0, 8000, TRUE),
('Betelgeuse', 'Red supergiant star', 3, 20.0, 10000, TRUE),
('Alpha Centauri A', 'Part of Alpha Centauri system', 1, 1.1, 5000, TRUE);

-- =========================================
-- INSERT PLANETS (12 required)
-- =========================================
INSERT INTO planet (name, description, star_id, diameter, age_in_millions_of_years, has_life)
VALUES
('Mercury', 'Closest planet to the Sun', 1, 4879, 4500, FALSE),
('Venus', 'Second planet from the Sun', 1, 12104, 4500, FALSE),
('Earth', 'Our home planet', 1, 12742, 4500, TRUE),
('Mars', 'The red planet', 1, 6779, 4500, FALSE),
('Jupiter', 'Largest planet in the Solar System', 1, 139820, 4500, FALSE),
('Saturn', 'Planet with prominent ring system', 1, 116460, 4500, FALSE),
('Uranus', 'Ice giant planet', 1, 50724, 4500, FALSE),
('Neptune', 'Farthest known planet from the Sun', 1, 49244, 4500, FALSE),
('Proxima b', 'Exoplanet orbiting Proxima Centauri', 3, 13000, 4800, FALSE),
('Rigel b', 'Hypothetical planet orbiting Rigel', 4, 15000, 3000, FALSE),
('Betelgeuse b', 'Hypothetical planet orbiting Betelgeuse', 5, 20000, 5000, FALSE),
('Alpha Centauri Bb', 'Exoplanet candidate', 6, 11000, 6000, FALSE);

-- =========================================
-- INSERT MOONS (20 required)
-- =========================================
INSERT INTO moon (name, description, planet_id, diameter, age_in_millions_of_years, is_spherical)
VALUES
('Moon', 'Earth natural satellite', 3, 3474, 4500, TRUE),
('Phobos', 'Moon of Mars', 4, 22, 4500, FALSE),
('Deimos', 'Second moon of Mars', 4, 12, 4500, FALSE),
('Io', 'Volcanic moon of Jupiter', 5, 3643, 4500, TRUE),
('Europa', 'Icy moon of Jupiter', 5, 3122, 4500, TRUE),
('Ganymede', 'Largest moon of Jupiter', 5, 5262, 4500, TRUE),
('Callisto', 'Outer moon of Jupiter', 5, 4820, 4500, TRUE),
('Titan', 'Largest moon of Saturn', 6, 5150, 4500, TRUE),
('Rhea', 'Moon of Saturn', 6, 1528, 4500, TRUE),
('Iapetus', 'Two-toned moon of Saturn', 6, 1469, 4500, TRUE),
('Dione', 'Moon of Saturn', 6, 1123, 4500, TRUE),
('Tethys', 'Another moon of Saturn', 6, 1060, 4500, TRUE),
('Enceladus', 'Ice-covered moon of Saturn', 6, 504, 4500, TRUE),
('Mimas', 'Small moon of Saturn', 6, 396, 4500, TRUE),
('Miranda', 'Moon of Uranus', 7, 471, 4500, TRUE),
('Ariel', 'Bright moon of Uranus', 7, 1158, 4500, TRUE),
('Umbriel', 'Dark moon of Uranus', 7, 1169, 4500, TRUE),
('Triton', 'Largest moon of Neptune', 8, 2706, 4500, TRUE),
('Nereid', 'Outer moon of Neptune', 8, 340, 4500, FALSE),
('Charon', 'Large moon of Pluto-like planet', 9, 1212, 4500, TRUE);

-- =========================================
-- INSERT ASTEROIDS (Minimum 3 rows required)
-- =========================================
INSERT INTO asteroid (name, description, diameter, is_spherical)
VALUES
('Ceres', 'Largest asteroid in the belt', 946, TRUE),
('Vesta', 'Second-largest asteroid', 525, TRUE),
('Pallas', 'Third-largest asteroid', 512, TRUE);
