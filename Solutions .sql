create table netflix (
show_id	VARCHAR(50),
type    VARCHAR(50),
title	VARCHAR(300),
director VARCHAR(550),
casts	VARCHAR(1050),
country	VARCHAR(550),
date_added	VARCHAR(55),
release_year	INT,
rating	VARCHAR(50),
duration	VARCHAR(15),
listed_in	VARCHAR(250),
description VARCHAR(550)
)

select * from netflix


select count (*) 
from netflix


select distinct 
type from netflix


---- 1. Count the number of Movies vs TV Shows ----

select type , count(*) 
from netflix 
group by type


---- 2. Find the most common rating for movies and TV shows -----

WITH RatingCounts AS (
SELECT type,rating,
COUNT(*) AS rating_count
FROM netflix
GROUP BY type, rating),
	
RankedRatings AS (
SELECT
type,rating,rating_count,
RANK() OVER (
PARTITION BY type
ORDER BY rating_count DESC) AS rnk
FROM RatingCounts)

SELECT
type,rating,rating_count
FROM RankedRatings
WHERE rnk = 1


----- 3. List all movies released in a specific year (e.g., 2020)-----

SELECT * FROM NETFLIX
WHERE RELEASE_YEAR = 2020
AND TYPE = 'Movie'

------ 4. Find the top 5 countries with the most content on Netflix---

SELECT
    UNNEST(STRING_TO_ARRAY(country, ',')) AS country_name,
    COUNT(*) AS total_content
FROM netflix
WHERE country IS NOT NULL
GROUP BY country_name
ORDER BY total_content DESC
LIMIT 5

----5. Identify the longest movie----

SELECT * FROM netflix
WHERE type = 'Movie'
AND
duration = (SELECT MAX(duration) FROM netflix)

----6. Find content added in the last 5 years-----

SELECT *
FROM netflix
WHERE (
    CASE
        WHEN date_added LIKE '%-%'
            THEN TO_DATE(date_added, 'DD-Mon-YY')
        ELSE
            TO_DATE(date_added, 'Month DD, YYYY')
    END
) >= CURRENT_DATE - INTERVAL '5 years';



---- 7. Find all the movies/TV shows by director 'Rajiv Chilaka'!-----

SELECT * FROM NETFLIX
WHERE DIRECTOR ILIKE '%Rajiv Chilaka%'

----- 8. List all TV shows with more than 5 seasons----

SELECT *
FROM netflix
WHERE type = 'TV Show'
  AND SPLIT_PART(duration, ' ', 1) ::NUMERIC > 5

----9. Count the number of content items in each genre---

SELECT
    UNNEST(STRING_TO_ARRAY(listed_in, ',')) AS genre,
    COUNT(listed_in) 
FROM netflix
GROUP BY genre

/*10.Find each year and the average numbers of content release in 
India on netflix.return top 5 year with highest avg content release!*/

SELECT
    release_year,
    COUNT(*) AS total_content
FROM netflix
WHERE country ILIKE '%India%'
GROUP BY release_year
ORDER BY total_content DESC
LIMIT 5;

-----11. List all movies that are documentaries-----

SELECT * FROM NETFLIX
WHERE LISTED_IN ILIKE '%documentaries%'

----12. Find all content without a director----

SELECT * FROM NETFLIX 
WHERE DIRECTOR IS NULL



------13. Find how many movies actor 'Salman Khan' appeared in last 10 years!---

SELECT * FROM NETFLIX 
WHERE CASTS ILIKE '%Salman Khan%' 
AND RELEASE_YEAR > EXTRACT (YEAR FROM CURRENT_DATE) - 10

/*14. Find the top 10 actors who have appeared in the 
highest number of movies produced in India.*/

SELECT 
UNNEST (STRING_TO_ARRAY(CASTS, ',')) AS ACTORS,
COUNT(*) AS TOTAL_CONTENT
FROM NETFLIX 
WHERE COUNTRY ILIKE '%India%'
GROUP BY ACTORS
ORDER BY TOTAL_CONTENT DESC
limit 10

/*15.
Categorize the content based on the presence of the keywords'kill' and 'violence' 
in the description field. Label content containing these keywordsas 'Bad' and all 
other content as 'Good'. Count how many items fall into each category.*/

SELECT category,
COUNT(*) AS content_count
FROM (SELECT CASE 
WHEN description ILIKE '%kill%' OR description ILIKE '%violence%' THEN 'Bad'
ELSE 'Good'
END AS category FROM netflix) AS categorized_content
GROUP BY category;






















