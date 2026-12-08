USE CompanyDB1;
CREATE TABLE Students(
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Age INT,
    Course VARCHAR(50),
    Marks INT CHECK (Marks BETWEEN 0 AND 100),
    City VARCHAR(30)
);
INSERT INTO Students VALUES
(101,'Arun',20,'BCA',85,'Chennai'),
(102,'Priya',21,'BSc',92,'Coimbatore'),
(103,'Karthik',22,'BCA',75,'Chennai'),
(104,'Divya',20,'BCom',88,'Salem'),
(105,'Rahul',23,'BSc',65,'Chennai');
SELECT* FROM Students WHERE Marks >80;
SELECT* FROM Students WHERE City ='Chennai';
SELECT* FROM Students WHERE Student_Name LIKE 'A%';