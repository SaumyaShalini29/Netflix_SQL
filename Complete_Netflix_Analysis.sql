-- Netflix Shows and Movies SQL Analysis
-- Complete Analysis Queries for MySQL Workbench
-- Database: shows_movies

-- Use the database
USE shows_movies;

-- ===============================================
-- 1. TOP 10 MOVIES BY IMDB SCORE
-- ===============================================
SELECT title, 
       type, 
       imdb_score
FROM titles
WHERE imdb_score >= 8.0
AND type = 'MOVIE'
ORDER BY imdb_score DESC
LIMIT 10;

-- ===============================================
-- 2. TOP 10 SHOWS BY IMDB SCORE  
-- ===============================================
SELECT title, 
       type, 
       imdb_score
FROM titles
WHERE imdb_score >= 8.0
AND type = 'SHOW'
ORDER BY imdb_score DESC
LIMIT 10;

-- ===============================================
-- 3. BOTTOM 10 MOVIES BY IMDB SCORE
-- ===============================================
SELECT title, 
       type, 
       imdb_score
FROM titles
WHERE type = 'MOVIE'
ORDER BY imdb_score ASC
LIMIT 10;

-- ===============================================
-- 4. BOTTOM 10 SHOWS BY IMDB SCORE
-- ===============================================
SELECT title, 
       type, 
       imdb_score
FROM titles
WHERE type = 'SHOW'
ORDER BY imdb_score ASC
LIMIT 10;

-- ===============================================
-- 5. AVERAGE IMDB AND TMDB SCORES FOR SHOWS AND MOVIES
-- ===============================================
SELECT DISTINCT type, 
       ROUND(AVG(imdb_score),2) AS avg_imdb_score,
       ROUND(AVG(tmdb_score),2) as avg_tmdb_score
FROM titles
GROUP BY type;

-- ===============================================
-- 6. COUNT OF MOVIES AND SHOWS IN EACH DECADE
-- ===============================================
SELECT CONCAT(FLOOR(release_year / 10) * 10, 's') AS decade,
       COUNT(*) AS movies_shows_count
FROM titles
WHERE release_year >= 1940
GROUP BY CONCAT(FLOOR(release_year / 10) * 10, 's')
ORDER BY decade;

-- ===============================================
-- 7. AVERAGE IMDB AND TMDB SCORES BY PRODUCTION COUNTRY
-- ===============================================
SELECT DISTINCT production_countries, 
       ROUND(AVG(imdb_score),2) AS avg_imdb_score,
       ROUND(AVG(tmdb_score),2) AS avg_tmdb_score
FROM titles
GROUP BY production_countries
ORDER BY avg_imdb_score DESC;

-- ===============================================
-- 8. AVERAGE SCORES BY AGE CERTIFICATION
-- ===============================================
SELECT DISTINCT age_certification, 
       ROUND(AVG(imdb_score),2) AS avg_imdb_score,
       ROUND(AVG(tmdb_score),2) AS avg_tmdb_score
FROM titles
GROUP BY age_certification
ORDER BY avg_imdb_score DESC;

-- ===============================================
-- 9. TOP 5 MOST COMMON AGE CERTIFICATIONS FOR MOVIES
-- ===============================================
SELECT age_certification, 
       COUNT(*) AS certification_count
FROM titles
WHERE type = 'MOVIE' 
AND age_certification != 'N/A'
GROUP BY age_certification
ORDER BY certification_count DESC
LIMIT 5;

-- ===============================================
-- 10. TOP 20 ACTORS WHO APPEARED THE MOST
-- ===============================================
SELECT DISTINCT name as actor, 
       COUNT(*) AS number_of_appearances 
FROM credits
WHERE role = 'actor'
GROUP BY name
ORDER BY number_of_appearances DESC
LIMIT 20;

-- ===============================================
-- 11. TOP 20 DIRECTORS WHO DIRECTED THE MOST
-- ===============================================
SELECT DISTINCT name as director, 
       COUNT(*) AS number_of_appearances 
FROM credits
WHERE role = 'director'
GROUP BY name
ORDER BY number_of_appearances DESC
LIMIT 20;

-- ===============================================
-- 12. AVERAGE RUNTIME OF MOVIES AND TV SHOWS
-- ===============================================
SELECT 
'Movies' AS content_type,
ROUND(AVG(runtime),2) AS avg_runtime_min
FROM titles
WHERE type = 'MOVIE'
UNION ALL
SELECT 
'Show' AS content_type,
ROUND(AVG(runtime),2) AS avg_runtime_min
FROM titles
WHERE type = 'SHOW';

-- ===============================================
-- 13. MOVIES AND DIRECTORS RELEASED ON OR AFTER 2010
-- ===============================================
SELECT DISTINCT t.title, c.name AS director, 
       release_year
FROM titles AS t
JOIN credits AS c 
ON t.id = c.id
WHERE t.type = 'MOVIE' 
AND t.release_year >= 2010 
AND c.role = 'director'
ORDER BY release_year DESC;

-- ===============================================
-- 14. SHOWS WITH THE MOST SEASONS
-- ===============================================
SELECT title, 
       SUM(seasons) AS total_seasons
FROM titles 
WHERE type = 'SHOW'
GROUP BY title
ORDER BY total_seasons DESC
LIMIT 10;

-- ===============================================
-- 15. GENRES WITH THE MOST MOVIES
-- ===============================================
SELECT genres, 
       COUNT(*) AS title_count
FROM titles 
WHERE type = 'MOVIE'
GROUP BY genres
ORDER BY title_count DESC
LIMIT 10;

-- ===============================================
-- 16. GENRES WITH THE MOST SHOWS
-- ===============================================
SELECT genres, 
       COUNT(*) AS title_count
FROM titles 
WHERE type = 'SHOW'
GROUP BY genres
ORDER BY title_count DESC
LIMIT 10;

-- ===============================================
-- 17. HIGH RATED MOVIES WITH HIGH POPULARITY
-- ===============================================
SELECT t.title, 
       c.name AS director
FROM titles AS t
JOIN credits AS c 
ON t.id = c.id
WHERE t.type = 'MOVIE' 
AND t.imdb_score > 7.5 
AND t.tmdb_popularity > 80 
AND c.role = 'director';

-- ===============================================
-- 18. TOTAL TITLES PER YEAR
-- ===============================================
SELECT release_year, 
       COUNT(*) AS title_count
FROM titles 
GROUP BY release_year
ORDER BY release_year DESC;

-- ===============================================
-- 19. ACTORS IN HIGHLY RATED CONTENT
-- ===============================================
SELECT c.name AS actor, 
       COUNT(*) AS num_highly_rated_titles
FROM credits AS c
JOIN titles AS t 
ON c.id = t.id
WHERE c.role = 'actor'
AND (t.type = 'MOVIE' OR t.type = 'SHOW')
AND t.imdb_score > 8.0
AND t.tmdb_score > 8.0
GROUP BY c.name
ORDER BY num_highly_rated_titles DESC;

-- ===============================================
-- 20. TOP 3 MOST COMMON GENRES
-- ===============================================
SELECT t.genres, 
       COUNT(*) AS genre_count
FROM titles AS t
WHERE t.type = 'MOVIE'
GROUP BY t.genres
ORDER BY genre_count DESC
LIMIT 3;