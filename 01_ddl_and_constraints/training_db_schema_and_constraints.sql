-- DDL: training_db schema, constraints, and foreign key setup

CREATE DATABASE IF NOT EXISTS training_db;
USE training_db;

CREATE TABLE IF NOT EXISTS instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    years_experience INT NOT NULL CHECK (years_experience >= 0)
);

CREATE TABLE IF NOT EXISTS workshops (
    workshop_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    instructor_id INT NOT NULL,
    max_seats INT NOT NULL CHECK (max_seats > 0),
    CONSTRAINT fk_workshops_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);