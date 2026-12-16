CREATE DATABASE rr;
USE rr;
CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(30),
    Department VARCHAR(30),
    Salary INT
);
INSERT INTO Employees VALUES
(101, 'Arun','IT',50000),
(102, 'Priya','HR',30000),
(103, 'Kumar','Finance',45000),
(104, 'Divya','IT',60000),
(105, 'Ravi','HR',35000),
(106, 'Sneha','Finance',40000),
(107, 'Manoj','IT',55000);

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(30)
);

INSERT INTO Departments VALUES
(1, 'IT'),
(2,'IT'),
(3,'Finance');

SELECT* FROM Employees;
SELECT* FROM Departments;
SELECT Emp_Name, Salary FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees);

#multiple row subquery(in,any,all)
#find employees who belongs to hr or it 
#in
SELECT emp_name,department from Employees where Department IN("IT","HR");
#any   
#find employee whos salary is greater than any Employee in HR Department
select* from employees where salary > ANY (select salary from employees where department = 'hr');
#all
select* from employees where salary > ALL (select salary from employees where department = 'hr');
#find employees where salary is less than atleast 1 employee in IT department
SELECT* FROM Employees WHERE Salary < ANY( SELECT Salary FROM Employees WHERE Department = 'IT');
#find employess who work in the same department as manoj
SELECT* FROM Employees WHERE Department IN (SELECT Department FROM Employees WHERE Emp_Name = 'Manoj');









