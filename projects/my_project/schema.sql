/* ==========================================================================
   schema.sql   Game Collection Logger
   The tables. The app runs this file first, every time it starts.

   Four tables in third normal form:
     studios        one row per game studio (the "parent" of a game)
     platforms      one row per console or PC platform
     games          one row per game I own, pointing at its studio and platform
     play_sessions  one row each time I sit down and play a game
                    (this is the "log": one game has many sessions)

   How they connect:
     studios 1 ---- * games      one studio makes many games
     platforms 1 -- * games      one platform holds many games
     games 1 ------- * play_sessions   one game has many play sessions
   ========================================================================== */

-- Each game studio once. UNIQUE stops the same studio being typed in twice.
-- INTEGER PRIMARY KEY makes SQLite number the rows for us.
CREATE TABLE studios (
    studio_id     INTEGER PRIMARY KEY,
    studio_name   TEXT NOT NULL UNIQUE,
    country       TEXT,
    founded_year  INTEGER
);

-- Each platform once. The manufacturer lives here, not in games, so
-- "Sony" is never repeated on every PlayStation game row.
CREATE TABLE platforms (
    platform_id    INTEGER PRIMARY KEY,
    platform_name  TEXT NOT NULL UNIQUE,
    manufacturer   TEXT,
    launched_year  INTEGER
);

-- Each game I own, once. studio_id and platform_id are foreign keys, so
-- the studio's name and country and the platform's name are NOT stored here
-- (that would repeat them and break third normal form).
-- status starts as 'Backlog' if nothing else is given.
-- rating is my own score from 1 to 10, left empty until I have played it.
-- UNIQUE (title, platform_id) means I cannot log the same game twice on the
-- same platform, but I can own it on two different platforms.
CREATE TABLE games (
    game_id        INTEGER PRIMARY KEY,
    title          TEXT NOT NULL,
    studio_id      INTEGER NOT NULL,
    platform_id    INTEGER NOT NULL,
    genre          TEXT,
    release_year   INTEGER,
    purchase_date  TEXT,          -- SQLite stores dates as text, YYYY-MM-DD
    price_paid     REAL,
    status         TEXT NOT NULL DEFAULT 'Backlog',
    rating         INTEGER,
    UNIQUE (title, platform_id),
    FOREIGN KEY (studio_id)   REFERENCES studios(studio_id),
    FOREIGN KEY (platform_id) REFERENCES platforms(platform_id)
);

-- One row per play session. game_id is a foreign key to games, so a session
-- cannot exist for a game that is not in the collection.
CREATE TABLE play_sessions (
    session_id  INTEGER PRIMARY KEY,
    game_id     INTEGER NOT NULL,
    played_on   TEXT NOT NULL,
    hours       REAL NOT NULL,
    notes       TEXT,
    FOREIGN KEY (game_id) REFERENCES games(game_id)
);


/* --------------------------------------------------------------------------
   CIS 4720: a view and a trigger
   -------------------------------------------------------------------------- */

-- A view is a saved SELECT you can query like a table. This one joins each
-- game to its studio and platform once, so list.sql and search.sql can read
-- readable names without repeating two JOINs every time.
CREATE VIEW game_catalog AS
SELECT g.game_id,
       g.title,
       s.studio_name    AS studio,
       s.country        AS studio_country,
       p.platform_name  AS platform,
       g.genre,
       g.release_year,
       g.purchase_date,
       g.price_paid,
       g.status,
       g.rating
FROM games g
JOIN studios s   ON s.studio_id   = g.studio_id
JOIN platforms p ON p.platform_id = g.platform_id;

-- A trigger runs by itself when something happens to a table. This one
-- checks every new game BEFORE it is saved and refuses a release year in the
-- future. An empty year is allowed. Try it on the Add page with the year
-- 2999. RAISE(ABORT, ...) cancels the INSERT and shows the message.
CREATE TRIGGER check_game_year
BEFORE INSERT ON games
FOR EACH ROW
WHEN NEW.release_year > CAST(strftime('%Y', 'now') AS INTEGER)
BEGIN
    SELECT RAISE(ABORT, 'Release year cannot be in the future');
END;

-- A second trigger, same idea: refuse a rating that is not between 1 and 10.
-- An empty rating is allowed (NULL is neither below 1 nor above 10), because
-- a game in the backlog has not been rated yet. Try the rating 11 on Add.
CREATE TRIGGER check_game_rating
BEFORE INSERT ON games
FOR EACH ROW
WHEN NEW.rating < 1 OR NEW.rating > 10
BEGIN
    SELECT RAISE(ABORT, 'Rating must be between 1 and 10');
END;
