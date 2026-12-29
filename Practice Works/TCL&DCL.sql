CREATE DATABASE tcl;
USE tcl;

CREATE TABLE tcl (
    id INT,
    name VARCHAR(100),
    salary INT
);

INSERT INTO tcl VALUES
(1, 'sameer', 50000),
(2, 'hari', 70000),
(3, 'pooja', 40000),
(4, 'sanjay', 80000),
(5, 'keerthana', 20000);

SELECT * FROM tcl;

START TRANSACTION;

UPDATE tcl SET salary = 2000 WHERE id = 1;

SELECT * FROM tcl;

ROLLBACK;

START TRANSACTION;

UPDATE tcl SET salary = 2000 WHERE id = 2;

SELECT * FROM tcl;

COMMIT;

USE tcl;

START TRANSACTION;

UPDATE tcl SET salary = 3000 WHERE id = 1;

SAVEPOINT s1;

UPDATE tcl SET salary = 5000 WHERE id = 2;

SAVEPOINT s2;

UPDATE tcl SET salary = 6000 WHERE id = 3;

SAVEPOINT s3;

ROLLBACK TO SAVEPOINT s3;

SELECT * FROM tcl;

COMMIT;


USE CompanyDB4;

SELECT * FROM Employee;

LOCK TABLES Employee READ;

SELECT * FROM Employee;

UNLOCK TABLES;


LOCK TABLES Employee WRITE;

UPDATE Employee SET salary = 2000 WHERE emp_name = 'Arun';

SELECT * FROM Employee;

UNLOCK TABLES;


CREATE USER 'aadhavun'@'localhost'
IDENTIFIED BY 'aadhavun123';

#GRANT PERMISSION
GRANT SELECT
ON CompanyDB4.Employee
TO 'aadhavun'@'localhost';

#REVOKE PERMISSION
REVOKE SELECT
ON CompanyDB4.Employee
FROM 'aadhavun'@'localhost';

#SHOW GRANTS
SHOW GRANTS FOR 'aadhavun'@'localhost';