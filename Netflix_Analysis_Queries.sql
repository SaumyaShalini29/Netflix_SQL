-- Netflix Analysis Queries Based on Your Data
-- Run these queries one by one

-- 1. TOP MOVIES BY IMDB SCORE
SELECT title, type, imdb_score, release_year
FROM titles 
WHERE type = 'MOVIE' 
AND imdb_score IS NOT NULL
ORDER BY imdb_score DESC 
LIMIT 10;

-- 2. TOP SHOWS BY IMDB SCORE  
SELECT title, type, imdb_score, release_year
FROM titles 
WHERE type = 'SHOW' 
AND imdb_score IS NOT NULL
ORDER BY imdb_score DESC 
LIMIT 10;

-- 3. MOVIES VS SHOWS COUNT
SELECT type, COUNT(*) as count
FROM titles 
GROUP BY type;

-- 4. AVERAGE IMDB SCORES
SELECT type, 
       ROUND(AVG(imdb_score), 2) as avg_imdb_score,
       COUNT(*) as total_titles
FROM titles 
WHERE imdb_score IS NOT NULL
GROUP BY type;

-- 5. RELEASE YEAR ANALYSIS
SELECT release_year, COUNT(*) as titles_count
FROM titles 
WHERE release_year IS NOT NULL
GROUP BY release_year
ORDER BY release_year DESC;

-- 6. HIGH RATED CONTENT (IMDB > 8.0)
SELECT title, type, imdb_score, release_year
FROM titles 
WHERE imdb_score > 8.0
ORDER BY imdb_score DESC;

-- 7. CONTENT BY DECADE
SELECT 
    CONCAT(FLOOR(release_year / 10) * 10, 's') AS decade,
    COUNT(*) AS titles_count
FROM titles 
WHERE release_year IS NOT NULL
GROUP BY FLOOR(release_year / 10)
ORDER BY decade DESC;

-- 8. GENRE ANALYSIS (if genres column available)
SELECT genres, COUNT(*) as count
FROM titles 
WHERE genres IS NOT NULL
GROUP BY genres
ORDER BY count DESC
LIMIT 10;