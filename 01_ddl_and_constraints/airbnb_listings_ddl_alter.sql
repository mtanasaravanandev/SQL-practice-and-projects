-- DDL: airbnb_listings table creation, ALTER TABLE drills, and cleanup commands

CREATE DATABASE IF NOT EXISTS airbnb_portfolio;
USE airbnb_portfolio;

CREATE TABLE IF NOT EXISTS airbnb_listings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    number_of_rooms INT NOT NULL,
    year_listed YEAR NOT NULL
);

-- ALTER TABLE practice (ADD, MODIFY, DROP)
-- ALTER TABLE airbnb_listings ADD COLUMN nightly_rate DECIMAL(8, 2);
-- ALTER TABLE airbnb_listings MODIFY COLUMN nightly_rate DECIMAL(10, 2) NOT NULL;
-- ALTER TABLE airbnb_listings DROP COLUMN nightly_rate;

-- Cleanup reference (run only when intended)
-- TRUNCATE TABLE airbnb_listings; -- Clears all rows, keeps table structure
-- DROP TABLE IF EXISTS airbnb_listings; -- Deletes table and structure