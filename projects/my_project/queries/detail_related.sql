/* detail_related.sql   DETAIL PAGE: the table under the item
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql
   Each play session logged for this game, newest first. */

-- every play session for this game: the date, how long, and my note
SELECT played_on  AS "Date",
       hours      AS "Hours",
       notes      AS "Notes"
FROM play_sessions
WHERE game_id = :id
ORDER BY played_on DESC;
