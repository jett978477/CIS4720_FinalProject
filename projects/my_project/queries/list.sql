/* list.sql   BROWSE PAGE: every item in a table
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.
   This one reads from the game_catalog view (see schema.sql), which has
   already joined each game to its studio and platform. */

-- every game with its studio, platform and status, plus the total hours I
-- have logged for it (a subquery; COALESCE shows 0 for unplayed games),
-- in alphabetical order
SELECT c.game_id        AS id,
       c.title          AS "Title",
       c.platform       AS "Platform",
       c.studio         AS "Studio",
       c.genre          AS "Genre",
       c.release_year   AS "Year",
       c.status         AS "Status",
       c.rating         AS "My rating",
       COALESCE((SELECT SUM(s.hours)
                 FROM play_sessions s
                 WHERE s.game_id = c.game_id), 0) AS "Hours played"
FROM game_catalog c
ORDER BY c.title;
