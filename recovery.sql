CREATE DATABASE movie_db;
USE movie_db;

-- Create tables
CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INT,
    genre VARCHAR(100),
    duration_minutes INT,
    budget DECIMAL(12,2),
    box_office DECIMAL(12,2)
);

CREATE TABLE actors (
    actor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE directors (
    director_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE ratings (
    rating_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    imdb_rating DECIMAL(3,1),
    rotten_tomatoes INT,
    metacritic INT,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

CREATE TABLE movie_actors (
    movie_id INT,
    actor_id INT,
    role_name VARCHAR(255),
    is_lead_role BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (movie_id, actor_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (actor_id) REFERENCES actors(actor_id)
);

CREATE TABLE movie_directors (
    movie_id INT,
    director_id INT,
    PRIMARY KEY (movie_id, director_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (director_id) REFERENCES directors(director_id)
);

-- Insert Movies
INSERT INTO movies (movie_id, title, release_year, genre, duration_minutes, budget, box_office) VALUES
(1, 'The Shawshank Redemption', 1994, 'Drama', 142, 25000000, 16000000),
(2, 'The Godfather', 1972, 'Crime', 175, 6000000, 245000000),
(3, 'The Dark Knight', 2008, 'Action', 152, 185000000, 1004000000),
(4, 'Pulp Fiction', 1994, 'Crime', 154, 8000000, 214000000),
(5, 'The Lord of the Rings: The Return of the King', 2003, 'Fantasy', 201, 94000000, 1140000000),
(6, 'Forrest Gump', 1994, 'Drama', 142, 55000000, 678000000),
(7, 'Inception', 2010, 'Sci-Fi', 148, 160000000, 836000000),
(8, 'The Matrix', 1999, 'Sci-Fi', 136, 63000000, 465000000),
(9, 'Goodfellas', 1990, 'Crime', 146, 25000000, 46000000),
(10, 'The Silence of the Lambs', 1991, 'Thriller', 118, 19000000, 273000000),
(11, 'Titanic', 1997, 'Romance', 195, 200000000, 2200000000),
(12, 'Schindlers List', 1993, 'Drama', 195, 22000000, 322000000),
(13, 'Avatar', 2009, 'Sci-Fi', 162, 237000000, 2900000000),
(14, 'Avengers: Endgame', 2019, 'Action', 181, 356000000, 2798000000),
(15, 'Interstellar', 2014, 'Sci-Fi', 169, 165000000, 677000000),
(16, 'Parasite', 2019, 'Thriller', 132, 11400000, 258000000),
(17, 'The Departed', 2006, 'Crime', 151, 90000000, 291000000),
(18, 'The Prestige', 2006, 'Mystery', 130, 40000000, 109000000),
(19, 'Gladiator', 2000, 'Action', 155, 103000000, 460000000),
(20, 'Casablanca', 1942, 'Romance', 102, 878000, 3700000);

-- Insert Actors
INSERT INTO actors (actor_id, name, birth_year, nationality) VALUES
(1, 'Morgan Freeman', 1937, 'American'),
(2, 'Marlon Brando', 1924, 'American'),
(3, 'Christian Bale', 1974, 'British'),
(4, 'John Travolta', 1954, 'American'),
(5, 'Elijah Wood', 1981, 'American'),
(6, 'Tim Robbins', 1958, 'American'),
(7, 'Leonardo DiCaprio', 1974, 'American'),
(8, 'Keanu Reeves', 1964, 'Canadian'),
(9, 'Robert De Niro', 1943, 'American'),
(10, 'Anthony Hopkins', 1937, 'British'),
(11, 'Kate Winslet', 1975, 'British'),
(12, 'Liam Neeson', 1952, 'Irish'),
(13, 'Sam Worthington', 1976, 'Australian'),
(14, 'Robert Downey Jr.', 1965, 'American'),
(15, 'Matthew McConaughey', 1969, 'American'),
(16, 'Song Kang-ho', 1967, 'South Korean'),
(17, 'Matt Damon', 1970, 'American'),
(18, 'Hugh Jackman', 1968, 'Australian'),
(19, 'Russell Crowe', 1964, 'New Zealand'),
(20, 'Humphrey Bogart', 1899, 'American'),
(21, 'Al Pacino', 1940, 'American'),
(22, 'Heath Ledger', 1979, 'Australian'),
(23, 'Uma Thurman', 1970, 'American'),
(24, 'Viggo Mortensen', 1958, 'American'),
(25, 'Tom Hanks', 1956, 'American'),
(26, 'Scarlett Johansson', 1984, 'American'),
(27, 'Jodie Foster', 1962, 'American'),
(28, 'Zoe Saldana', 1978, 'American'),
(29, 'Chris Evans', 1981, 'American'),
(30, 'Anne Hathaway', 1982, 'American');

-- Insert Directors
INSERT INTO directors (director_id, name, birth_year, nationality) VALUES
(1, 'Frank Darabont', 1959, 'American'),
(2, 'Francis Ford Coppola', 1939, 'American'),
(3, 'Christopher Nolan', 1970, 'British'),
(4, 'Quentin Tarantino', 1963, 'American'),
(5, 'Peter Jackson', 1961, 'New Zealand'),
(6, 'Robert Zemeckis', 1952, 'American'),
(7, 'The Wachowskis', 1965, 'American'),
(8, 'Martin Scorsese', 1942, 'American'),
(9, 'Jonathan Demme', 1944, 'American'),
(10, 'James Cameron', 1954, 'Canadian'),
(11, 'Steven Spielberg', 1946, 'American'),
(12, 'Anthony Russo', 1970, 'American'),
(13, 'Bong Joon-ho', 1969, 'South Korean'),
(14, 'Ridley Scott', 1937, 'British'),
(15, 'Michael Curtiz', 1886, 'Hungarian');

-- Insert Ratings
INSERT INTO ratings (rating_id, movie_id, imdb_rating, rotten_tomatoes, metacritic) VALUES
(1, 1, 9.3, 91, 80),
(2, 2, 9.2, 97, 100),
(3, 3, 9.0, 94, 84),
(4, 4, 8.9, 92, 94),
(5, 5, 8.9, 93, 94),
(6, 6, 8.8, 71, 82),
(7, 7, 8.8, 87, 74),
(8, 8, 8.7, 88, 73),
(9, 9, 8.7, 96, 90),
(10, 10, 8.6, 96, 85),
(11, 11, 7.9, 89, 75),
(12, 12, 8.9, 97, 94),
(13, 13, 7.9, 82, 83),
(14, 14, 8.4, 94, 78),
(15, 15, 8.6, 72, 74),
(16, 16, 8.6, 99, 96),
(17, 17, 8.5, 90, 85),
(18, 18, 8.5, 76, 66),
(19, 19, 8.5, 76, 67),
(20, 20, 8.5, 99, 100);

-- Insert Movie-Actor relationships
INSERT INTO movie_actors (movie_id, actor_id, role_name, is_lead_role) VALUES
(1, 1, 'Ellis Boyd Red Redding', 1),
(1, 6, 'Andy Dufresne', 1),
(2, 2, 'Vito Corleone', 1),
(2, 21, 'Michael Corleone', 1),
(3, 3, 'Batman/Bruce Wayne', 1),
(3, 22, 'Joker', 1),
(4, 4, 'Vincent Vega', 1),
(4, 23, 'Mia Wallace', 1),
(5, 5, 'Frodo Baggins', 1),
(5, 24, 'Aragorn', 1),
(6, 25, 'Forrest Gump', 1),
(7, 7, 'Dom Cobb', 1),
(7, 3, 'Bruce Wayne/Batman', 0),
(8, 8, 'Neo', 1),
(9, 9, 'Henry Hill', 1),
(10, 10, 'Dr. Hannibal Lecter', 1),
(10, 27, 'Clarice Starling', 1),
(11, 7, 'Jack Dawson', 1),
(11, 11, 'Rose DeWitt Bukater', 1),
(12, 12, 'Oskar Schindler', 1),
(13, 13, 'Jake Sully', 1),
(13, 28, 'Neytiri', 1),
(14, 14, 'Tony Stark/Iron Man', 1),
(14, 29, 'Steve Rogers/Captain America', 1),
(15, 15, 'Cooper', 1),
(15, 30, 'Brand', 1),
(16, 16, 'Ki-taek', 1),
(17, 7, 'Billy Costigan', 1),
(17, 17, 'Colin Sullivan', 1),
(18, 3, 'Alfred Borden', 1),
(18, 18, 'Robert Angier', 1),
(19, 19, 'Maximus', 1),
(20, 20, 'Rick Blaine', 1);

-- Insert Movie-Director relationships
INSERT INTO movie_directors (movie_id, director_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 3),
(8, 7),
(9, 8),
(10, 9),
(11, 10),
(12, 11),
(13, 10),
(14, 12),
(15, 3),
(16, 13),
(17, 8),
(18, 3),
(19, 14),
(20, 15);

-- 1. List all movies released after 2000, ordered by release year.
-- Expected: Movies from 2003 onwards

SELECT *
FROM movies
WHERE release_year > 2000
ORDER BY release_year ASC;

-- 2. Find all actors born before 1950.
-- Expected: Actors like Marlon Brando, Humphrey Bogart, etc.

SELECT *
FROM actors
WHERE birth_year < 1950;

-- 3. Show movies with duration longer than 150 minutes.
-- Expected: Movies like The Godfather, LOTR, etc.

SELECT *
FROM movies
WHERE duration_minutes > 150;

-- 4. List all directors and their nationalities.
-- Expected: All directors with their countries

SELECT name, nationality
FROM directors;

-- 5. Find movies in the 'Crime' genre.
-- Expected: The Godfather, Pulp Fiction, Goodfellas, The Departed

SELECT *
FROM movies 
WHERE genre = "crime";

-- 6. Show movies with their IMDB ratings, ordered by rating (highest first).
-- Expected: Movies joined with ratings, sorted by IMDB rating

SELECT title, imdb_rating
FROM movies AS m
LEFT JOIN ratings AS r
ON m.movie_id = r.movie_id
ORDER BY imdb_rating DESC;

-- 7. Find all actors who played lead roles.
-- Expected: Actors where is_lead_role = 1

SELECT name, role_name
FROM actors AS a
JOIN movie_actors AS ma
ON a.actor_id = ma.actor_id
WHERE is_lead_role = 1;

-- 8. List movies directed by Christopher Nolan.
-- Expected: The Dark Knight, Inception, Interstellar, The Prestige

-- REFERENCE
-- SELECT m.title, a.name, ma.role_name 
-- FROM movies m 
-- JOIN movie_actors ma ON m.movie_id = ma.movie_id 
-- JOIN actors a ON ma.actor_id = a.actor_id 
-- WHERE m.title = 'The Shawshank Redemption';

SELECT m.title
FROM movies AS m
JOIN movie_directors AS md ON m.movie_id = md.movie_id
JOIN directors AS d ON d.director_id = md.director_id
WHERE d.name = "Christopher Nolan";

-- 9. Show the total number of movies per genre.
-- Expected: Genre counts (Drama: 3, Crime: 4, etc.)

SELECT *,
ROW_NUMBER() OVER(
    PARTITION BY genre 
) AS genre_num
FROM movies;

-- 10. Find movies with box office earnings greater than $1 billion.
-- Expected: High-grossing movies like Avatar, Avengers, etc.

SELECT *
FROM movies
WHERE box_office > 1000000000;

-- 11. List actors and the number of movies they've appeared in.
-- Expected: Actor names with their movie counts

SELECT
	a.name,
    COUNT(ma.movie_id) AS movie_nums
	FROM actors AS a
    JOIN movie_actors AS ma ON a.actor_id = ma.actor_id
    GROUP BY a.name, a.actor_id
	ORDER BY movie_nums DESC;

-- 12. Find the highest-grossing movie for each director.
-- Expected: Each director's most successful movie by box office

SELECT
	d.name, m.title, m.box_office
    FROM directors AS d
    JOIN movie_directors AS md ON d.director_id = md.director_id
    JOIN movies AS m ON md.movie_id = m.movie_id
    WHERE m.box_office = (
		SELECT MAX(m2.box_office)
        FROM movies AS m2
        JOIN movie_directors AS md2 ON m2.movie_id = md2.director_id
        WHERE md2.director_id = d.director_id
	)
    ORDER BY m.box_office DESC;

-- 13. Show movies with above-average IMDB ratings.
-- Expected: Movies with ratings higher than the average of all movies

SELECT 
	m.title, r.imdb_rating
    FROM movies AS m
    JOIN ratings AS r ON m.movie_id = r.movie_id
    WHERE r.imdb_rating > (
		SELECT AVG(r.imdb_rating)
        FROM ratings AS r
    )
    ORDER BY r.imdb_rating DESC;

-- 14. List actors who have worked with more than one director.
-- Expected: Actors who appeared in movies by different directors

SELECT 
    a.name AS actor_name,
    m.title AS movie_title,
    d.name AS director_name
    FROM actors a
	JOIN movie_actors ma ON a.actor_id = ma.actor_id
	JOIN movies m ON ma.movie_id = m.movie_id
	JOIN movie_directors md ON m.movie_id = md.movie_id
	JOIN directors d ON md.director_id = d.director_id
    WHERE a.actor_id IN (
    SELECT a2.actor_id
		FROM actors a2
		JOIN movie_actors ma2 ON a2.actor_id = ma2.actor_id
		JOIN movies m2 ON ma2.movie_id = m2.movie_id
		JOIN movie_directors md2 ON m2.movie_id = md2.movie_id
		GROUP BY a2.actor_id
		HAVING COUNT(DISTINCT md2.director_id) > 1
	)
    ORDER BY a.name, m.title ASC;

-- 15. Find the most prolific actors (appeared in most movies).
-- Expected: Actors ranked by number of movie appearances

SELECT 
	a.name,
    COUNT(ma.movie_id) AS movie_count
    FROM actors AS a
    JOIN movie_actors AS ma ON a.actor_id = ma.actor_id
    GROUP BY a.actor_id, a.name
    ORDER BY movie_count DESC
    LIMIT 2;

-- 16. Show directors and their average movie ratings.
-- Expected: Directors with their average IMDB ratings across all movies

SELECT 
	d.name,
    AVG(r.imdb_rating)
    FROM directors AS d
    JOIN movie_directors AS md ON d.director_id = md.director_id
    JOIN ratings AS r ON md.movie_id = r.movie_id
    GROUP BY d.name, d.director_id
    ORDER BY AVG(r.imdb_rating) DESC;

-- 17. Find actors who appeared in movies of different genres.
-- Expected: Versatile actors who worked across multiple genres

SELECT 
	a.name,
    m.genre,
    m.title
    FROM actors AS a
    JOIN movie_actors AS ma ON a.actor_id = ma.actor_id
    JOIN movies AS m ON ma.movie_id = m.movie_id
    WHERE a.actor_id IN (
		SELECT 
			a2.actor_id
            FROM actors AS a2
            JOIN movie_actors AS ma2 ON a2.actor_id = ma2.actor_id
			JOIN movies AS m2 ON ma2.movie_id = m2.movie_id
            GROUP BY a2.actor_id 
            HAVING COUNT(DISTINCT m2.genre) > 1
    )
    ORDER BY a.name, m.genre ASC;

-- 18. List the top 5 highest-rated movies with their directors and lead actors.
-- Expected: Top movies with complete information

SELECT 
	m.title AS movie_name,r.imdb_rating,d.name AS director_name,a.name AS actor_name
    FROM movies AS m
    JOIN ratings AS r ON r.movie_id = m.movie_id
    JOIN movie_directors AS md ON md.movie_id = r.movie_id
    JOIN directors AS d ON d.director_id = md.director_id
    JOIN movie_actors AS ma ON ma.movie_id = md.movie_id
    JOIN actors AS a ON a.actor_id = ma.actor_id
    WHERE ma.is_lead_role = 1 
		AND m.movie_id IN (
			SELECT 
				m2.movie_id
                FROM movies AS m2
                JOIN ratings AS r2 ON r2.movie_id = m2.movie_id
                ORDER BY r2.imdb_rating
		) AND is_lead_role = 1
    ORDER BY r.imdb_rating DESC
    LIMIT 10;

-- 19. Find movies where the box office was more than 10 times the budget.
-- Expected: Highly profitable movies

SELECT *
FROM movies 
WHERE box_office > 10*(budget)
ORDER BY box_office DESC;

-- 20. Create a report showing: Movie title, Director, Lead actors, and IMDB rating for movies rated above 8.5.
-- Expected: Comprehensive report of top-rated movies

SELECT
	m.title AS movie_title,
    d.name AS director_name,
    a.name AS actor_name,
    r.imdb_rating
    FROM movies AS m
    JOIN movie_directors AS md ON md.movie_id = m.movie_id
    JOIN directors AS d ON md.director_id = d.director_id
    JOIN movie_actors AS ma ON ma.movie_id = m.movie_id
    JOIN actors AS a ON a.actor_id = ma.actor_id
    JOIN ratings AS r ON r.movie_id = m.movie_id
    WHERE 
		is_lead_role = 1 AND
        imdb_rating > 8.5;

-- 21. Find the decade with the most movies in the database.

SELECT
    FLOOR(release_year/10)*10 AS year,
    COUNT(movie_id) AS movie_count
    FROM movies
    GROUP BY FLOOR(release_year/10)*10
    ORDER BY movie_count DESC
    LIMIT 1; 

-- 22. Show actors who have worked with the same director multiple times.

SELECT 
    a.name AS actor_name,
    d.name AS director_name,
    COUNT(*) AS collaboration_count
    FROM actors AS a
    JOIN movie_actors AS ma ON ma.actor_id = a.actor_id
    JOIN movie_directors AS md ON md.movie_id = ma.movie_id
    JOIN directors AS d ON md.director_id = d.director_id
    GROUP BY a.actor_id, d.director_id, a.name, d.name
    HAVING COUNT(*) > 1
    ORDER BY collaboration_count DESC, a.name, d.name;

-- 23. Find the genre with the highest average IMDB rating.

SELECT 
	m.genre,
    AVG(r.imdb_rating) AS average_rating
    FROM movies AS m
    JOIN ratings AS r ON r.movie_id = m.movie_id
    GROUP BY m.genre
    ORDER BY average_rating DESC
    LIMIT 1;

-- 24. List directors who have made movies in multiple genres.

SELECT 
	d.name,
    COUNT(m.genre) AS versatility
    FROM directors AS d
    JOIN movie_directors AS md ON d.director_id = md.director_id
    JOIN movies AS m ON md.movie_id = m.movie_id
    GROUP BY d.director_id
    ORDER BY versatility DESC;

-- 25. Calculate the total box office earnings for each nationality of directors.

SELECT 
    d.nationality AS director_nationality,
    SUM(m.box_office) AS box_office_collection
    FROM directors AS d
    JOIN movie_directors AS md ON d.director_id = md.director_id
    JOIN movies AS m ON md.movie_id = m.movie_id
    GROUP BY d.nationality
    ORDER BY box_office_collection DESC;