create database TrainingDB;
use trainingdb;
create table Courses (Course_ID int,Course_Name varchar(50),Duration int,Course_Fee decimal(10,2));
INSERT INTO Courses VALUES(1,'Python',3,5000.00),(2,'Java',4,7000.00),(3,'SQL',2,3000.00),(4,'Web Development',6,10000.00),(5,'Data Science',5,12000.00);
select*from courses;
rename table Courses to Course_Details;
select*from Course_details;
alter table Course_Details add Trainer_Name varchar(50);
select*from Course_details;
create table Old_Courses (
    Course_ID int,
    Course_Name varchar(50),
    Duration int,
    Course_Fee decimal(10,2)
);
select* from Old_Courses;
truncate table old_courses;
select* from Old_Courses;
drop table old_courses;
describe Course_details;
select* from course_details;

