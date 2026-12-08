create database practice_db;
use practice_db;
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    age INT
);
INSERT INTO students (name, age)
VALUES ('Aadhav', 24);
select* from students;
UPDATE students
SET name = 'Aadhavun'
WHERE name = 'Aadhav';
select* from students;
select* from students;
