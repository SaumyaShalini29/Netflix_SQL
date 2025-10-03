-- Netflix Database Tables Creation
-- MySQL Workbench में ये commands run करें

-- 1. Titles Table (Movies और Shows के लिए)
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

-- 2. Credits Table (Actors और Directors के लिए)
CREATE TABLE credits (
    id VARCHAR(50),
    name VARCHAR(200),
    character_name VARCHAR(300),
    role VARCHAR(50),
    INDEX idx_id (id),
    INDEX idx_role (role)
);

-- 3. Tables check करें
SHOW TABLES;

-- 4. Table structure देखें
DESCRIBE titles;
DESCRIBE credits;