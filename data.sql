-- Task 7 - sample data for the IMDB database
USE IMDB;

INSERT INTO users (username, email, joined_on) VALUES
    ('cinephile_raj', 'raj@example.com',   '2024-01-15'),
    ('movie_meera',   'meera@example.com', '2024-03-02'),
    ('film_buff_ali', 'ali@example.com',   '2025-06-20');

INSERT INTO movies (title, release_year, duration_minutes, language) VALUES
    ('Kantara',             2022, 148, 'Kannada'),
    ('Baahubali 2',         2017, 167, 'Telugu'),
    ('3 Idiots',            2009, 170, 'Hindi'),
    ('Interstellar',        2014, 169, 'English');

INSERT INTO media (movie_id, media_type, url, caption) VALUES
    (1, 'video', 'https://example.com/kantara/trailer.mp4',      'Official trailer'),
    (1, 'image', 'https://example.com/kantara/poster.jpg',       'Poster'),
    (1, 'image', 'https://example.com/kantara/still-01.jpg',     'Still 1'),
    (2, 'video', 'https://example.com/baahubali2/trailer.mp4',   'Trailer'),
    (2, 'image', 'https://example.com/baahubali2/poster.jpg',    'Poster'),
    (3, 'image', 'https://example.com/3idiots/poster.jpg',       'Poster'),
    (4, 'video', 'https://example.com/interstellar/teaser.mp4',  'Teaser'),
    (4, 'image', 'https://example.com/interstellar/poster.jpg',  'Poster');

INSERT INTO genres (name) VALUES
    ('Action'), ('Drama'), ('Thriller'), ('Comedy'), ('Sci-Fi'), ('Fantasy');

INSERT INTO movie_genres (movie_id, genre_id) VALUES
    (1, 1), (1, 2), (1, 3),
    (2, 1), (2, 2), (2, 6),
    (3, 2), (3, 4),
    (4, 2), (4, 5);

INSERT INTO reviews (movie_id, user_id, rating, review_text, reviewed_on) VALUES
    (1, 1, 9,  'Stunning climax.',                 '2024-02-01'),
    (1, 2, 8,  'Great music and visuals.',         '2024-03-10'),
    (2, 1, 8,  'Grand scale.',                     '2024-02-05'),
    (2, 3, 7,  'Long but worth it.',               '2025-07-01'),
    (3, 2, 10, 'Funny and meaningful.',            '2024-04-12'),
    (4, 3, 9,  'Mind-bending science fiction.',    '2025-07-04');

INSERT INTO artists (name, birth_date) VALUES
    ('Rishab Shetty',       '1983-07-07'),
    ('Prabhas',             '1979-10-23'),
    ('S. S. Rajamouli',     '1973-10-10'),
    ('Aamir Khan',          '1965-03-14'),
    ('Christopher Nolan',   '1970-07-30'),
    ('Matthew McConaughey', '1969-11-04');

INSERT INTO skills (name) VALUES
    ('Acting'), ('Direction'), ('Screenwriting'), ('Production'), ('Dance'), ('Action choreography');

INSERT INTO artist_skills (artist_id, skill_id) VALUES
    (1, 1), (1, 2), (1, 3),
    (2, 1), (2, 6),
    (3, 2), (3, 3),
    (4, 1), (4, 4), (4, 5),
    (5, 2), (5, 3), (5, 4),
    (6, 1);

INSERT INTO roles (name) VALUES
    ('Actor'), ('Director'), ('Writer'), ('Producer');

INSERT INTO movie_artist_roles (movie_id, artist_id, role_id, character_name) VALUES
    (1, 1, 1, 'Shiva'),          -- Rishab Shetty acts in Kantara ...
    (1, 1, 2, NULL),             -- ... directs it ...
    (1, 1, 3, NULL),             -- ... and writes it (3 roles, one film)
    (2, 2, 1, 'Amarendra Baahubali'),
    (2, 3, 2, NULL),
    (2, 3, 3, NULL),
    (3, 4, 1, 'Rancho'),
    (4, 5, 2, NULL),
    (4, 5, 3, NULL),
    (4, 5, 4, NULL),
    (4, 6, 1, 'Cooper');
