/* report.sql   REPORT PAGE: a summary with GROUP BY
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.
   GROUP BY makes one row per genre. COUNT and AVG work on each group
   separately. The hours come from a subquery so a game with several
   sessions is not counted several times in the average. */

-- one row per genre: how many games, my average rating (AVG skips unrated
-- games), and the total hours played, most played genre first
SELECT g.genre                                        AS "Genre",
       COUNT(*)                                       AS "Games",
       COALESCE(ROUND(AVG(g.rating), 1), 'Not rated') AS "Average rating",
       ROUND(SUM(COALESCE((SELECT SUM(s.hours)
                           FROM play_sessions s
                           WHERE s.game_id = g.game_id), 0)), 1) AS "Hours played"
FROM games g
GROUP BY g.genre
ORDER BY "Hours played" DESC, g.genre;
