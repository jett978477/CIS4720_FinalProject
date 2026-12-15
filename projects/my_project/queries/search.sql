/* search.sql   SEARCH PAGE: rows that match what the visitor typed
   Returns many rows, with a column named id, just like list.sql.
   Placeholders:  :term   the words typed in the search box
   '%' || :term || '%' glues a % on each side of the search words, so
   LIKE finds them anywhere in the text. || is how SQLite joins text
   (MySQL uses CONCAT). In SQLite, LIKE ignores upper and lower case.
   The words go in through the :term placeholder, never pasted into the
   SQL itself. That is what keeps the search safe from SQL injection. */

-- games where the title, studio, platform or genre contains the search
-- words; reads from the game_catalog view so no JOINs are needed here
SELECT game_id   AS id,
       title     AS "Title",
       platform  AS "Platform",
       studio    AS "Studio",
       genre     AS "Genre",
       status    AS "Status"
FROM game_catalog
WHERE title    LIKE '%' || :term || '%'
   OR studio   LIKE '%' || :term || '%'
   OR platform LIKE '%' || :term || '%'
   OR genre    LIKE '%' || :term || '%'
ORDER BY title;
