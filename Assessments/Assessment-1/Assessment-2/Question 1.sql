CREATE DATABASE CollegeDB;
USE CollegeDB;
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    hod_name VARCHAR(50),
    location VARCHAR(50)
);
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    dept_id INT,
    marks INT,
    admission_date DATE,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);
INSERT INTO Departments VALUES
(101, 'Computer Science', 'Arun Kumar', 'Block A'),
(102, 'Information Technology', 'Priya', 'Block B'),
(103, 'Electronics', 'Karthik', 'Block C'),
(104, 'Mechanical', 'Ramesh', 'Block D'),
(105, 'Commerce', 'Divya', 'Block E');
INSERT INTO Students VALUES
(1, 'Arun', 21, 'Male', 'Chennai', 101, 92, '2025-06-10'),
(2, 'Priya', 22, 'Female', 'Bangalore', 102, 85, '2025-06-12'),
(3, 'Kavin', 20, 'Male', 'Chennai', 101, 76, '2025-06-15'),
(4, 'Divya', 21, 'Female', 'Madurai', 103, 89, '2025-06-18'),
(5, 'Rahul', 23, 'Male', 'Coimbatore', 104, 65, '2025-06-20'),
(6, 'Sneha', 20, 'Female', 'Chennai', 102, 95, '2025-06-22'),
(7, 'Vijay', 22, 'Male', 'Salem', 105, 55, '2025-06-25'),
(8, 'Meena', 21, 'Female', 'Bangalore', 103, 82, '2025-06-28'),
(9, 'Ajay', 23, 'Male', 'Madurai', 101, 45, '2025-07-01'),
(10, 'Nisha', 20, 'Female', 'Chennai', 105, 88, '2025-07-05');

select* from students;
SELECT student_name, city, marks FROM Students;
SELECT DISTINCT city FROM Students;
SELECT* FROM Students WHERE marks > 80;
SELECT* FROM Students WHERE marks BETWEEN 60 AND 90;
SELECT* FROM Students WHERE city IN ('Chennai', 'Bangalore');
SELECT* FROM Students WHERE student_name LIKE 'A%';
SELECT* FROM Students WHERE student_name LIKE 'i%';
SELECT* FROM Students ORDER BY marks DESC;
SELECT COUNT(*) AS Total_Students FROM Students;
SELECT AVG(marks) AS Average_Marks,MAX(marks) AS Maximum_Marks,MIN(marks) AS Minimum_Marks FROM Students;
SELECT city, COUNT(*) AS Total_Students FROM Students GROUP BY city;
SELECT d.dept_name, COUNT(s.student_id) AS Total_Students FROM Departments d INNER JOIN Students s ON d.dept_id = s.dept_id GROUP BY d.dept_id, d.dept_name HAVING COUNT(s.student_id) > 1;
SELECT UPPER(student_name) AS Student_Name FROM Students;
SELECT s.student_name, d.dept_name FROM Students s INNER JOIN Departments d ON s.dept_id = d.dept_id;
SELECT d.dept_id,d.dept_name,s.student_name FROM Departments d LEFT JOIN Students s ON d.dept_id = s.dept_id;
SELECT student_name AS Student_Name, marks AS Total_Marks FROM Students;







