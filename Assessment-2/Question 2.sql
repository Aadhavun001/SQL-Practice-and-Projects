CREATE DATABASE ShoppingDB;
USE ShoppingDB;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    phone VARCHAR(15),
    registration_date DATE
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Chennai', '9876543210', '2025-01-10'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Bangalore', '9876543211', '2025-02-15'),
(3, 'Rahul Raj', 'rahul@gmail.com', 'Chennai', '9876543212', '2025-03-20'),
(4, 'Sneha Devi', 'sneha@gmail.com', 'Madurai', '9876543213', '2025-04-05'),
(5, 'Karthik S', 'karthik@gmail.com', 'Coimbatore', '9876543214', '2025-05-12'),
(6, 'Meena R', 'meena@gmail.com', 'Chennai', '9876543215', '2025-06-18'),
(7, 'Vijay Kumar', 'vijay@gmail.com', 'Salem', '9876543216', '2025-07-22'),
(8, 'Divya S', 'divya@gmail.com', 'Bangalore', '9876543217', '2025-08-10');
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000, 10),
(102, 'Mouse', 'Accessories', 500, 50),
(103, 'Keyboard', 'Accessories', 1200, 30),
(104, 'Mobile', 'Electronics', 25000, 15),
(105, 'Headphones', 'Electronics', 2000, 25),
(106, 'Chair', 'Furniture', 4500, 12),
(107, 'Table', 'Furniture', 7000, 8),
(108, 'USB Cable', 'Accessories', 300, 100);
INSERT INTO Orders VALUES
(1001, 1, '2025-09-01', 'Delivered', 55500),
(1002, 2, '2025-09-03', 'Pending', 1200),
(1003, 3, '2025-09-05', 'Delivered', 25000),
(1004, 1, '2025-09-10', 'Shipped', 2000),
(1005, 4, '2025-09-12', 'Cancelled', 4500),
(1006, 5, '2025-09-15', 'Delivered', 7000),
(1007, 6, '2025-09-18', 'Pending', 300),
(1008, 2, '2025-09-20', 'Delivered', 55000);
INSERT INTO Order_Items VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 102, 1, 500),
(3, 1002, 103, 1, 1200),
(4, 1003, 104, 1, 25000),
(5, 1004, 105, 1, 2000),
(6, 1005, 106, 1, 4500),
(7, 1006, 107, 1, 7000),
(8, 1007, 108, 1, 300),
(9, 1008, 101, 1, 55000);

SELECT * FROM Customers;
SELECT DISTINCT city FROM Customers;
SELECT* FROM Customers WHERE customer_name LIKE 'A%';

SELECT* FROM Products WHERE price BETWEEN 1000 AND 10000;
SELECT* FROM Products WHERE category IN ('Electronics', 'Furniture');
SELECT* FROM Products WHERE stock >= 15;
SELECT* FROM Products ORDER BY price DESC;

SELECT UPPER(customer_name) AS Customer_Name FROM Customers;
SELECT CONCAT(customer_name, ' - ', email) AS Customer_Details FROM Customers;
SELECT product_name, LEFT(product_name, 3) AS First_Three_Characters FROM Products;
SELECT customer_name, LENGTH(customer_name) AS Name_Length FROM Customers;
SELECT TRIM(customer_name) AS Customer_Name FROM Customers;
SELECT product_name,REPLACE(category, 'Electronics', 'Electronic Items') AS Updated_Category FROM Products;
SELECT product_name, RIGHT(product_name, 3) AS Last_Three_Characters FROM Products;

SELECT* FROM Orders;
SELECT* FROM Orders WHERE order_date > '2025-09-10';
SELECT* FROM Orders WHERE order_status = 'Delivered';
SELECT COUNT(*) AS Total_Orders FROM Orders;
SELECT SUM(total_amount) AS Total_Order_Amount FROM Orders;
SELECT AVG(total_amount) AS Average_Order_Amount FROM Orders;
SELECT MAX(total_amount) AS Highest_Amount,MIN(total_amount) AS Lowest_Amount FROM Orders;
SELECT order_status, SUM(total_amount) AS Total_Sales FROM Orders GROUP BY order_status;
SELECT order_status, AVG(total_amount) AS Average_Amount FROM Orders GROUP BY order_status HAVING AVG(total_amount) > 5000;
SELECT order_date, CURRENT_DATE() AS Today_Date FROM Orders;
SELECT CURRENT_TIMESTAMP() AS Current_Date_Time;
SELECT order_id, order_date,DATEDIFF(CURRENT_DATE(), order_date) AS Number_Of_Days FROM Orders;
SELECT order_id,order_date,DATE_ADD(order_date, INTERVAL 7 DAY) AS New_Order_Date FROM Orders;
SELECT order_id,EXTRACT(YEAR FROM order_date) AS Order_Year,EXTRACT(MONTH FROM order_date) AS Order_Month FROM Orders;

SELECT c.customer_name,o.order_id,o.order_date,o.order_status,o.total_amount FROM Customers c INNER JOIN Orders o ON c.customer_id = o.customer_id;
SELECT c.customer_name,o.order_id,o.order_status,o.total_amount FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id;
SELECT c.customer_name,o.order_id,o.order_date,o.total_amount FROM Customers c RIGHT JOIN Orders o ON c.customer_id = o.customer_id;









