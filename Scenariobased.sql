CREATE DATABASE CompanyDB2;
USE CompanyDB2;
CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >=18),
    Department VARCHAR(30) DEFAULT 'Not Assigned',
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    City VARCHAR(30),
    Joining_Date DATE
);
INSERT INTO Employees VALUES
(101,'Aadhi',24,'IT',35000,'Chennai','2023-01-10'),
(102,'Navin',26,'HR',40000,'Coimbatore','2022-05-15'),
(103,'Revanth',28,'Finance',45000,'Madurai','2021-03-20'),
(104,'Ashwath',23,'IT',32000,'Chennai','2023-07-12'),
(105,'Umaith',30,'Sales', 28000,'Salem','2020-08-25'),
(106,'Sabari',25,'IT', 50000,'Chennai','2022-11-05'),
(107,'Vijay',32,'HR', 38000,'Trichy','2019-06-18'),
(108,'Iniya',27,'Finance',55000,'Chennai','2021-09-14'),
(109,'Sujay',29,'Sales',30000,'Coimbatore','2020-02-10'),
(110,'Anisha',24,'IT',42000,'Chennai','2023-04-22');
UPDATE Employees SET Salary =35000 WHERE Employee_ID =105;
SELECT* FROM Employees;
DELETE FROM Employees WHERE Employee_ID =110;
SELECT* FROM employees;
SELECT* FROM Employees WHERE Salary >30000;
SELECT* FROM Employees WHERE Department ='IT' AND City ='Chennai';
SELECT* FROM Employees ORDER BY Salary DESC;
SELECT Department,COUNT(*) AS Total_Employees FROM Employees GROUP BY Department;
SELECT MAX(Salary) AS Maximum_Salary,MIN(Salary) AS Minimum_Salary,AVG(Salary) AS Average_Salary FROM Employees;
SELECT Department,AVG(Salary) AS Average_Salary FROM Employees GROUP BY Department HAVING AVG(Salary) >35000;
SELECT* FROM Employees ORDER BY Salary DESC LIMIT 3;
