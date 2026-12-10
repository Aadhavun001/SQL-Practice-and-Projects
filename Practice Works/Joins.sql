CREATE DATABASE join_demo;
USE join_demo;
CREATE TABLE departments(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
CREATE TABLE employees(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT
);
INSERT INTO departments VALUES (1, 'HR'),(2, 'IT'),(3, 'Finance'),(4, 'Marketing'),(5, 'Sales');
INSERT INTO employees VALUES (101, 'Arjun', 1),(102, 'Reena', 2),(103, 'Theju', 2),(104, 'Radhi', 3),(105, 'Rocky', NULL);
SELECT e.emp_id, e.emp_name,d.dept_name from employees e INNER JOIN departments d on e.dept_id=d.dept_id;
SELECT e.emp_id, e.emp_name,d.dept_name FROM employees e LEFT JOIN departments d ON e.dept_id = d.dept_id;
SELECT e.emp_id, e.emp_name,d.dept_name FROM employees e RIGHT JOIN departments d ON e.dept_id = d.dept_id;
SELECT emp_name AS Name FROM employees UNION SELECT dept_name AS Name FROM departments;
CREATE TABLE staff ( 
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(50),
    manager_id INT
);
INSERT INTO staff VALUES
(1, 'Rajesh', NULL),
(2, 'Suresh', 1),
(3, 'Reena', 1),
(4, 'Karthi', 2),
(5, 'Joel', 3);
SELECT* FROM staff;
SELECT s.staff_name AS employees,m.staff_name AS manager from staff s LEFT JOIN staff m ON s.manager_id = m.staff_id;
CREATE TABLE colors (
    color_id INT PRIMARY KEY,
    color_name VARCHAR(30)
);
INSERT INTO colors VALUES
(1, 'Red'),
(2, 'Blue'),
(3, 'Green'),
(4, 'Yellow'),
(5, 'Purple');
CREATE TABLE sizes (
    size_id INT PRIMARY KEY,
    size_name VARCHAR(30)
);
INSERT INTO sizes VALUES
(1, 'S'),
(2, 'M'),
(3, 'L'),
(4, 'XL'),
(5, 'XXL');
SELECT *FROM colors;
SELECT *FROM sizes;
SELECT c.color_name, s.size_name FROM colors c CROSS JOIN sizes s;