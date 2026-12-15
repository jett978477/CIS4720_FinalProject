/* add.sql   ADD PAGE: saves the form as a new row
   One INSERT. Each placeholder matches the "name" of a box in ADD_FORM
   in settings.py: the Title box fills :title, the Studio dropdown fills
   :studio_id, and so on. An empty box arrives as NULL.
   game_id is left out, so SQLite numbers the new row itself, and status
   is left out so the new game starts as 'Backlog' (the column default).
   The check_game_year and check_game_rating triggers in schema.sql run
   before this INSERT and can refuse it. */

-- save the form as a new game in the collection
INSERT INTO games (title, studio_id, platform_id, genre, release_year, purchase_date, price_paid, rating)
VALUES (:title, :studio_id, :platform_id, :genre, :release_year, :purchase_date, :price_paid, :rating);
