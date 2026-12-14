-- Task 7 - queries showing each relationship
USE IMDB;

-- 1. Movie has multiple media (video or image)
SELECT m.title, md.media_type, COUNT(*) AS items
FROM movies m JOIN media md ON md.movie_id = m.movie_id
GROUP BY m.title, md.media_type
ORDER BY m.title, md.media_type;

-- 2. Movie belongs to multiple genres
SELECT m.title, GROUP_CONCAT(g.name ORDER BY g.name SEPARATOR ', ') AS genres
FROM movies m
JOIN movie_genres mg ON mg.movie_id = m.movie_id
JOIN genres g        ON g.genre_id  = mg.genre_id
GROUP BY m.title
ORDER BY m.title;

-- 3. Movie has multiple reviews and each review belongs to a user
SELECT m.title, u.username, r.rating, r.review_text
FROM reviews r
JOIN movies m ON m.movie_id = r.movie_id
JOIN users u  ON u.user_id  = r.user_id
ORDER BY m.title, r.rating DESC;

-- Average rating per movie
SELECT m.title, ROUND(AVG(r.rating), 1) AS avg_rating, COUNT(*) AS reviews
FROM movies m JOIN reviews r ON r.movie_id = m.movie_id
GROUP BY m.title
ORDER BY avg_rating DESC;

-- 4. Artist has multiple skills
SELECT a.name, GROUP_CONCAT(s.name ORDER BY s.name SEPARATOR ', ') AS skills
FROM artists a
JOIN artist_skills ak ON ak.artist_id = a.artist_id
JOIN skills s         ON s.skill_id   = ak.skill_id
GROUP BY a.name
ORDER BY a.name;

-- 5. Artist performs multiple roles in a single film
SELECT a.name, m.title, GROUP_CONCAT(ro.name ORDER BY ro.name SEPARATOR ', ') AS roles,
       COUNT(*) AS role_count
FROM movie_artist_roles mar
JOIN artists a ON a.artist_id = mar.artist_id
JOIN movies m  ON m.movie_id  = mar.movie_id
JOIN roles ro  ON ro.role_id  = mar.role_id
GROUP BY a.name, m.title
HAVING COUNT(*) > 1
ORDER BY role_count DESC;
