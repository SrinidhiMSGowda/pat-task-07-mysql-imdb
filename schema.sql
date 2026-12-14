-- =====================================================================
-- Task 7 - IMDB database schema (MySQL 8)
-- Relationships covered:
--   movie   1 - N  media            (video or image)
--   movie   N - M  genre            (movie_genres)
--   movie   1 - N  review  N - 1 user
--   artist  N - M  skill            (artist_skills)
--   artist  N - M  movie, with a role, several roles per film allowed
--                                    (movie_artist_roles)
-- =====================================================================
DROP DATABASE IF EXISTS IMDB;
CREATE DATABASE IMDB;
USE IMDB;

CREATE TABLE users (
    user_id     INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    email       VARCHAR(100) NOT NULL UNIQUE,
    joined_on   DATE         NOT NULL
) ENGINE = InnoDB;

CREATE TABLE movies (
    movie_id         INT AUTO_INCREMENT PRIMARY KEY,
    title            VARCHAR(150) NOT NULL,
    release_year     INT          NOT NULL,
    duration_minutes INT          NOT NULL,
    language         VARCHAR(30)  NOT NULL
) ENGINE = InnoDB;

-- A movie has many media items; each item is a video or an image
CREATE TABLE media (
    media_id    INT AUTO_INCREMENT PRIMARY KEY,
    movie_id    INT          NOT NULL,
    media_type  VARCHAR(10)  NOT NULL,
    url         VARCHAR(255) NOT NULL,
    caption     VARCHAR(150),
    CONSTRAINT chk_media_type CHECK (media_type IN ('video', 'image')),
    CONSTRAINT fk_media_movie FOREIGN KEY (movie_id)
        REFERENCES movies (movie_id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE genres (
    genre_id    INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(40) NOT NULL UNIQUE
) ENGINE = InnoDB;

-- A movie can belong to many genres (many-to-many)
CREATE TABLE movie_genres (
    movie_id    INT NOT NULL,
    genre_id    INT NOT NULL,
    PRIMARY KEY (movie_id, genre_id),
    CONSTRAINT fk_mg_movie FOREIGN KEY (movie_id)
        REFERENCES movies (movie_id) ON DELETE CASCADE,
    CONSTRAINT fk_mg_genre FOREIGN KEY (genre_id)
        REFERENCES genres (genre_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- A movie has many reviews; each review belongs to one user
CREATE TABLE reviews (
    review_id   INT AUTO_INCREMENT PRIMARY KEY,
    movie_id    INT  NOT NULL,
    user_id     INT  NOT NULL,
    rating      INT  NOT NULL,
    review_text VARCHAR(500),
    reviewed_on DATE NOT NULL,
    CONSTRAINT chk_rating CHECK (rating BETWEEN 1 AND 10),
    CONSTRAINT uq_one_review_per_user UNIQUE (movie_id, user_id),
    CONSTRAINT fk_review_movie FOREIGN KEY (movie_id)
        REFERENCES movies (movie_id) ON DELETE CASCADE,
    CONSTRAINT fk_review_user FOREIGN KEY (user_id)
        REFERENCES users (user_id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE artists (
    artist_id   INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    birth_date  DATE
) ENGINE = InnoDB;

CREATE TABLE skills (
    skill_id    INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL UNIQUE
) ENGINE = InnoDB;

-- An artist can have many skills (many-to-many)
CREATE TABLE artist_skills (
    artist_id   INT NOT NULL,
    skill_id    INT NOT NULL,
    PRIMARY KEY (artist_id, skill_id),
    CONSTRAINT fk_as_artist FOREIGN KEY (artist_id)
        REFERENCES artists (artist_id) ON DELETE CASCADE,
    CONSTRAINT fk_as_skill FOREIGN KEY (skill_id)
        REFERENCES skills (skill_id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE roles (
    role_id     INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(40) NOT NULL UNIQUE
) ENGINE = InnoDB;

-- An artist can perform several roles in one film:
-- the key is (movie, artist, role), so the same artist + movie may repeat
-- with a different role.
CREATE TABLE movie_artist_roles (
    movie_id        INT NOT NULL,
    artist_id       INT NOT NULL,
    role_id         INT NOT NULL,
    character_name  VARCHAR(100),
    PRIMARY KEY (movie_id, artist_id, role_id),
    CONSTRAINT fk_mar_movie FOREIGN KEY (movie_id)
        REFERENCES movies (movie_id) ON DELETE CASCADE,
    CONSTRAINT fk_mar_artist FOREIGN KEY (artist_id)
        REFERENCES artists (artist_id) ON DELETE CASCADE,
    CONSTRAINT fk_mar_role FOREIGN KEY (role_id)
        REFERENCES roles (role_id) ON DELETE CASCADE
) ENGINE = InnoDB;
