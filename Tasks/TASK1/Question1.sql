CREATE DATABASE CompanyDB1;
USE CompanyDB1;
CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50) NOT NULL,
    Age INT,
    Department VARCHAR(30),
    Salary DECIMAL(10,2),
    Email VARCHAR(100) NOT NULL
);
INSERT INTO Employees VALUES
(1,'Arun',24,'IT',35000.00,'arun@gmail.com'),
(2,'Priya',25,'HR',28000.00,'priya@gmail.com'),
(3,'Karthik',26,'Finance',45000.00,'karthik@gmail.com'),
(4,'Divya',23,'Marketing',32000.00,'divya@gmail.com'),
(5,'Rahul',28,'Sales',25000.00,'rahul@gmail.com');
SELECT* FROM Employees;
SELECT* FROM Employees WHERE Salary >30000;