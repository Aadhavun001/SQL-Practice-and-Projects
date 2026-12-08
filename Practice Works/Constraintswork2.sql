create database StudentDB;
use studentdb;
create table department(Dept_ID int primary key,Dept_Name varchar(50) not null);
insert into Department values(101,'Computer science'),(102,'Commerce'),(103,'Mathematics'),(104,'physics'),(105,'Chemistry');
create table Studenttable(Student_ID int AUTO_INCREMENT PRIMARY KEY,Student_Name VARCHAR(50) NOT NULL UNIQUE,Age INT CHECK (age<=18),City VARCHAR(30) DEFAULT 'Coimbatore',Dept_ID INT,Foreign KEY(Dept_ID) REFERENCES department(Dept_ID));
insert into Studenttable(Student_Name,Age,City,Dept_ID) VALUES ('Arun',11,'Chennai',101),('Priya',12,'Coimbatore',102),('Shriya',13,'Kerala',103),('Kalai',14,'Madurai',104),('Rahul',15,'Trichy',105);
select* from studenttable;
select* from department;