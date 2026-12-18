-- Portfolio Mini Scenario: airbnb_listings Review
-- Includes Task 1 fixes (DEFAULT 100.00), Task 3 fixes (BETWEEN 2017 AND 2021 + DESC),
-- Task 4 (COUNT(*) >= 2 for countries with at least 2 listings), and Task 5 comment.

USE airbnb_portfolio;

-- Task 1: Add nightly_rate column with NOT NULL and default 100.00
ALTER TABLE airbnb_listings
ADD COLUMN nightly_rate DECIMAL(8, 2) NOT NULL DEFAULT 100.00;

-- Task 2: Insert Kyoto listing
INSERT INTO airbnb_listings (id, city, country, number_of_rooms, year_listed, nightly_rate)
VALUES (7, 'Kyoto', 'Japan', 3, 2020, 140.00);

-- Task 3: Cities containing 'o', listed 2017-2021, newest first
SELECT city, year_listed
FROM airbnb_listings
WHERE city LIKE '%o%'
  AND year_listed BETWEEN 2017 AND 2021
ORDER BY year_listed DESC;

-- Task 4: Countries with at least 2 listings, plus listing count and total rooms
SELECT
    country,
    COUNT(*) AS listing_count,
    SUM(number_of_rooms) AS total_rooms
FROM airbnb_listings
GROUP BY country
HAVING COUNT(*) >= 2;

-- Task 5: TRUNCATE TABLE removes all rows while keeping the table structure; DROP TABLE deletes the entire table and its structure.