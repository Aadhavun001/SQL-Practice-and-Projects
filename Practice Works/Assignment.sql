CREATE DATABASE CompanyDB4;
USE CompanyDB4;

CREATE TABLE Department (
    dept_id INT,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO Department VALUES
(101, 'HR', 'Chennai'),
(102, 'IT', 'Bangalore'),
(103, 'Finance', 'Mumbai'),
(104, 'Sales', 'Hyderabad'),
(105, 'Marketing', 'Delhi');

CREATE TABLE Employee (
    emp_id INT,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    manager_id INT
);

INSERT INTO Employee VALUES
(1, 'Arun', 45000, 101, NULL),
(2, 'Priya', 60000, 102, 1),
(3, 'Karthik', 55000, 102, 1),
(4, 'Divya', 35000, 103, 2),
(5, 'Rahul', 70000, 104, 2),
(6, 'Sneha', 50000, 101, 1),
(7, 'Vijay', 40000, NULL, 2),
(8, 'Meena', 80000, 105, 1);

CREATE TABLE Project (
    project_id INT,
    project_name VARCHAR(50),
    emp_id INT,
    budget INT
);

INSERT INTO Project VALUES
(201, 'Website Development', 2, 200000),
(202, 'Data Analysis', 3, 150000),
(203, 'Payroll System', 4, 100000),
(204, 'Sales Dashboard', 5, 180000),
(205, 'Marketing Campaign', 8, 120000),
(206, 'Mobile Application', 2, 250000);

SELECT * FROM Department;
SELECT * FROM Employee;
SELECT * FROM Project;

#QUESTION 1
SELECT d.dept_id, d.dept_name FROM Department d LEFT JOIN Employee e ON d.dept_id = e.dept_id WHERE e.emp_id IS NULL;

#QUESTION 2
SELECT
e.emp_name,
p.project_name,
p.budget FROM Employee e INNER JOIN Project p ON e.emp_id = p.emp_id;

#QUESTION 3
SELECT e.emp_id, e.emp_name FROM Employee e LEFT JOIN Project p ON e.emp_id = p.emp_id WHERE p.project_id IS NULL;

#QUESTION 4
SELECT p.project_name, e.emp_name FROM Project p LEFT JOIN Employee e ON p.emp_id = e.emp_id;

#QUESTION 5
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM Employee e LEFT JOIN Employee m ON e.manager_id = m.emp_id;

#QUESTION 6
SELECT
    e1.emp_name AS employee1,
    e2.emp_name AS employee2,
e1.dept_id FROM Employee e1 JOIN Employee e2 ON e1.dept_id = e2.dept_id WHERE e1.emp_id < e2.emp_id AND e1.dept_id IS NOT NULL;

#QUESTION 7
SELECT e.emp_name,d.dept_name FROM Employee e CROSS JOIN Department d;

#QUESTION 8
SELECT
    e.emp_name,
    d.dept_name,
    p.project_name
FROM Employee e LEFT JOIN Department d ON e.dept_id = d.dept_id LEFT JOIN Project p ON e.emp_id = p.emp_id;

#QUESTION 9
SELECT
e.emp_name,
e.salary,
e.dept_id
FROM Employee e JOIN Department d ON e.dept_id = d.dept_id WHERE d.dept_name = 'IT';

#QUESTION 10
SELECT
    d.dept_name,
    e.emp_name,
    e.salary
FROM Department d
LEFT JOIN Employee e
    ON d.dept_id = e.dept_id
ORDER BY d.dept_id;

#QUESTION 11
SELECT
    e.emp_name,
    COUNT(p.project_id) AS total_projects
FROM Employee e
JOIN Project p
    ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.emp_name
HAVING COUNT(p.project_id) > 1;

#QUESTION 12
SELECT
d.dept_name,
COUNT(e.emp_id) AS employee_count
FROM Department d
LEFT JOIN Employee e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING COUNT(e.emp_id) > (
SELECT AVG(department_count)
 FROM (SELECT COUNT(e2.emp_id) AS department_count FROM Department d2 LEFT JOIN Employee e2 ON d2.dept_id = e2.dept_id GROUP BY d2.dept_id) AS department_totals);

#QUESTION 13
SELECT emp_name, salary
FROM Employee
WHERE salary > ANY (
    SELECT e.salary
    FROM Employee e
    JOIN Department d
        ON e.dept_id = d.dept_id
    WHERE d.dept_name = 'HR'
);

#QUESTION 14
SELECT emp_name, salary
FROM Employee
WHERE salary > ALL (
    SELECT e.salary
    FROM Employee e
    JOIN Department d
        ON e.dept_id = d.dept_id
    WHERE d.dept_name = 'Finance'
);

#QUESTION 15
SELECT MAX(salary) AS second_highest_salary FROM Employee WHERE salary < (SELECT MAX(salary) FROM Employee);

#QUESTION 16
SELECT emp_name, salary, dept_id FROM Employee WHERE dept_id IN (SELECT DISTINCT dept_id FROM Employee WHERE salary > 60000);

#QUESTION 17
SELECT
e.emp_name,
e.dept_id,
e.salary
FROM Employee e
WHERE e.salary = (
SELECT MAX(e2.salary)
FROM Employee e2
WHERE e2.dept_id = e.dept_id);
