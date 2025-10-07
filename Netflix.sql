DROP TABLE IF EXISTS netflix;
CREATE TABLE netflix
(
	show_id	VARCHAR(5),
	type    VARCHAR(10),
	title	VARCHAR(250),
	director VARCHAR(550),
	casts	VARCHAR(1050),
	country	VARCHAR(550),
	date_added	VARCHAR(55),
	release_year	INT,
	rating	VARCHAR(15),
	duration	VARCHAR(15),
	listed_in	VARCHAR(250),
	description VARCHAR(550)
);
select 
    count(*) as total_content
from netflix;
select * from netflix


-- 15 Business Problems & Solutions

--1. Count the number of Movies vs TV Shows.

SELECT
     type,
	 count(*) as total_content
FROM netflix
group by type



2. Find the most common rating for movies and TV shows.*
select 
     type,
	 rating,
	 count(*),
	 Rank() over(partition by type order by count(*) desc) as ranking
	 --max(rating)
from netflix
group by 1,2
--order by 1,3 desc
select * from netflix

--3. List all movies released in a specific year (e.g., 2020).
SELECT *
FROM netflix
WHERE type = 'Movie'
  AND release_year = 2020;



--4. Find the top 5 countries with the most content on Netflix.
SELECT country, COUNT(*) AS total_content
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;


--5. Identify the longest movie.
SELECT title, duration
FROM netflix
WHERE type = 'Movie'
ORDER BY 
  CAST(SPLIT_PART(duration, ' ', 1) AS INTEGER) DESC
LIMIT 5;


--6. Find content added in the last 5 years.
select * from netflix



--7. Find all the movies/TV shows by director 'Rajiv Chilaka'!
select*from netflix
where director = 'Rajiv Chilaka';


--8. List all TV shows with more than 5 seasons.
SELECT title, duration
FROM netflix
WHERE type = 'TV Show'
  AND CAST(SPLIT_PART(duration, ' ', 1) AS INTEGER) > 5;




--9. Count the number of content items in each genre.

--select*from netflix
SELECT listed_in AS genre, COUNT(*) AS total_content
FROM netflix
GROUP BY listed_in
ORDER BY total_content DESC;



--10.Find each year and the average numbers of content release in India on netflix.
SELECT 
    release_year,
    COUNT(*) AS total_releases,
    ROUND(COUNT(*)::numeric / COUNT(DISTINCT release_year), 2) AS avg_releases
FROM netflix
WHERE country ILIKE '%India%'
GROUP BY release_year
ORDER BY release_year;

--return top 5 year with highest avg content release!
SELECT release_year, COUNT(*) AS total_releases
FROM netflix
WHERE country ILIKE '%India%'
GROUP BY release_year
ORDER BY total_releases DESC
LIMIT 5;

--11. List all movies that are documentaries.

SELECT *
FROM netflix
WHERE type = 'Movie'
  AND listed_in ILIKE '%Documentaries%';


--12. Find all content without a director.

SELECT *
FROM netflix
WHERE director IS NULL OR director = '';



--13. Find how many movies actor 'Salman Khan' appeared in last 10 years!
SELECT *
FROM netflix
WHERE type = 'Movie'
  AND CAST(release_year AS INT) >= EXTRACT(YEAR FROM CURRENT_DATE) - 10
  AND cast ILIKE '%Salman Khan%';




--14. Find the top 10 actors who have appeared in the highest number of movies produced in India.

SELECT TRIM(UNNEST(string_to_array(cast, ','))) AS actor,
       COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
  AND country ILIKE '%India%'
GROUP BY actor
ORDER BY total_movies DESC
LIMIT 10;




--15.Categorize the content based on the presence of the keywords 'kill' and 'violence' in 
--the description field. Label content containing these keywords as 'Bad' and all other 
--content as 'Good'. Count how many items fall into each category.
SELECT 
  TRIM(UNNEST(string_to_array("casts", ','))) AS actor,
  COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
  AND country ILIKE '%India%'
GROUP BY actor
ORDER BY total_movies DESC
LIMIT 10;


