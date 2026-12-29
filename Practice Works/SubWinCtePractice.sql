#1.tables and records
CREATE DATABASE SWC_practice;
USE swc_practice;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Sales'),
(4, 'Finance'),
(5, 'Marketing');

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT,
    manager_id INT,
    experience INT,
    city VARCHAR(50)
);

INSERT INTO Employees VALUES
(101, 'Arun', 50000, 2, NULL, 5, 'Chennai'),
(102, 'Priya', 60000, 2, 101, 7, 'Bangalore'),
(103, 'Kumar', 35000, 1, 101, 3, 'Chennai'),
(104, 'Divya', 75000, 3, NULL, 8, 'Mumbai'),
(105, 'Ravi', 45000, 3, 104, 4, 'Chennai'),
(106, 'Sneha', 80000, 4, NULL, 9, 'Bangalore'),
(107, 'Vijay', 55000, 2, 101, 6, 'Mumbai'),
(108, 'Meena', 40000, 1, 103, 2, 'Chennai'),
(109, 'Ajay', 65000, 4, 106, 7, 'Mumbai'),
(110, 'Nisha', 30000, 5, NULL, 1, 'Bangalore');

SELECT * FROM Departments;
SELECT * FROM Employees;

#2.subquery 
SELECT emp_id, emp_name, salary FROM Employees WHERE salary > (SELECT AVG(salary)FROM Employees); #!
SELECT emp_name, salary FROM Employees WHERE salary = (SELECT MAX(salary)FROM Employees); #2
SELECT emp_name, salary, dept_id FROM Employees WHERE dept_id = (SELECT dept_id FROM Departments WHERE dept_name = 'IT'); #3
SELECT emp_name, dept_id, salary FROM Employees e WHERE salary > (SELECT AVG(salary)FROM Employees WHERE dept_id = e.dept_id); #4
SELECT MAX(salary) AS second_highest_salary FROM Employees WHERE salary < (SELECT MAX(salary) FROM Employees); #5
#6
SELECT
    e.emp_name AS employee_name,
    e.salary AS employee_salary,
    m.emp_name AS manager_name,
    m.salary AS manager_salary
FROM Employees e
JOIN Employees m
    ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;
#7
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS employee_count
FROM Departments d
LEFT JOIN Employees e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING COUNT(e.emp_id) > (
    SELECT AVG(dept_count)
    FROM (
        SELECT COUNT(*) AS dept_count
        FROM Employees
        GROUP BY dept_id
    ) AS department_counts
);

#window
SELECT emp_name,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS row_num
FROM Employees; #8

SELECT
    emp_name,
    dept_id,
    salary,
    RANK() OVER (
        PARTITION BY dept_id
        ORDER BY salary DESC
    ) AS salary_rank
FROM Employees; #9

SELECT emp_name, dept_id, salary
FROM (
    SELECT
        emp_name,
        dept_id,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY dept_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM Employees
) AS ranked_employees
WHERE salary_rank = 1; #10

SELECT
    emp_id,
    emp_name,
    salary,
    SUM(salary) OVER (
        ORDER BY emp_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM Employees; #11

SELECT
    emp_name,
    salary,
    LAG(salary) OVER (
        ORDER BY emp_id
    ) AS previous_salary
FROM Employees; #12

SELECT
    emp_name,
    salary,
    LEAD(salary) OVER (
        ORDER BY emp_id
    ) AS next_salary
FROM Employees; #13

SELECT
    emp_name,
    salary,
    dept_id,
    AVG(salary) OVER (
        PARTITION BY dept_id
    ) AS department_average_salary
FROM Employees; #14

#cte

#15
WITH employee_cte AS (
    SELECT emp_name, salary
    FROM Employees
    WHERE salary > 50000
)
SELECT *
FROM employee_cte;

#16
WITH department_average AS (
    SELECT
        dept_id,
        AVG(salary) AS avg_salary
    FROM Employees
    GROUP BY dept_id
)
SELECT
    d.dept_name,
    a.avg_salary
FROM department_average a
JOIN Departments d
    ON a.dept_id = d.dept_id
WHERE a.avg_salary > 50000;

#17
WITH employee_rank AS (
    SELECT
        emp_name,
        salary,
        DENSE_RANK() OVER (
            ORDER BY salary DESC
        ) AS salary_rank
    FROM Employees
)
SELECT *
FROM employee_rank
WHERE salary_rank <= 3;

#18
WITH experienced_employees AS (
    SELECT emp_name, experience
    FROM Employees
    WHERE experience > 5
)
SELECT *
FROM experienced_employees;

#19
WITH department_average AS (
    SELECT
        dept_id,
        AVG(salary) AS avg_salary
    FROM Employees
    GROUP BY dept_id
)
SELECT
    e.emp_name,
    d.dept_name,
    e.salary
FROM Employees e
JOIN department_average a
    ON e.dept_id = a.dept_id
JOIN Departments d
    ON e.dept_id = d.dept_id
WHERE e.salary > a.avg_salary;

#20
WITH department_total AS (
    SELECT
        dept_id,
        SUM(salary) AS total_salary
    FROM Employees
    GROUP BY dept_id
),
average_department_salary AS (
    SELECT AVG(total_salary) AS avg_department_salary
    FROM department_total
)
SELECT
    d.dept_name,
    dt.total_salary,
    a.avg_department_salary
FROM department_total dt
JOIN Departments d
    ON dt.dept_id = d.dept_id
CROSS JOIN average_department_salary a
WHERE dt.total_salary > a.avg_department_salary;
