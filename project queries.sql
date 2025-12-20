-- 🔹 Reset Database
DROP DATABASE IF EXISTS BankDB;
CREATE DATABASE BankDB;
USE BankDB;

-- 🔹 Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100)
);

INSERT INTO Customers VALUES
(1, 'Alice Johnson', 'alice@mail.com', 'New York'),
(2, 'Bob Smith', 'bob@mail.com', 'Chicago'),
(3, 'Charlie Brown', 'charlie@mail.com', 'Houston'),
(4, 'Diana Prince', 'diana@mail.com', 'Boston'),
(5, 'Ethan Hunt', 'ethan@mail.com', 'San Francisco'),
(6, 'Fiona Adams', 'fiona@mail.com', 'Los Angeles'),
(7, 'George Miller', 'george@mail.com', 'Seattle'),
(8, 'Hannah Lee', 'hannah@mail.com', 'Austin'),
(9, 'Ian Scott', 'ian@mail.com', 'Miami'),
(10, 'Jane Foster', 'jane@mail.com', 'Denver'),
(11, 'Kevin Parker', 'kevin@mail.com', 'Dallas'),
(12, 'Laura Hill', 'laura@mail.com', 'Atlanta'),
(13, 'Mike Ross', 'mike@mail.com', 'Phoenix'),
(14, 'Nina Green', 'nina@mail.com', 'Portland'),
(15, 'Oscar White', 'oscar@mail.com', 'Detroit'),
(16, 'Paula King', 'paula@mail.com', 'Orlando'),
(17, 'Quinn Lewis', 'quinn@mail.com', 'Philadelphia'),
(18, 'Rachel Stone', 'rachel@mail.com', 'Las Vegas'),
(19, 'Sam Carter', 'sam@mail.com', 'Columbus'),
(20, 'Tina Brooks', 'tina@mail.com', 'San Diego');

-- 🔹 Accounts Table
CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    balance DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Accounts VALUES
(101, 1, 4500.00),
(102, 2, 12000.00),
(103, 3, 7800.00), -- mismatch
(104, 4, 20000.00),
(105, 5, 15000.00),
(106, 6, 6200.00),
(107, 7, 8900.00),
(108, 8, 11000.00),
(109, 9, 5000.00), -- mismatch
(110, 10, 7600.00),
(111, 11, 9800.00),
(112, 12, 4500.00),
(113, 13, 12000.00),
(114, 14, 13400.00),
(115, 15, 14300.00),
(116, 16, 6200.00),
(117, 17, 5000.00),
(118, 18, 7600.00),
(119, 19, 0.00),   -- inactive
(120, 20, 0.00);   -- inactive

-- 🔹 Transactions Table
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(12,2),
    type VARCHAR(20),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

INSERT INTO Transactions VALUES
-- Alice (Acc 101) normal + duplicate
(1001, 101, 2000.00, 'Deposit', '2025-01-01'),
(1002, 101, -500.00, 'Withdrawal', '2025-01-05'),
(1003, 101, -500.00, 'Withdrawal', '2025-01-05'), -- duplicate
(1004, 101, 1000.00, 'Deposit', '2025-02-01'),

-- Bob (Acc 102) fraud-like
(1005, 102, 100000.00, 'Deposit', '2025-01-10'), -- fraud
(1006, 102, -2000.00, 'Withdrawal', '2025-01-15'),
(1007, 102, 500.00, 'Deposit', '2025-02-12'),

-- Charlie (Acc 103) mismatch
(1008, 103, 3000.00, 'Deposit', '2025-01-20'),
(1009, 103, -1000.00, 'Withdrawal', '2025-02-05'),

-- Diana (Acc 104)
(1010, 104, -3000.00, 'Withdrawal', '2025-01-20'),
(1011, 104, 5000.00, 'Deposit', '2025-03-01'),
(1012, 104, -2000.00, 'Withdrawal', '2025-03-10'),

-- Ethan (Acc 105)
(1013, 105, 4000.00, 'Deposit', '2025-01-12'),
(1014, 105, -1000.00, 'Withdrawal', '2025-01-15'),

-- Fiona (Acc 106)
(1015, 106, 2000.00, 'Deposit', '2025-02-01'),
(1016, 106, 1000.00, 'Deposit', '2025-02-07'),
(1017, 106, -800.00, 'Withdrawal', '2025-03-01'),

-- George (Acc 107)
(1018, 107, 4500.00, 'Deposit', '2025-01-09'),
(1019, 107, -500.00, 'Withdrawal', '2025-01-18'),

-- Hannah (Acc 108)
(1020, 108, 6000.00, 'Deposit', '2025-02-02'),
(1021, 108, -2000.00, 'Withdrawal', '2025-02-20'),

-- Ian (Acc 109) mismatch
(1022, 109, 1000.00, 'Deposit', '2025-01-05'),

-- Jane (Acc 110)
(1023, 110, 3000.00, 'Deposit', '2025-01-25'),
(1024, 110, -500.00, 'Withdrawal', '2025-02-01'),

-- Kevin (Acc 111)
(1025, 111, 6000.00, 'Deposit', '2025-03-05'),
(1026, 111, -200.00, 'Withdrawal', '2025-03-10'),

-- Laura (Acc 112)
(1027, 112, 2500.00, 'Deposit', '2025-01-12'),
(1028, 112, -500.00, 'Withdrawal', '2025-02-15'),

