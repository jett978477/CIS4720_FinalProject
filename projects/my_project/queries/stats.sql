/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

-- queries/stats.sql: the home page numbers, including an average
-- four numbers for the home page: trips, members, sign-ups not paid yet, and the average fee
SELECT
    (SELECT COUNT(*) FROM offroad_trip)                AS "Trips",
    (SELECT COUNT(*) FROM member)                      AS "Members",
    (SELECT COUNT(*) FROM signup WHERE paid = 0)       AS "Unpaid sign-ups",
    (SELECT ROUND(AVG(trip_fee), 2) FROM offroad_trip) AS "Average trip fee ($)";