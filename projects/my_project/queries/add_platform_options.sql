/* add_platform_options.sql   ADD PAGE: the choices in the Platform dropdown
   Returns two columns: first the id that gets saved, then the text the
   visitor sees. settings.py names this file in the "options" of the
   platform_id box.
   Placeholders: none. */

-- the platforms to choose from, by name
SELECT platform_id, platform_name
FROM platforms
ORDER BY platform_name;
