-- DQL: SELECT, WHERE, LIKE, BETWEEN, ORDER BY, GROUP BY, and HAVING

USE airbnb_portfolio;

-- Cities ending with 'o'
SELECT *
FROM airbnb_listings
WHERE city LIKE '%o';

-- Listings between 2018 and 2021 (inclusive)
SELECT city, country, year_listed
FROM airbnb_listings
WHERE year_listed BETWEEN 2018 AND 2021;

-- Sort by number_of_rooms from highest to lowest
SELECT city, number_of_rooms
FROM airbnb_listings
ORDER BY number_of_rooms DESC;

-- Total rooms per country where total rooms > 5
SELECT country, SUM(number_of_rooms) AS total_rooms
FROM airbnb_listings
GROUP BY country
HAVING SUM(number_of_rooms) > 5;