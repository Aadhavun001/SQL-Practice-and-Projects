CREATE DATABASE cte_practice;
USE cte_practice;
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

#single cte
#Find employees whose salary is greater than 50000 using a CTE
WITH employee_cte AS (SELECT emp_id, emp_name, salary FROM employees WHERE salary > 50000)
SELECT* FROM employee_cte;

#Find the average salary of all employees using a CTE
WITH average_salary AS (SELECT AVG(salary) AS avg_salary FROM employees)
SELECT* FROM average_salary;

#multiple cte
#display the departments whose average salary is greater than 50000 and show the number of employees in those departments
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