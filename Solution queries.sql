-- Netflix Data Analysis using SQL
-- Solutions of 15 business problems


-- Netflix SQL Analysis (15 Business Problems Solutions)

-- 1. Count Movies vs TV Shows
SELECT type, COUNT(*) AS total_show
FROM netflix
GROUP BY 1;

-- 2. Most common rating for Movies & TV Shows
SELECT type, rating AS most_common_rating
FROM (
    SELECT type, rating, COUNT(*),
           RANK() OVER(PARTITION BY type ORDER BY COUNT(*) DESC) AS ranking
    FROM netflix
    GROUP BY 1, 2
) t1
WHERE ranking = 1;

-- 3. Movies released in 2020
SELECT * FROM netflix
WHERE type = 'Movie' AND release_year = 2020;

-- 4. Top 5 countries with most content
SELECT UNNEST(STRING_TO_ARRAY(country, ',')) AS new_country,
       COUNT(show_id) AS total_content
FROM netflix
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

-- 5. Longest movie
SELECT * FROM netflix
WHERE type = 'Movie'
  AND duration = (SELECT MAX(duration) FROM netflix);

-- 6. Content added in the last 5 years
SELECT *
FROM netflix
WHERE TO_DATE(date_added, 'Month DD, YYYY') >= CURRENT_DATE - INTERVAL '5 years';

-- 7. Movies/TV Shows by director 'Rajiv Chilaka'
SELECT *
FROM (
    SELECT *, UNNEST(STRING_TO_ARRAY(director, ',')) AS director_name
    FROM netflix
) d1
WHERE director_name = 'Rajiv Chilaka';

-- 8. TV Shows with more than 5 seasons
SELECT * FROM netflix
WHERE type = 'TV Show'
  AND SPLIT_PART(duration, ' ', 1)::INT > 5;

-- 9. Count content items per genre
SELECT UNNEST(STRING_TO_ARRAY(listed_in, ',')) AS genre,
       COUNT(*) AS total_content
FROM netflix
GROUP BY 1
ORDER BY 2 DESC;

-- 10. Top 5 years for Indian content releases
SELECT country, release_year,
       COUNT(show_id) AS total_release,
       ROUND(
            COUNT(show_id)::numeric /
            (SELECT COUNT(show_id) FROM netflix WHERE country = 'India')::numeric * 100, 2
       ) AS avg_release
FROM netflix
WHERE country = 'India'
GROUP BY 1, 2
ORDER BY 4 DESC
LIMIT 5;

-- 11. Movies that are Documentaries
SELECT * FROM netflix
WHERE type = 'Movie'
  AND listed_in LIKE '%Documentaries%';

-- 12. Content without a director
SELECT * FROM netflix
WHERE director IS NULL;

-- 13. Movies with Salman Khan (last 10 years)
SELECT * FROM netflix
WHERE casts LIKE '%Salman Khan%'
  AND release_year > EXTRACT(YEAR FROM CURRENT_DATE) - 10;

-- 14. Top 10 actors in Indian movies
SELECT UNNEST(STRING_TO_ARRAY(casts, ',')) AS actors,
       COUNT(*)
FROM netflix
WHERE type = 'Movie'
GROUP BY actors
ORDER BY COUNT(*) DESC
LIMIT 10;

-- 15. Categorize content (Kill/Violence = Bad, Else Good)
SELECT category, COUNT(*) AS total_content
FROM (
    SELECT CASE
              WHEN description ILIKE '%kill%' OR description ILIKE '%violence%' THEN 'Bad'
              ELSE 'Good'
           END AS category
    FROM netflix
) categorization
GROUP BY 1;
