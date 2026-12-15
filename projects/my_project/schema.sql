/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */
CREATE TABLE trail_guide (
    guide_id         INTEGER PRIMARY KEY,
    guide_name       TEXT NOT NULL,
    guide_phone      TEXT,
    guide_years_exp  INTEGER NOT NULL DEFAULT 0
);

-- each trip once, pointing at the one guide who leads it
CREATE TABLE offroad_trip (
    trip_id    INTEGER PRIMARY KEY,
    location   TEXT NOT NULL,
    trip_date  TEXT NOT NULL,
    trip_fee   REAL NOT NULL,
    guide_id   INTEGER NOT NULL,
    FOREIGN KEY (guide_id) REFERENCES trail_guide(guide_id)
);

-- each member once. The email must be unique so nobody joins twice
CREATE TABLE member (
    member_id     INTEGER PRIMARY KEY,
    member_name   TEXT NOT NULL,
    date_joined   TEXT NOT NULL,
    member_email  TEXT NOT NULL UNIQUE
);

-- each time a member signs up for a trip. paid is 0 (no) or 1 (yes) because SQLite has no BOOLEAN
CREATE TABLE signup (
    signup_id    INTEGER PRIMARY KEY,
    trip_id      INTEGER NOT NULL,
    member_id    INTEGER NOT NULL,
    paid         INTEGER NOT NULL DEFAULT 0 CHECK (paid IN (0, 1)),
    signup_date  TEXT NOT NULL,
    FOREIGN KEY (trip_id)   REFERENCES offroad_trip(trip_id),
    FOREIGN KEY (member_id) REFERENCES member(member_id),
    UNIQUE (trip_id, member_id)
);

-- each trip joined to its guide's name once, so other queries stay short
CREATE VIEW trip_catalog AS
SELECT t.trip_id,
       t.location,
       t.trip_date,
       t.trip_fee,
       g.guide_name
FROM offroad_trip t
JOIN trail_guide g ON g.guide_id = t.guide_id;

-- refuse a new trip whose fee is below zero
CREATE TRIGGER check_trip_fee
BEFORE INSERT ON offroad_trip
FOR EACH ROW
WHEN NEW.trip_fee < 0
BEGIN
    SELECT RAISE(ABORT, 'Trip fee cannot be negative');
END;
