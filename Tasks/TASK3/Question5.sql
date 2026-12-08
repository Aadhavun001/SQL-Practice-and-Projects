CREATE DATABASE BankDB;
use bankdb;
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    account_type VARCHAR(30),
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2) CHECK (amount > 0),
    transaction_date DATE,
    branch VARCHAR(30)
);
INSERT INTO transactions VALUES
(1, 'Ravi', 'Savings', 'Deposit', 20000, '2025-01-10', 'Chennai'),
(2, 'Kiran', 'Current', 'Withdrawal', 12000, '2025-02-15', 'Coimbatore'),
(3, 'Rohan', 'Savings', 'Deposit', 30000, '2025-03-12', 'Chennai'),
(4, 'Roja', 'Savings', 'Withdrawal', 18000, '2025-04-20', 'Madurai'),
(5, 'Sujay', 'Current', 'Deposit', 25000, '2025-05-18', 'Coimbatore'),
(6, 'Mohan', 'Savings', 'Withdrawal', 8000, '2025-06-25', 'Chennai');
select* FROM transactions;
SELECT UPPER(customer_name) AS Customer_Name FROM transactions;
SELECT customer_name,MONTH(transaction_date) AS Transaction_Month,YEAR(transaction_date) AS Transaction_Year FROM transactions;
SELECT* FROM transactions WHERE amount > 10000;
SELECT branch,SUM(amount) AS Total_Transaction_Amount FROM transactions GROUP BY branch;
SELECT branch,AVG(amount) AS Average_Transaction_Amount FROM transactions GROUP BY branch HAVING AVG(amount) > 15000;
SELECT transaction_type,COUNT(*) AS Total_Transactions FROM transactions GROUP BY transaction_type;
SELECT branch,SUM(amount) AS Total_Amount FROM transactions GROUP BY branch ORDER BY Total_Amount DESC LIMIT 1;
SELECT* FROM transactions WHERE customer_name LIKE '%n';