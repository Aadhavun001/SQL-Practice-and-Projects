use CompanyDB3;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(30),
    quantity INT CHECK (quantity > 0),
    price DECIMAL(10,2) CHECK (price > 0),
    order_date DATE
);
INSERT INTO orders VALUES
(1, 'Arjuna', 'Laptop', 'Electronics', 2, 55000, '2025-01-10'),
(2, 'Elakiya', 'Mobile', 'Electronics', 3, 20000, '2025-01-15'),
(3, 'Bheema', 'Chair', 'Furniture', 5, 3000, '2025-02-05'),
(4, 'Dhiya', 'Table', 'Furniture', 4, 5000, '2025-02-12'),
(5, 'Suriya', 'Headphones', 'Electronics', 10, 1500, '2025-03-08'),
(6, 'Sneha', 'Keyboard', 'Accessories', 8, 1200, '2025-03-15'),
(7, 'Rajni', 'Monitor', 'Electronics', 2, 18000, '2025-04-10'),
(8, 'Kamal', 'Sofa', 'Furniture', 2, 25000, '2025-04-20'),
(9, 'Arun', 'Mouse', 'Accessories', 5, 800, '2025-05-11'),
(10, 'Disha', 'Printer', 'Electronics', 2, 12000, '2025-05-18');
SELECT LOWER(customer_name) AS Customer_Name FROM orders;
SELECT product_name, LEFT(product_name, 3) AS First_Three_Characters FROM orders;
SELECT order_id, product_name, quantity, price, (quantity * price) AS Total_Amount FROM orders;
SELECT category, SUM(quantity * price) AS Total_Sales FROM orders GROUP BY category;
SELECT category, SUM(quantity * price) AS Total_Sales FROM orders GROUP BY category HAVING SUM(quantity * price) > 50000;
SELECT MONTH(order_date) AS Order_Month, COUNT(*) AS Total_Orders FROM orders GROUP BY MONTH(order_date) ORDER BY Order_Month;
SELECT product_name, price FROM orders ORDER BY price DESC LIMIT 1;