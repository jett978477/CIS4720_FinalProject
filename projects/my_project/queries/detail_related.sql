/* detail_related.sql   DETAIL PAGE: the table under the item      (Part 4, Step 8 of the guide)
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql

   The library version: projects/library_example/queries/detail_related.sql
   Write your SQL below this comment. */

-- queries/detail_related.sql: every hike of this trail, newest first
SELECT h.hiked_on AS "Date", h.minutes AS "Minutes",
       COALESCE(h.rating, 'Not rated') AS "Rating"
FROM hikes h
WHERE h.trail_id = :id
ORDER BY h.hiked_on DESC;