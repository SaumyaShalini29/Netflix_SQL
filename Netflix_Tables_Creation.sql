-- Netflix Tables Creation Commands
-- MySQL Workbench में copy-paste करके run करें

-- Use the database
USE shows_movies;

-- 1. Titles Table Create करें
CREATE TABLE titles (
    id VARCHAR(50) PRIMARY KEY,
    title VARCHAR(500),
    type VARCHAR(20),
    release_year INT,
    imdb_score DECIMAL(3,1),
    tmdb_score DECIMAL(3,1),
    tmdb_popularity DECIMAL(10,2),
    runtime INT,
    genres TEXT,
    production_countries TEXT,
    age_certification VARCHAR(20),
    seasons INT
);

-- 2. Credits Table Create करें  
CREATE TABLE credits (
    id VARCHAR(50),
    name VARCHAR(200),
    character_name VARCHAR(300),
    role VARCHAR(50),
    INDEX idx_id (id),
    INDEX idx_role (role)
);

-- 3. Tables Created Successfully Check करें
SHOW TABLES;

-- Success message दिखना चाहिए: