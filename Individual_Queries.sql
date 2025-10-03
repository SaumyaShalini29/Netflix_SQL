-- Netflix Data Verification - Run Each Query Separately
-- Copy each query one by one in MySQL Workbench

-- Query 1: Total Records Count
SELECT COUNT(*) FROM titles;

-- Query 2: Movies Count  
SELECT COUNT(*) as total_movies FROM titles WHERE type = 'MOVIE';

-- Query 3: Shows Count
SELECT COUNT(*) as total_shows FROM titles WHERE type = 'SHOW';

-- Query 4: Sample Data
SELECT * FROM titles LIMIT 5;

-- Query 5: Check Data Types
SELECT DISTINCT type FROM titles;

-- Query 6: IMDB Score Range
SELECT MAX(imdb_score) as max_score, MIN(imdb_score) as min_score FROM titles;

-- Instructions:
-- 1. Copy ONE query at a time
-- 2. Paste in MySQL Workbench 
-- 3. Press Ctrl + Enter
-- 4. See result
-- 5. Then copy next query