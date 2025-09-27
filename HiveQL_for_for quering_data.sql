--SELECT * FROM films;
--SELECT * FROM reviews;
--SELECT * FROM people;
--SELECT * FROM roles;
-- Find all film name, their release year, and total num_votes
SELECT
    fm.title as film_name,
    fm.release_year,
    SUM(rv.num_votes) as Total_Num_votes
FROM
    films as fm
    INNER JOIN reviews as rv ON fm.id = rv.film_id
GROUP BY
    fm.title,
    fm.release_year
ORDER BY
    SUM(rv.num_votes) DESC;

--Find all film name, join their actor name separate by comma
SELECT
    f.title AS film_name,
    concat_ws (', ', collect_list (p.name)) AS actor_names
FROM
    films f
    JOIN roles r ON f.id = r.film_id
    JOIN people p ON r.person_id = p.id
WHERE
    r.role = 'actor'
GROUP BY
    f.title;

--Find countries that have produced more than 50 films.
SELECT
    country as country,
    COUNT(title) as total_num_film
FROM
    films
GROUP BY
    country
HAVING
    COUNT(title) > 50
ORDER BY
    COUNT(title) ASC;

--Find actors who have appeared in more than 3 films
SELECT
    p.name AS actor_name,
    COUNT(DISTINCT r.film_id) AS total_num_films
FROM
    roles r
    JOIN people p ON r.person_id = p.id
WHERE
    r.role = 'actor'
GROUP BY
    p.name
HAVING
    COUNT(DISTINCT r.film_id) > 3
ORDER BY
    total_num_films DESC;

--Find top 3 actor who have filmed highest number
SELECT
    p.name AS actor_name,
    COUNT(DISTINCT r.film_id) AS total_num_films
FROM
    roles r
    JOIN people p ON r.person_id = p.id
WHERE
    r.role = 'actor'
GROUP BY
    p.name
HAVING
    COUNT(DISTINCT r.film_id) > 3
ORDER BY
    total_num_films DESC
LIMIT
    3;