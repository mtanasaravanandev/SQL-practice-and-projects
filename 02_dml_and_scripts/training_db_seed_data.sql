-- DML & Script Execution: parent-to-child order and sample data inserts

USE training_db;

-- Drop child table before parent table when resetting schema/data
DROP TABLE IF EXISTS workshops;
DROP TABLE IF EXISTS instructors;

CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    years_experience INT NOT NULL CHECK (years_experience >= 0)
);

CREATE TABLE workshops (
    workshop_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    instructor_id INT NOT NULL,
    max_seats INT NOT NULL CHECK (max_seats > 0),
    CONSTRAINT fk_workshops_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

INSERT INTO instructors (full_name, email, years_experience)
VALUES
    ('Hannah Lim', 'hannah.lim@example.com', 6),
    ('David Tan', 'david.tan@example.com', 4);

INSERT INTO workshops (title, instructor_id, max_seats)
VALUES
    ('SQL Foundations & DDL', 1, 25),
    ('Filtering, Grouping & Aggregations', 2, 30);