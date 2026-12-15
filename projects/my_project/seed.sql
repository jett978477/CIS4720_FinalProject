/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */

-- the regions, with ids so the trails can point at them
INSERT INTO trail_guide (guide_id, guide_name, guide_phone, guide_years_exp) VALUES
    (1,  'Marcus Reyes',      '555-0101', 18),
    (2,  'Dana Whitfield',    '555-0102', 12),
    (3,  'Tomas Berg',        '555-0103',  7),
    (4,  'Priya Nair',        '555-0104',  9),
    (5,  'Colt Hendricks',    '555-0105', 22),
    (6,  'Lena Okafor',       '555-0106',  4),
    (7,  'Wyatt Brooks',      '555-0107', 15),
    (8,  'Imani Carter',      '555-0108',  6),
    (9,  'Rafael Ortiz',      '555-0109', 25),
    (10, 'June Takahashi',    '555-0110',  3);

-- the members, with the day each one joined
INSERT INTO member (member_id, member_name, date_joined, member_email) VALUES
    (1,  'Alex Moreno',       '2025-06-02', 'alex.moreno@example.com'),
    (2,  'Brianna Cole',      '2025-08-19', 'brianna.cole@example.com'),
    (3,  'Caleb Nguyen',      '2025-11-05', 'caleb.nguyen@example.com'),
    (4,  'Dominique Hart',    '2025-12-14', 'dominique.hart@example.com'),
    (5,  'Elena Petrov',      '2026-01-09', 'elena.petrov@example.com'),
    (6,  'Frank Delgado',     '2026-02-02', 'frank.delgado@example.com'),
    (7,  'Grace Lindqvist',   '2026-03-11', 'grace.lindqvist@example.com'),
    (8,  'Hector Salazar',    '2026-04-23', 'hector.salazar@example.com'),
    (9,  'Isla McBride',      '2026-05-30', 'isla.mcbride@example.com'),
    (10, 'Jamal Washington',  '2026-07-08', 'jamal.washington@example.com'),
    (11, 'Kira Yamamoto',     '2026-09-01', 'kira.yamamoto@example.com'),
    (12, 'Luis Fernandez',    '2026-10-12', 'luis.fernandez@example.com');

-- the trips. guide_id must match a guide above
INSERT INTO offroad_trip (trip_id, location, trip_date, trip_fee, guide_id) VALUES
    (1,  'Rubicon Trail, California',          '2026-03-14', 185.00, 1),
    (2,  'Hell''s Revenge, Moab, Utah',        '2026-04-18', 165.00, 5),
    (3,  'Fordyce Creek Trail, California',    '2026-05-09', 125.00, 2),
    (4,  'Black Bear Pass, Colorado',          '2026-07-11', 210.00, 9),
    (5,  'Johnson Valley, California',         '2026-02-21',  95.00, 3),
    (6,  'Mojave Road, California',            '2026-10-24', 140.00, 7),
    (7,  'White Rim Road, Utah',               '2026-09-12', 175.00, 5),
    (8,  'Alabama Hills, California',          '2026-01-17',  60.00, 4),
    (9,  'Imogene Pass, Colorado',             '2026-08-15', 195.00, 9),
    (10, 'Death Valley Back Roads, California','2026-11-14', 150.00, 8),
    (11, 'Hole-in-the-Rock Road, Utah',        '2027-02-13', 130.00, 6),
    (12, 'Sierra Buttes, California',          '2027-03-20',  85.00, 1);

-- the sign-ups. paid is 1 for yes, 0 for no. Trip 12 has no sign-ups yet
INSERT INTO signup (signup_id, trip_id, member_id, paid, signup_date) VALUES
    (1,  8,  1,  1, '2026-01-05'),
    (2,  8,  2,  1, '2026-01-06'),
    (3,  8,  4,  1, '2026-01-10'),
    (4,  5,  1,  1, '2026-02-01'),
    (5,  5,  3,  1, '2026-02-03'),
    (6,  5,  5,  1, '2026-02-05'),
    (7,  1,  2,  1, '2026-02-20'),
    (8,  1,  4,  1, '2026-03-01'),
    (9,  1,  6,  1, '2026-03-02'),
    (10, 1,  7,  1, '2026-03-12'),
    (11, 2,  1,  1, '2026-03-25'),
    (12, 2,  5,  1, '2026-03-28'),
    (13, 2,  7,  1, '2026-04-01'),
    (14, 3,  2,  1, '2026-04-15'),
    (15, 3,  6,  0, '2026-04-30'),
    (16, 3,  8,  1, '2026-04-24'),
    (17, 4,  1,  1, '2026-06-01'),
    (18, 4,  3,  1, '2026-06-03'),
    (19, 4,  9,  1, '2026-06-15'),
    (20, 4,  10, 0, '2026-07-09'),
    (21, 9,  5,  1, '2026-07-20'),
    (22, 9,  8,  1, '2026-07-22'),
    (23, 9,  10, 1, '2026-07-25'),
    (24, 7,  2,  1, '2026-08-10'),
    (25, 7,  9,  1, '2026-08-12'),
    (26, 7,  3,  1, '2026-08-20'),
    (27, 6,  4,  1, '2026-09-20'),
    (28, 6,  11, 1, '2026-09-30'),
    (29, 6,  12, 0, '2026-10-15'),
    (30, 10, 1,  1, '2026-10-01'),
    (31, 10, 7,  1, '2026-10-18'),
    (32, 11, 3,  0, '2026-11-20'),
    (33, 11, 11, 1, '2026-11-25');
