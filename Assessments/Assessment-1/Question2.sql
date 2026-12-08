use CompanyDB;
alter table employees add Email varchar(100);
alter table employees add joining_date Date;
select*from employees;
alter table employees modify Employee_name varchar(100);
alter table employees rename column department to Department_name;
describe employees;