-- SQL Commands for Dataset Import
-- MySQL Workbench में एक-एक command run करें

-- Step 1: Check current directory (optional)
SELECT @@global.secure_file_priv;

-- Step 2: Import titles data
LOAD DATA INFILE 'C:/Users/saumya/Downloads/titles.csv'
INTO TABLE titles
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(id, title, type, release_year, imdb_score, tmdb_score, tmdb_popularity, runtime, genres, production_countries, age_certification, seasons);

-- Step 3: Import credits data  
LOAD DATA INFILE 'C:/Users/saumya/Downloads/credits.csv'
INTO TABLE credits
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(id, name, character_name, role);

-- Step 4: Verify import
SELECT COUNT(*) as titles_count FROM titles;
SELECT COUNT(*) as credits_count FROM credits;

-- Step 5: Sample data check
SELECT * FROM titles LIMIT 5;
SELECT * FROM credits LIMIT 5;