-- Netflix SQL Analysis - Test Query
-- पहली query run करके देखें कि data properly import हुआ है

-- Top 10 Movies by IMDB Score
SELECT title, 
       type, 
       imdb_score
FROM titles
WHERE imdb_score >= 8.0
AND type = 'MOVIE'
ORDER BY imdb_score DESC
LIMIT 10;

-- अगर कोई result नहीं आया तो यह try करें:
SELECT title, 
       type, 
       imdb_score
FROM titles
WHERE type = 'MOVIE'
ORDER BY imdb_score DESC
LIMIT 10;

-- Data verification queries:
SELECT COUNT(*) as total_movies FROM titles WHERE type = 'MOVIE';
SELECT COUNT(*) as total_shows FROM titles WHERE type = 'SHOW';
SELECT MAX(imdb_score) as highest_imdb, MIN(imdb_score) as lowest_imdb FROM titles;