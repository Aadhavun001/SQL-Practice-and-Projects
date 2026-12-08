USE CompanyDB1;
CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2) CHECK (Price > 0),
    Stock INT DEFAULT 10
);
INSERT INTO Products VALUES
(1,'Laptop','Electronics',55000,10),
(2,'Keyboard','Electronics',1500,15),
(3,'Chair','Furniture',1800,4),
(4,'Table','Furniture',3500,8),
(5,'Mouse','Electronics',700,3);
SELECT* FROM Products WHERE Price BETWEEN 500 AND 2000;
SELECT* FROM Products WHERE Category IN ('Electronics','Furniture');
SELECT* FROM Products WHERE Stock <5;
UPDATE Products SET Price =1800 WHERE Product_ID =2;
DELETE FROM Products WHERE Product_ID =4;
SELECT* FROM Products;