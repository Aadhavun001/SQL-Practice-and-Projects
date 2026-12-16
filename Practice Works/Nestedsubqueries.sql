CREATE DATABASE NSQ;
use nsq;
CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(30),
    Department VARCHAR(30),
    Salary INT,
    Manager_ID INT
);
INSERT INTO Employees VALUES
(101, 'Arun', 'IT', 50000, 201),
(102, 'Priya', 'HR', 30000, 202),
(103, 'Kumar', 'Finance', 45000, 203),
(104, 'Divya', 'IT', 60000, 201),
(105, 'Ravi', 'HR', 35000, 202),
(106, 'Sneha', 'Finance', 40000, 203),
(107, 'Manoj', 'IT', 55000, 201),
(108, 'Meena', 'Sales', 32000, 204);
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(30),
    Location VARCHAR(30)
);
INSERT INTO Departments VALUES
(1, 'IT', 'Chennai'),
(2, 'HR', 'Madurai'),
(3, 'Finance', 'Bangalore'),
(4, 'Sales', 'Coimbatore');

#find employees earning more than the employee named priya........(single sub query)
SELECT* FROM employees WHERE salary > (SELECT Salary FROM employees WHERE emp_name = 'Priya');
#find employees earning the same salary as Arun
SELECT* FROM Employees WHERE Salary = (SELECT Salary FROM Employees WHERE Emp_Name = 'Arun');
#find employees earning less than the highest salary
SELECT * FROM Employees WHERE Salary < ( SELECT MAX(Salary) FROM Employees);

#find the employees who work in departments located in Chennai or Madurai. ......(multiple row subquery)
SELECT* FROM Employees WHERE Department IN (SELECT Dept_Name FROM Departments WHERE Location IN ('Chennai', 'Madurai'));
#find employees whose salary is greater than any employee in HR
SELECT* FROM Employees WHERE Salary > ANY (SELECT Salary FROM Employees WHERE Department = 'HR');
#find employees whose salary is greater than all employees in HR
SELECT* FROM Employees WHERE Salary > ALL (SELECT Salary FROM Employees WHERE Department = 'HR');

#find employees who work in departments located in chennai........(nested subquery)
SELECT* FROM Employees WHERE Department IN (SELECT Dept_Name FROM Departments WHERE Location = (SELECT Location FROM Departments WHERE Location = 'Chennai'));
#find employees whose earned more than the average salary of employees in the department with highest average salary
SELECT* FROM Employees WHERE Salary > (SELECT MAX(Avg_Salary)FROM (SELECT AVG(Salary) AS Avg_Salary FROM Employees GROUP BY Department) AS Department_Average);
#find employees earning more than the average salary of their own department
SELECT* FROM Employees e WHERE Salary > (SELECT AVG(Salary) FROM Employees WHERE Department = e.Department);