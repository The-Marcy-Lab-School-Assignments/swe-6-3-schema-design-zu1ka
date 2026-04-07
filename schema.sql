-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================



-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS playlist_songs;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS songs;
DROP TABLE IF EXISTS artists;
DROP TABLE IF EXISTS users;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE artists (
    artist_id   SERIAL PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    genre       VARCHAR(100),
    country     VARCHAR(100)
);

CREATE TABLE users (
    user_id     SERIAL PRIMARY KEY,
    username    VARCHAR(100) NOT NULL,
    email       VARCHAR(255),
    joined_at   DATE
);

CREATE TABLE songs (
    song_id      SERIAL PRIMARY KEY,
    title        VARCHAR(255) NOT NULL,
    duration_s   INT,
    release_year INT,
    artist_id    INT REFERENCES artists(artist_id)
);

CREATE TABLE playlists (
    playlist_id SERIAL PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    created_at  DATE,
    user_id     INT REFERENCES users(user_id)
);

CREATE TABLE playlist_songs (
    playlist_song_id SERIAL PRIMARY KEY,
    playlist_id      INT REFERENCES playlists(playlist_id),
    song_id          INT REFERENCES songs(song_id),
    position         INT,
    UNIQUE (playlist_id, song_id)
);


-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================

INSERT INTO artists (name, genre, country) VALUES
    ('Kendrick Lamar', 'Hip-Hop',    'USA'),
    ('Hozier',         'Indie Folk', 'Ireland'),
    ('Billie Eilish',  'Alt Pop',    'USA');

INSERT INTO users (username, email, joined_at) VALUES
    ('alex_music',  'alex@example.com',  '2023-01-15'),
    ('jazz_rabbit', 'jazz@example.com',  '2023-04-20'),
    ('neon_vibes',  'neon@example.com',  '2024-07-01');

INSERT INTO songs (title, duration_s, release_year, artist_id) VALUES
    ('HUMBLE.',           177, 2017, 1),
    ('Alright',           219, 2015, 1),
    ('DNA.',              185, 2017, 1),
    ('Take Me to Church', 241, 2013, 2),
    ('Work Song',         203, 2014, 2),
    ('From Eden',         294, 2014, 2),
    ('Bad Guy',           194, 2019, 3),
    ('Ocean Eyes',        199, 2016, 3),
    ('Lovely',            200, 2018, 3);

INSERT INTO playlists (name, created_at, user_id) VALUES
    ('Morning Hype',     '2024-01-10', 1),
    ('Late Night Feels', '2024-03-05', 2),
    ('Chill Sunday',     '2024-06-18', 3);

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES
    (1, 1, 1),
    (1, 2, 2),
    (1, 7, 3),
    (2, 4, 1),
    (2, 8, 2),
    (2, 9, 3),
    (3, 5, 1),
    (3, 6, 2),
    (3, 3, 3);