-- Mike (Acc 113)
(1029, 113, 7000.00, 'Deposit', '2025-01-19'),
(1030, 113, -2000.00, 'Withdrawal', '2025-02-10'),

-- Nina (Acc 114)
(1031, 114, 6000.00, 'Deposit', '2025-02-07'),
(1032, 114, -1000.00, 'Withdrawal', '2025-03-02'),

-- Oscar (Acc 115)
(1033, 115, 8000.00, 'Deposit', '2025-01-08'),
(1034, 115, -3000.00, 'Withdrawal', '2025-02-08'),

-- Paula (Acc 116)
(1035, 116, 2000.00, 'Deposit', '2025-01-14'),
(1036, 116, -500.00, 'Withdrawal', '2025-02-18'),

-- Quinn (Acc 117)
(1037, 117, 3000.00, 'Deposit', '2025-03-01'),

-- Rachel (Acc 118)
(1038, 118, 4000.00, 'Deposit', '2025-01-30'),
(1039, 118, -500.00, 'Withdrawal', '2025-02-12');

-- DDL (Data Definition Language)-- 
-- Commands to define or alter structure of tables-- 

-- Add a new column to Customers
ALTER TABLE Customers ADD phone VARCHAR(15);

-- Modify data type of balance
ALTER TABLE Accounts MODIFY balance DECIMAL(15,2);

-- Drop an unused column
ALTER TABLE Transactions DROP COLUMN type;

-- Create an index on transaction_date for faster fraud checks
CREATE INDEX idx_txn_date ON Transactions(transaction_date);


-- DML (Data Manipulation Language)-- 
-- Commands to insert, update, delete data.-- 

-- Insert a new customer
INSERT INTO Customers VALUES (21, 'Uma Reed', 'uma@mail.com', 'Houston');

-- Update customer’s email
UPDATE Customers 
SET email = 'alice.johnson@newmail.com'
WHERE customer_id = 1;

-- Increase balance for Ethan Hunt by 5%
UPDATE Accounts
SET balance = balance * 1.05
WHERE customer_id = 5;

-- Delete duplicate transaction (Alice’s double withdrawal)
DELETE FROM Transactions
WHERE transaction_id = 1003;


-- DQL (Data Query Language)-- 
-- Commands to query & analyze data.-- 
--  simple queries-- 

-- Find customers in a particular city.
SELECT * FROM Customers WHERE city = 'New York';

 -- Which accounts hold high balances?
SELECT account_id, balance FROM Accounts WHERE balance > 10000;


-- joins-- 
-- balance verification
SELECT a.account_id, a.balance, SUM(t.amount) AS total_txn
FROM Accounts a
LEFT JOIN Transactions t ON a.account_id = t.account_id
GROUP BY a.account_id, a.balance;

-- Track which customers made which transactions.
SELECT c.name, t.transaction_id, t.amount, t.transaction_date
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id;

-- Detect accounts that exist in the system but have never been used.
SELECT c.customer_id, c.name, a.account_id
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
LEFT JOIN Transactions t ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL;


-- Aggregates-- 
-- How many customers belong to each city?
SELECT city, COUNT(*) AS num_customers
FROM Customers
GROUP BY city;

-- What are the highest and lowest transaction amounts?
SELECT MAX(amount) AS highest, MIN(amount) AS lowest FROM Transactions;

-- monthly transaction trend-- 
SELECT MONTH(transaction_date) AS month, SUM(amount) AS total
FROM Transactions
GROUP BY MONTH(transaction_date)
ORDER BY month;


-- Fraud Detection Queries-- 
-- duplicate transaction
SELECT account_id, amount, transaction_date, COUNT(*) AS duplicates
FROM Transactions
GROUP BY account_id, amount, transaction_date
HAVING COUNT(*) > 1;

-- Detect unusually high-value transactions.
SELECT * FROM Transactions
WHERE amount > 50000
ORDER BY amount DESC;

-- Detect mismatch between recorded vs. calculated balances.
SELECT a.account_id, a.balance AS recorded_balance, 
       COALESCE(SUM(t.amount),0) AS calculated_balance
FROM Accounts a
LEFT JOIN Transactions t ON a.account_id = t.account_id
GROUP BY a.account_id, a.balance
HAVING a.balance <> COALESCE(SUM(t.amount),0);

-- Detect inactive/dormant accounts (no transactions in 2025)
SELECT a.account_id, c.name
FROM Accounts a
JOIN Customers c ON a.customer_id = c.customer_id
LEFT JOIN Transactions t ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL OR YEAR(t.transaction_date) < 2025;


-- Subquery-- 
-- Find customers with above-average transactions
SELECT customer_id, name
FROM Customers
WHERE customer_id IN (
    SELECT a.customer_id
    FROM Accounts a
    JOIN Transactions t ON a.account_id = t.account_id
    GROUP BY a.customer_id
    HAVING SUM(t.amount) > (
        SELECT AVG(total_amount)
        FROM (
            SELECT SUM(amount) AS total_amount
            FROM Transactions
            GROUP BY account_id
        ) AS sub
    )
);


-- Window Functions-- 
-- Rank customers by balance
SELECT c.name, a.balance,
       RANK() OVER (ORDER BY a.balance DESC) AS balance_rank
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id;
 








