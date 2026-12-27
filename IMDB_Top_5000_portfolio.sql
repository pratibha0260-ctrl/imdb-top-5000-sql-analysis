LOAD DATA LOCAL INFILE 'C:/Users/pcm/Downloads/imdb_top_5000.csv'
INTO TABLE imdb_top_5000
CHARACTER SET latin1
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_movies FROM imdb_top_5000;
select *
from imdb_top_5000;
USE portfolio_projects;

DROP TABLE IF EXISTS imdb_cleaned;

CREATE TABLE imdb_cleaned AS
SELECT 
    TRIM(tconst) AS movie_id,
    TRIM(primaryTitle) AS title,
    CAST(NULLIF(TRIM(startYear), '') AS UNSIGNED) AS release_year,
    CAST(NULLIF(TRIM(averageRating), '') AS UNSIGNED) AS movie_rank,
    CAST(NULLIF(TRIM(numVotes), '') AS DECIMAL(3,1)) AS rating,
    CAST(NULLIF(TRIM(runtimeMinutes), '') AS UNSIGNED) AS votes,
    CAST(NULLIF(TRIM(directors), '') AS UNSIGNED) AS runtime_mins,
    TRIM(writers) AS directors,
    TRIM(genres) AS writers,
    TRIM(IMDbLink) AS genres
FROM imdb_top_5000;

-- Verify your clean, aligned table!
SELECT * FROM imdb_cleaned LIMIT 10;
USE portfolio_projects;

DROP TABLE IF EXISTS imdb_cleaned;

CREATE TABLE imdb_cleaned AS
SELECT 
    TRIM(tconst) AS movie_id,
    TRIM(primaryTitle) AS title,
    CAST(NULLIF(TRIM(startYear), '') AS UNSIGNED) AS release_year,
    CAST(NULLIF(TRIM(averageRating), '') AS UNSIGNED) AS movie_rank,
    CAST(NULLIF(TRIM(numVotes), '') AS DECIMAL(3,1)) AS rating,
    CAST(NULLIF(TRIM(runtimeMinutes), '') AS UNSIGNED) AS votes,
    CAST(NULLIF(TRIM(directors), '') AS UNSIGNED) AS runtime_mins,
    TRIM(writers) AS directors,
    TRIM(genres) AS writers,
    TRIM(IMDbLink) AS genres,
    CONCAT('https://imdb.com', TRIM(tconst), '/') AS imdb_url
FROM imdb_top_5000;

-- Q1: Check for duplicate movie IDs and missing values
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT movie_id) AS unique_movies,
    SUM(CASE WHEN release_year IS NULL THEN 1 ELSE 0 END) AS missing_years,
    SUM(CASE WHEN runtime_mins IS NULL THEN 1 ELSE 0 END) AS missing_runtimes,
    SUM(CASE WHEN directors = '' OR directors IS NULL THEN 1 ELSE 0 END) AS missing_directors
FROM imdb_cleaned;

-- Q2: Movie volume, average rating, and runtime by decade
SELECT 
    FLOOR(release_year / 10) * 10 AS decade,
    COUNT(*) AS total_movies,
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(AVG(runtime_mins), 0) AS avg_runtime_mins,
    ROUND(AVG(votes), 0) AS avg_votes
FROM imdb_cleaned
WHERE release_year IS NOT NULL
GROUP BY decade
ORDER BY decade DESC;

-- Q3: Compare ratings and popularity by movie runtime category
SELECT 
    CASE 
        WHEN runtime_mins < 90 THEN 'Short (< 90 mins)'
        WHEN runtime_mins BETWEEN 90 AND 140 THEN 'Standard (90-140 mins)'
        ELSE 'Epic (> 140 mins)'
    END AS runtime_category,
    COUNT(*) AS movie_count,
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(AVG(votes), 0) AS avg_votes
FROM imdb_cleaned
WHERE runtime_mins IS NOT NULL
GROUP BY runtime_category
ORDER BY avg_rating DESC;

SELECT * FROM imdb_cleaned LIMIT 10;

-- Q4: Top 15 directors with at least 5 movies in the Top 5,000
SELECT 
    directors,
    COUNT(*) AS total_movies,
    ROUND(AVG(rating), 2) AS avg_rating,
    SUM(votes) AS total_audience_votes
FROM imdb_cleaned
WHERE directors != ''
GROUP BY directors
HAVING COUNT(*) >= 5
ORDER BY avg_rating DESC, total_audience_votes DESC
LIMIT 15;

-- Q5: Top 3 highest-rated movies from each decade
WITH RankedMovies AS (
    SELECT 
        FLOOR(release_year / 10) * 10 AS decade,
        title,
        release_year,
        rating,
        votes,
        DENSE_RANK() OVER (
            PARTITION BY FLOOR(release_year / 10) * 10 
            ORDER BY rating DESC, votes DESC
        ) AS decade_rank
    FROM imdb_cleaned
    WHERE release_year IS NOT NULL
)
SELECT 
    decade,
    decade_rank,
    title,
    release_year,
    rating,
    votes
FROM RankedMovies
WHERE decade_rank <= 3
ORDER BY decade DESC, decade_rank ASC;