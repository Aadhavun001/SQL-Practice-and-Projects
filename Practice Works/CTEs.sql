
CREATE DATABASE cte_practice;

USE cte_practice;
#A Common Table Expression (CTE) is a temporary named result set that we can define using the WITH keyword and use within a SQL statement.

/*WITH cte_name AS (
    SELECT column1, column2
    FROM table_name
    WHERE condition
)
SELECT *
FROM cte_name;*/


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    experience INT
);

INSERT INTO employees
(emp_id, emp_name, department, salary, experience)
VALUES
(101, 'Arun', 'IT', 60000, 3),
(102, 'Priya', 'HR', 45000, 2),
(103, 'Karthik', 'IT', 75000, 5),
(104, 'Divya', 'Finance', 55000, 4),
(105, 'Suresh', 'HR', 40000, 1),
(106, 'Meena', 'Finance', 80000, 6),
(107, 'Rahul', 'IT', 50000, 2),
(108, 'Anitha', 'Finance', 65000, 3);

SELECT * FROM employees;

#Display all employees whose salary is greater than 50,000 using a CTE.

WITH employee_cte AS (
    SELECT emp_id, emp_name, salary
    FROM employees
    WHERE salary > 50000
)
SELECT *
FROM employee_cte;

#Find the average salary of all employees using a CTE.
WITH average_salary AS (
    SELECT AVG(salary) AS avg_salary
    FROM employees
)
SELECT *
FROM average_salary;

with avg_salary as (select avg(salary) as avg_tt from employees) select emp_name,emp_id,salary from employees
where salary >(select avg_tt from avg_salary);


#Multiple CTEs
#Display the departments whose average salary is greater than 50,000 and show the number of employees in those departments.

WITH department_avg AS (
    SELECT department,
           AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
),
department_count AS (
    SELECT department,
           COUNT(*) AS employee_count
    FROM employees
    GROUP BY department
)
SELECT d.department,
       d.avg_salary,
       c.employee_count
FROM department_avg d
JOIN department_count c
ON d.department = c.department
WHERE d.avg_salary > 50000;

#Recursive CTE
/*A Recursive CTE is a Common Table Expression that refers to itself repeatedly to generate or 
process data until a termination condition is reached.*/

/*WITH RECURSIVE cte_name AS (
    -- Anchor member
    SELECT initial_value

    UNION ALL

    -- Recursive member
    SELECT next_value
    FROM cte_name
    WHERE condition
)
SELECT *
FROM cte_name;*/

CREATE TABLE employee_hierarchy (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT
);

INSERT INTO employee_hierarchy
(emp_id, emp_name, manager_id)
VALUES
(1, 'David', NULL),
(2, 'Arun', 1),
(3, 'Priya', 1),
(4, 'Karthik', 2),
(5, 'Divya', 2),
(6, 'Rahul', 3);

SELECT * FROM employee_hierarchy;

WITH RECURSIVE employee_cte AS (
    SELECT emp_id,
           emp_name,
           manager_id,
           1 AS level
    FROM employee_hierarchy
    WHERE manager_id IS NULL

    UNION ALL

    SELECT e.emp_id,
           e.emp_name,
           e.manager_id,
           c.level + 1
    FROM employee_hierarchy e
    JOIN employee_cte c
        ON e.manager_id = c.emp_id
)
SELECT *FROM employee_cte;

