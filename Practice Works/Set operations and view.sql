USE companydb;
CREATE TABLE chennai_employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO chennai_employees VALUES
(101, 'Arun', 'IT', 45000),
(102, 'Priya', 'HR', 35000),
(103, 'Karthik', 'Sales', 40000),
(104, 'Divya', 'IT', 50000),
(105, 'Rahul', 'Finance', 42000);

SELECT * FROM chennai_employees;

CREATE TABLE bangalore_employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO bangalore_employees VALUES
(103, 'Karthik', 'Sales', 40000),
(104, 'Divya', 'IT', 50000),
(106, 'Vikram', 'Sales', 45000),
(107, 'Ananya', 'Finance', 48000),
(108, 'Kiran', 'IT', 60000);

SELECT * FROM bangalore_employees;

SELECT * FROM chennai_employees UNION SELECT * FROM bangalore_employees; #union
SELECT emp_id, emp_name FROM chennai_employees UNION SELECT emp_id, emp_name FROM bangalore_employees; #union with selected columns
SELECT * FROM chennai_employees EXCEPT SELECT * FROM bangalore_employees; #except
CREATE VIEW chennai_employees_view AS SELECT emp_id, department, salary FROM bangalore_employees; #create view
SELECT * FROM chennai_employees_view;
CREATE OR REPLACE VIEW chennai_employees_view AS SELECT emp_id, emp_name, department, salary FROM bangalore_employees; #replace the existing view
SELECT * FROM chennai_employees_view;
ALTER VIEW chennai_employees_view AS SELECT emp_id, department, salary, emp_name FROM chennai_employees; #alter the view
SELECT * FROM chennai_employees_view;
INSERT INTO chennai_employees_view(emp_id, emp_name, department, salary) VALUES (210, 'Raja', 'IT', 45000); #insert 
SELECT * FROM chennai_employees_view;
DELETE FROM chennai_employees_view WHERE emp_id = 210; #delete
SELECT * FROM chennai_employees_view;
UPDATE chennai_employees_view SET department = 'AIDS' WHERE emp_id = 104; #update
SELECT * FROM chennai_employees_view;


