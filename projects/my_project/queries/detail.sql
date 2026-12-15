/* detail.sql   DETAIL PAGE: one item, everything about it
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked
   The two JOINs bring in the studio's and platform's details, and the
   subqueries count and add up this game's play sessions. */

-- one game with its studio, platform, purchase info, number of sessions
-- and total hours played
SELECT g.game_id         AS id,
       g.title           AS "Title",
       s.studio_name     AS "Studio",
       s.country         AS "Studio's country",
       p.platform_name   AS "Platform",
       g.genre           AS "Genre",
       g.release_year    AS "Release year",
       g.status          AS "Status",
       g.rating          AS "My rating (out of 10)",
       g.purchase_date   AS "Purchased on",
       g.price_paid      AS "Price paid ($)",
       (SELECT COUNT(*) FROM play_sessions ps
        WHERE ps.game_id = g.game_id)                          AS "Sessions logged",
       COALESCE((SELECT SUM(ps.hours) FROM play_sessions ps
                 WHERE ps.game_id = g.game_id), 0)             AS "Total hours played"
FROM games g
JOIN studios s   ON s.studio_id   = g.studio_id
JOIN platforms p ON p.platform_id = g.platform_id
WHERE g.game_id = :id;
