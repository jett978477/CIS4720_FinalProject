/* add_options.sql   ADD PAGE: the choices in the Studio dropdown
   Returns two columns: first the id that gets saved, then the text the
   visitor sees. settings.py names this file in the "options" of the
   studio_id box. (The Platform dropdown has its own file,
   add_platform_options.sql.)
   Placeholders: none. */

-- the studios to choose from, by name
SELECT studio_id, studio_name
FROM studios
ORDER BY studio_name;
