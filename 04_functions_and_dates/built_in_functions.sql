/*
  File: 04_functions_and_dates/built_in_functions.sql
  Topic: Built-in string, numeric, and aggregate functions
  Target: airbnb_listings (MySQL)
*/

-- 1. Context setup
CREATE DATABASE IF NOT EXISTS airbnb_portfolio;
USE airbnb_portfolio;

-- 2. Exercise 1: String functions (formatting without mutating data)
SELECT
    city,
    LOWER(country) AS country_lower,
    CONCAT(city, ', ', country) AS country_label
FROM airbnb_listings;

-- 3. Exercise 2: Table-wide numeric & aggregate summary
SELECT
    ROUND(AVG(number_of_rooms), 1) AS avg_rooms,
    MIN(number_of_rooms) AS min_rooms,
    MAX(number_of_rooms) AS max_rooms
FROM airbnb_listings;

-- 4. Exercise 3: Grouped summary (matches non-aggregated columns to GROUP BY)
SELECT
    country,
    ROUND(AVG(number_of_rooms), 1) AS avg_rooms,
    MIN(number_of_rooms) AS min_rooms,
    MAX(number_of_rooms) AS max_rooms
FROM airbnb_listings
GROUP BY country;

-- 5. Safe reference (keep commented unless testing resets)
-- TRUNCATE TABLE airbnb_listings;