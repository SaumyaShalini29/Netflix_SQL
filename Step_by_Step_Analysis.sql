-- Netflix Analysis - Step by Step Queries
-- हर query को अलग-अलग run करें

-- Step 1: Database use करें
USE shows_movies;

-- Step 2: Total records check करें  
SELECT COUNT(*) as total_records FROM titles;

-- Step 3: Movies count करें
SELECT COUNT(*) as total_movies FROM titles WHERE type = 'MOVIE';

-- Step 4: Shows count करें  
SELECT COUNT(*) as total_shows FROM titles WHERE type = 'SHOW';

-- Step 5: Sample data देखें
SELECT * FROM titles LIMIT 5;

-- Step 6: Data types check करें
SELECT DISTINCT type FROM titles;

-- Step 7: IMDB score range देखें
SELECT MAX(imdb_score) as highest_imdb, MIN(imdb_score) as lowest_imdb FROM titles;

-- Step 8: First analysis - Top movies
SELECT title, type, imdb_score
FROM titles 
WHERE type = 'MOVIE' 
AND imdb_score IS NOT NULL
ORDER BY imdb_score DESC 
LIMIT 10;