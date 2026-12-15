/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- queries/detail.sql: one trail with its region and how often it was hiked
SELECT t.trail_id AS id, t.name AS "Trail", r.name AS "Region",
       r.state AS "State", t.length_miles AS "Miles",
       (SELECT COUNT(*) FROM hikes h WHERE h.trail_id = t.trail_id) AS "Times hiked"
FROM trails t
JOIN regions r ON r.region_id = t.region_id
WHERE t.trail_id = :id;