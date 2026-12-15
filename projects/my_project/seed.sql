/* ==========================================================================
   seed.sql   Game Collection Logger
   The sample rows. The app runs this right after schema.sql.
   Parent rows go first: a studio and a platform must exist before a game
   points at them, and a game must exist before a play session points at it.

   Every table has at least 10 rows:
     studios 12   platforms 10   games 19   play_sessions 39
   ========================================================================== */

-- studios. The ids are given so the games below can point at them.
INSERT INTO studios (studio_id, studio_name, country, founded_year) VALUES
    (1,  'Nintendo',             'Japan',          1889),
    (2,  'CD Projekt Red',       'Poland',         2002),
    (3,  'FromSoftware',         'Japan',          1986),
    (4,  'Valve',                'United States',  1996),
    (5,  'Naughty Dog',          'United States',  1984),
    (6,  'Supergiant Games',     'United States',  2009),
    (7,  'Mojang Studios',       'Sweden',         2009),
    (8,  'Larian Studios',       'Belgium',        1996),
    (9,  'Team Cherry',          'Australia',      2014),
    (10, 'Rockstar Games',       'United States',  1998),
    (11, 'Santa Monica Studio',  'United States',  1999),
    (12, 'Capcom',               'Japan',          1979);

-- platforms. The ids are given so the games below can point at them.
INSERT INTO platforms (platform_id, platform_name, manufacturer, launched_year) VALUES
    (1,  'Nintendo Switch',     'Nintendo',   2017),
    (2,  'PlayStation 5',       'Sony',       2020),
    (3,  'PlayStation 4',       'Sony',       2013),
    (4,  'Xbox Series X|S',     'Microsoft',  2020),
    (5,  'Xbox One',            'Microsoft',  2013),
    (6,  'PC (Steam)',          'Valve',      2003),
    (7,  'Steam Deck',          'Valve',      2022),
    (8,  'Nintendo 3DS',        'Nintendo',   2011),
    (9,  'Nintendo Switch 2',   'Nintendo',   2025),
    (10, 'Wii U',               'Nintendo',   2012);

-- games. studio_id and platform_id must match a row above. rating is NULL
-- for games I have not finished rating yet. An apostrophe is doubled:
-- 'Baldur''s Gate 3'. status is Backlog, Playing, Completed, or Abandoned.
INSERT INTO games (game_id, title, studio_id, platform_id, genre, release_year, purchase_date, price_paid, status, rating) VALUES
    (1,  'The Legend of Zelda: Breath of the Wild',   1,  1,  'Action-Adventure', 2017, '2019-12-25', 59.99, 'Completed', 10),
    (2,  'The Legend of Zelda: Tears of the Kingdom', 1,  1,  'Action-Adventure', 2023, '2023-05-12', 69.99, 'Playing',   10),
    (3,  'Super Mario Odyssey',                       1,  1,  'Platformer',       2017, '2020-03-14', 49.99, 'Completed', 9),
    (4,  'Mario Kart World',                          1,  9,  'Racing',           2025, '2025-06-05', 79.99, 'Playing',   9),
    (5,  'Elden Ring',                                3,  2,  'Action RPG',       2022, '2022-02-25', 59.99, 'Completed', 10),
    (6,  'Resident Evil 4',                           12, 2,  'Survival Horror',  2023, '2023-03-24', 59.99, 'Backlog',   NULL),
    (7,  'The Witcher 3: Wild Hunt',                  2,  3,  'RPG',              2015, '2018-11-23', 19.99, 'Completed', 10),
    (8,  'The Last of Us Part II',                    5,  3,  'Action-Adventure', 2020, '2021-01-15', 39.99, 'Completed', 9),
    (9,  'God of War',                                11, 3,  'Action-Adventure', 2018, '2020-08-14', 19.99, 'Completed', 10),
    (10, 'Red Dead Redemption 2',                     10, 3,  'Action-Adventure', 2018, '2024-11-29', 29.99, 'Backlog',   NULL),
    (11, 'Portal 2',                                  4,  6,  'Puzzle',           2011, '2016-12-22',  9.99, 'Completed', 10),
    (12, 'Baldur''s Gate 3',                          8,  6,  'RPG',              2023, '2023-08-03', 59.99, 'Playing',   10),
    (13, 'Hollow Knight',                             9,  6,  'Metroidvania',     2017, '2019-05-11', 14.99, 'Completed', 9),
    (14, 'Hades',                                     6,  7,  'Roguelike',        2020, '2022-04-02', 24.99, 'Completed', 10),
    (15, 'Hollow Knight: Silksong',                   9,  7,  'Metroidvania',     2025, '2025-09-04', 19.99, 'Playing',   NULL),
    (16, 'Minecraft',                                 7,  4,  'Sandbox',          2011, '2021-01-09', 26.99, 'Playing',   8),
    (17, 'Cyberpunk 2077',                            2,  5,  'Action RPG',       2020, '2020-12-10', 59.99, 'Abandoned', 5),
    (18, 'Super Mario 3D Land',                       1,  8,  'Platformer',       2011, '2012-02-04', 39.99, 'Completed', 8),
    (19, 'Super Mario 3D World',                      1,  10, 'Platformer',       2013, '2014-01-18', 49.99, 'Completed', 9);

