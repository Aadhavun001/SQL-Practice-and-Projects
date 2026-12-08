create database CompanyDB;
use companydb;
create table Employees(Employee_ID int,Employee_Name varchar(50),Age int,Department varchar(30),Salary decimal(10,2));
INSERT INTO Employees VALUES(1,'Arun',25,'IT',35000),(2,'Priya',28,'HR',40000),(3,'Karthik',30,'Finance',45000),(4,'Divya',26,'Marketing',38000),(5,'Rahul',32,'Sales',50000);
select* from employees;
