/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

-- queries/report.sql: hikes and average rating for each difficulty level
SELECT t.difficulty AS "Difficulty",
       ROUND(AVG(h.rating), 1) AS "Average rating",
       COUNT(*) AS "Hikes"
FROM hikes h
JOIN trails t ON t.trail_id = h.trail_id
GROUP BY t.difficulty
ORDER BY COUNT(*) DESC;