/* stats.sql   HOME PAGE: the numbers across the top
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery. */

-- four numbers for the home page: games owned, how many are still unplayed,
-- all hours logged, and money spent (the last two are rounded sums)
SELECT
    (SELECT COUNT(*) FROM games)                                AS "Games owned",
    (SELECT COUNT(*) FROM games WHERE status = 'Backlog')       AS "In the backlog",
    (SELECT ROUND(SUM(hours), 1) FROM play_sessions)            AS "Hours played",
    (SELECT ROUND(SUM(price_paid), 2) FROM games)               AS "Total spent ($)";