-- play_sessions. game_id must match a game above. The two backlog games
-- (Resident Evil 4 and Red Dead Redemption 2) have no sessions yet, so their
-- detail pages show the "never played" message.
INSERT INTO play_sessions (game_id, played_on, hours, notes) VALUES
    (1,  '2026-01-03', 2.5, 'Replayed the Divine Beast quests'),
    (1,  '2026-01-10', 3.0, 'Hunted Lynels for weapon drops'),
    (1,  '2026-01-17', 1.5, 'Collected Korok seeds'),
    (2,  '2026-01-24', 3.5, 'Built a flying machine over the sky islands'),
    (2,  '2026-02-07', 2.0, 'Explored the Depths'),
    (2,  '2026-02-21', 4.0, 'Cleared the Wind Temple'),
    (3,  '2026-03-01', 2.0, 'Collected moons in New Donk City'),
    (3,  '2026-03-08', 1.5, 'Post-game moon hunting'),
    (4,  '2026-04-04', 2.0, 'Grand Prix races with friends'),
    (4,  '2026-04-18', 1.5, 'Free roam exploring'),
    (4,  '2026-05-02', 3.0, 'Online races, set a new personal best'),
    (5,  '2026-02-14', 4.0, 'Fought Margit the Fell Omen'),
    (5,  '2026-02-28', 3.5, 'Explored Liurnia of the Lakes'),
    (5,  '2026-03-14', 5.0, 'Defeated Godrick the Grafted'),
    (5,  '2026-03-28', 2.5, 'Reached the royal capital of Leyndell'),
    (7,  '2026-05-16', 3.0, 'Finished the Bloody Baron questline'),
    (7,  '2026-05-23', 2.5, 'Played Gwent in Novigrad'),
    (8,  '2026-06-06', 2.0, 'Opening chapters in Seattle'),
    (8,  '2026-06-13', 3.0, 'Long stealth sections'),
    (9,  '2026-07-04', 3.0, 'Sailed across the Lake of Nine'),
    (9,  '2026-07-11', 2.5, 'Fought a Valkyrie'),
    (11, '2026-08-01', 2.0, 'Co-op test chambers with a friend'),
    (12, '2026-08-08', 4.0, 'Created a new character'),
    (12, '2026-08-15', 5.0, 'Cleared the Goblin Camp'),
    (12, '2026-08-29', 3.5, 'Long rest and party banter at camp'),
    (12, '2026-09-12', 4.5, 'Explored the Underdark'),
    (13, '2026-09-19', 2.0, 'Beat the Mantis Lords'),
    (13, '2026-09-26', 3.0, 'Explored the City of Tears'),
    (14, '2026-10-03', 1.5, 'Three escape attempts'),
    (14, '2026-10-10', 2.0, 'Finally beat the final boss'),
    (14, '2026-10-17', 1.0, 'A quick run with a new weapon'),
    (15, '2026-10-24', 3.0, 'First hours exploring Pharloom'),
    (15, '2026-11-01', 2.5, 'Fought a tough boss as Hornet'),
    (15, '2026-11-14', 4.0, 'Mapped a big new area'),
    (16, '2026-11-21', 2.0, 'Built a house by the river'),
    (16, '2026-11-28', 3.0, 'Mining for diamonds'),
    (17, '2026-12-01', 1.0, 'Tried it again, still too buggy on Xbox One'),
    (18, '2026-12-05', 1.5, 'Nostalgia run on the 3DS'),
    (19, '2026-12-06', 2.0, 'Co-op levels with family');
