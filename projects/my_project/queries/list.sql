/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- queries/list.sql: every trail with its region name, A to Z
SELECT t.trail_id AS id, t.name AS "Trail", r.name AS "Region",
       t.length_miles AS "Miles", t.difficulty AS "Difficulty"
FROM trails t
JOIN regions r ON r.region_id = t.region_id
ORDER BY t.name;