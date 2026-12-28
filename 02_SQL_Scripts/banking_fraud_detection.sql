-- Banking Transaction & Fraud Detection Project 

-- Create Database
CREATE DATABASE banking_fraud_detection;

-- Select the project database
USE banking_fraud_detection;

-- Create Customers Table
CREATE TABLE customers (
	customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL, 
    phone VARCHAR(15),
    date_of_birth DATE,
    gender VARCHAR(10),
    city VARCHAR(50),
    state VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;

-- Create Account Table
CREATE TABLE accounts (
	account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    account_number VARCHAR(20) UNIQUE NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    account_status VARCHAR(20) DEFAULT 'Active',
    opened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Establish relationship with customers table 
    CONSTRAINT fk_accounts_customers
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

SHOW TABLES;

-- Create Merchants Table
CREATE TABLE merchants (
	merchants_id INT AUTO_INCREMENT PRIMARY KEY,
    merchants_name VARCHAR(100) NOT NULL,
    merchants_category VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50), 
    merchants_status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;

-- Create Transactions Table
CREATE TABLE transactions (
	transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    merchant_id INT,
    transaction_type VARCHAR(30) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    transaction_channel VARCHAR(30),
    city VARCHAR(50),
    state VARCHAR(50),
    transaction_status VARCHAR(20) DEFAULT 'Success',
    reference_number VARCHAR(40) UNIQUE NOT NULL,
    
    -- Relationship with Accounts Table
    CONSTRAINT fk_transaction_accounts
    FOREIGN KEY(account_id)
    REFERENCES accounts(account_id),
    
    -- Relationship with Merchants Table
	CONSTRAINT fk_transaction_merchants
    FOREIGN KEY(merchant_id)
    REFERENCES merchants(merchants_id)
);

-- Check merchants table structure
SHOW CREATE TABLE merchants;

-- Verify all Project Tables
SHOW TABLES;

-- Create Fraud Alert Table
CREATE TABLE fraud_alerts (
	alert_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id BIGINT NOT NULL,
    alert_type VARCHAR(50) NOT NULL,
    risk_level VARCHAR(20) NOT NULL,
    alert_status VARCHAR(20) DEFAULT 'Open',
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_at DATETIME,
    resolution_notes VARCHAR (225),
    
    -- Relationship with Transactions Table
    CONSTRAINT fk_fraud_alerts_transactions
    FOREIGN KEY (transaction_id)
    REFERENCES transactions(transaction_id)
);

SHOW TABLES;

-- Insert Customer Records

INSERT INTO customers 
(first_name, last_name, email, phone,
 date_of_birth, gender, city, state)
VALUES
('Arun', 'Kumar', 'arun.kumar@gmail.com',
 '9876543210', '1995-04-12', 'Male', 'Chennai', 'Tamil Nadu'),
('Priya', 'Sharma', 'priya.sharma@gmail.com',
 '9876543211', '1998-08-21', 'Female', 'Bangalore', 'Karnataka'),
('Rahul', 'Verma', 'rahul.verma@gmail.com',
 '9876543212', '1993-11-15', 'Male', 'Hyderabad', 'Telangana'),
('Divya', 'Rajan', 'divya.rajan@gmail.com',
 '9876543213', '1997-02-10', 'Female', 'Coimbatore', 'Tamil Nadu'),
('Karthik', 'Mohan', 'karthik.mohan@gmail.com',
 '9876543214', '1994-06-25', 'Male', 'Mumbai', 'Maharashtra'),
('Sneha', 'Patel', 'sneha.patel@gmail.com',
 '9876543215', '1999-09-18', 'Female', 'Ahmedabad', 'Gujarat'),
('Vikram', 'Singh', 'vikram.singh@gmail.com',
 '9876543216', '1992-12-05', 'Male', 'Delhi', 'Delhi'),
('Meena', 'Krishnan', 'meena.krishnan@gmail.com',
 '9876543217', '1996-07-14', 'Female', 'Trichy', 'Tamil Nadu'),
('Ajay', 'Reddy', 'ajay.reddy@gmail.com',
 '9876543218', '1991-03-30', 'Male', 'Vijayawada', 'Andhra Pradesh'),
('Lakshmi', 'Devi', 'lakshmi.devi@gmail.com',
 '9876543219', '2000-01-22', 'Female', 'Madurai', 'Tamil Nadu');

-- Retrieve all Customer records from the customers table 
SELECT * FROM customers;

-- Insert Bank Account Records 
INSERT INTO accounts
(customer_id, account_number, account_type,
balance, account_status)
VALUES
(1, '100100000001', 'Savings', 25000.00, 'Active'),
(2, '100100000002', 'Current', 50000.00, 'Active'),
(3, '100100000003', 'Savings', 15000.00, 'Active'),
(4, '100100000004', 'Savings', 35000.00, 'Active'),
(5, '100100000005', 'Current', 75000.00, 'Active'),
(6, '100100000006', 'Savings', 20000.00, 'Active'),
(7, '100100000007', 'Current', 90000.00, 'Active'),
(8, '100100000008', 'Savings', 12000.00, 'Active'),
(9, '100100000009', 'Savings', 45000.00, 'Active'),
(10, '100100000010', 'Current', 60000.00, 'Active');

-- Retrieve all Bank Account Records
SELECT * FROM accounts;

-- Insert Merchant Records
INSERT INTO merchants 
(merchants_name, merchants_category, city, state)
VALUES
('Amazon', 'E-commerce', 'Chennai', 'Tamil Nadu'),
('Flipkart', 'E-commerce', 'Bangalore', 'Karnataka'),
('Reliance Retail', 'Retail', 'Mumbai', 'Maharashtra'),
('Indian Oil', 'Fuel', 'Coimbatore', 'Tamil Nadu'),
('Swiggy', 'Food Delivery', 'Hyderabad', 'Telangana'),
('Zomato', 'Food Delivery', 'Delhi', 'Delhi'),
('Myntra', 'Fashion', 'Bangalore', 'Karnataka'),
('BigBasket', 'Grocery', 'Chennai', 'Tamil Nadu'),
('Uber', 'Transportation', 'Mumbai', 'Maharashtra'),
('Netflix', 'Entertainment', 'Hyderabad', 'Telangana');

-- Retrieve all Merchant Records
SELECT * FROM merchants;

-- Insert Banking Transaction Records 
INSERT INTO transactions
(account_id, merchant_id, transaction_type,
amount, transaction_date, transaction_channel,
city, state, transaction_status, reference_number)
VALUES
(1, 1, 'Payment', 1500.00, '2026-12-01 09:30:00',
 'UPI', 'Chennai', 'Tamil Nadu', 'Success', 'TXN1001'),
(2, 2, 'Payment', 2500.00, '2026-12-01 10:15:00',
 'Online', 'Bangalore', 'Karnataka', 'Success', 'TXN1002'),
(3, NULL, 'Withdrawal', 5000.00, '2026-12-01 11:00:00',
 'ATM', 'Hyderabad', 'Telangana', 'Success', 'TXN1003'),
(4, 5, 'Payment', 850.00, '2026-12-02 12:30:00',
 'UPI', 'Coimbatore', 'Tamil Nadu', 'Success', 'TXN1004'),
(5, 3, 'Payment', 12000.00, '2026-12-02 14:00:00',
 'Online', 'Mumbai', 'Maharashtra', 'Success', 'TXN1005'),
(6, 6, 'Payment', 450.00, '2026-12-02 15:30:00',
 'UPI', 'Ahmedabad', 'Gujarat', 'Success', 'TXN1006'),
(7, NULL, 'Withdrawal', 20000.00, '2026-12-03 09:00:00',
 'ATM', 'Delhi', 'Delhi', 'Success', 'TXN1007'),
(8, 8, 'Payment', 1200.00, '2026-12-03 11:20:00',
 'UPI', 'Trichy', 'Tamil Nadu', 'Success', 'TXN1008'),
(9, 9, 'Payment', 650.00, '2026-12-03 13:45:00',
 'Online', 'Vijayawada', 'Andhra Pradesh', 'Success', 'TXN1009'),
(10, 10, 'Payment', 999.00, '2026-12-04 16:00:00',
 'Online', 'Madurai', 'Tamil Nadu', 'Success', 'TXN1010'),
(1, 2, 'Payment', 45000.00, '2026-12-05 02:15:00',
 'Online', 'Bangalore', 'Karnataka', 'Success', 'TXN1011'),
(2, 3, 'Payment', 75000.00, '2026-12-05 02:20:00',
 'Online', 'Mumbai', 'Maharashtra', 'Success', 'TXN1012'),
(3, NULL, 'Withdrawal', 50000.00, '2026-12-05 03:00:00',
 'ATM', 'Delhi', 'Delhi', 'Success', 'TXN1013'),
(4, 1, 'Payment', 95000.00, '2026-12-06 01:30:00',
 'Online', 'Chennai', 'Tamil Nadu', 'Success', 'TXN1014'),
(5, 4, 'Payment', 35000.00, '2026-12-06 02:00:00',
 'UPI', 'Coimbatore', 'Tamil Nadu', 'Success', 'TXN1015'),
(6, 7, 'Payment', 1800.00, '2026-12-07 10:00:00',
 'Online', 'Bangalore', 'Karnataka', 'Failed', 'TXN1016'),
(7, NULL, 'Withdrawal', 3000.00, '2026-12-07 12:00:00',
 'ATM', 'Delhi', 'Delhi', 'Success', 'TXN1017'),
(8, 5, 'Payment', 2500.00, '2026-12-08 14:30:00',
 'UPI', 'Trichy', 'Tamil Nadu', 'Success', 'TXN1018'),
(9, 6, 'Payment', 60000.00, '2026-12-08 23:45:00',
 'Online', 'Mumbai', 'Maharashtra', 'Success', 'TXN1019'),
(10, NULL, 'Deposit', 10000.00, '2026-12-09 11:00:00',
 'Branch', 'Madurai', 'Tamil Nadu', 'Success', 'TXN1020');
 
 -- Retrieve all banking transaction records
 SELECT * FROM transactions;
 
 -- Insert Fraud Alert Records 
 INSERT INTO fraud_alerts 
 (transaction_id, alert_type, risk_level,
  alert_status, resolution_notes)
VALUES
(11, 'Unusually High Transaction', 'High',
 'Open', 'Transaction amount exceeds normal spending pattern'),
(12, 'Large Value Transaction', 'Critical',
 'Under Review', 'High value online payment requires verification'),
(13, 'Unusual ATM Withdrawal', 'High',
 'Open', 'Large ATM withdrawal detected'),
(14, 'Unusual Transaction Time', 'High',
 'Under Review', 'Transaction occurred during unusual hours'),
(15, 'Suspicious Payment Pattern', 'Medium',
 'Open', 'Payment requires additional verification'),
(19, 'Unusual Late Night Payment', 'High',
 'Open', 'High value transaction detected during late hours');
 
 -- Retrieve all fraud alert records
 SELECT * FROM fraud_alerts;
 
 -- Project Data Summary
 
 -- Count Total Customers 
 SELECT COUNT(*) AS total_customers
 FROM customers;
 
 -- Count Total Bank Acconts
 SELECT COUNT(*) AS total_accounts
 FROM accounts;
 
 -- Count Total Merchants 
 SELECT COUNT(*) AS total_merchants 
 FROM merchants;
 
 -- Count Total Transactions
 SELECT COUNT(*) AS total_transactions
 FROM transactions;
 
 -- Count Total Fraud Alerts
 SELECT COUNT(*) AS total_fraud_alerts
 FROM fraud_alerts;
 
 -- Calculate Toatl Transaction Amount 
 SELECT 
	SUM(amount) AS total_transaction_amount
FROM transactions;

-- Calculate Average Transaction Amount
SELECT 
	AVG(amount) AS average_transaction_amount
FROM transactions;
 
-- Transaction Analysis by Type 
SELECT 
	transaction_type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount
FROM transactions
GROUP BY transaction_type;

-- Transaction Status Analysis 
SELECT 
	transaction_status,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY transaction_status;

-- Identify High-Value Transactions
SELECT
	transaction_id,
    account_id,
    transaction_type,
    amount,
    transaction_date,
    transaction_channel,
    city,
    transaction_status
FROM transactions
WHERE amount >30000;

-- Identify Usual_Time Transactions
SELECT 
	transaction_id,
    account_id,
    amount,
    transaction_date,
    transaction_channel,
    city,
    transaction_status
FROM transactions
WHERE TIME(transaction_date) BETWEEN '00:00:00'
AND '04:59:59';

-- Multiple High-Value Transactions
SELECT 
	account_id,
    COUNT(*) AS total_high_value_transactions,
    SUM(amount) AS total_transaction_amount
FROM transactions
WHERE amount > 30000
GROUP BY account_id
HAVING COUNT(*) > 1;

-- Customer and Account Details (Inner Join)
SELECT 
	c.customer_id,
    c.first_name,
    c.last_name,
    a.account_number,
    a.account_type,
    a.balance
FROM customers c
INNER JOIN accounts a 
ON c.customer_id = a.customer_id;
    
-- Transaction and Marchant Analysis (Inner Join)
SELECT 
	t.transaction_id,
    t.account_id,
    m.merchants_name,
    m.merchants_category,
    t.transaction_type,
    t.amount,
    t.transaction_date,
    t.transaction_status
FROM transactions t
INNER JOIN merchants m
ON t.merchant_id = m.merchants_id;

-- Customer Banking Transaction Details (three table Inner Join)
SELECT 
	c.customer_id,
    c.first_name,
    c.last_name,
    a.account_number,
    t.transaction_id,
    m.merchants_name,
    t.transaction_type,
    t.amount,
    t.transaction_date,
    t.transaction_status
FROM customers c
INNER JOIN accounts a
	ON c.customer_id = a.customer_id
INNER JOIN transactions t 
	ON a.account_id = t.account_id
INNER JOIN merchants m
	ON t.merchant_id = m.merchants_id;
    
-- Transactions Above Average Amount (Using Subquery)
SELECT 
	transaction_id,
    account_id,
    transaction_type,
    amount,
    transaction_date,
    transaction_status
FROM transactions
WHERE amount > (
	SELECT AVG(amount)
    FROM transactions
);

-- Advanced Fraud Detection Analysis 
SELECT 
	transaction_id,
    account_id,
    amount,
    transaction_date,
    transaction_channel,
    city,
    transaction_status,
    CASE
		WHEN amount >= 30000
			AND TIME(transaction_date)
            BETWEEN '00:00:00' AND '04:59:59'
		THEN 'High Priority Alert'
        ELSE 'Normal Review'
	END AS fraud_risk_status
FROM transactions
WHERE amount >= 30000
AND TIME(transaction_date)
BETWEEN '00:00:00' AND '04:59:59';

-- High-Value Transaction Analysis(Using CTE)
WITH high_value_transactions AS 
(
	SELECT 
		transaction_id,
        account_id,
        transaction_type,
        amount,
        transaction_date,
        transaction_status
	FROM transactions
    WHERE amount >= 30000
)
SELECT * 
FROM high_value_transactions;

-- Rank Transactions by Amount (Using RANK() Window Function)
SELECT 
	transaction_id,
    account_id,
    transaction_type,
    amount,
    RANK() OVER(
		ORDER BY amount DESC
	)AS transaction_rank
FROM transactions;

-- Assign Unique Row Numbers (Using ROW_NUMBER() Window Funcation)
SELECT 
	transaction_id,
    account_id,
    transaction_type,
    amount,
    ROW_NUMBER() OVER(
		ORDER BY amount DESC
	)AS transaction_row_number
FROM transactions;

-- Create Customer Transaction View 
CREATE VIEW customer_transaction_view AS
SELECT 
	c.customer_id,
    c.first_name,
    c.last_name,
    a.account_number,
    t.transaction_id,
    t.transaction_type,
    t.amount,
    t.transaction_date,
    t.transaction_status
FROM customers c
INNER JOIN accounts a
	ON c.customer_id = a.customer_id
INNER JOIN transactions t
	ON a.account_id = t.account_id;
    
-- Retrieve customer transaction view records 
SELECT * FROM customer_transaction_view;

-- Create Stored Procedure (Retrieve all Banking Transactions)
DELIMITER $$
CREATE PROCEDURE GetAllTransactions()
BEGIN
		-- Retrieve all transaction records
        SELECT * 
        FROM transactions;
END $$
DELIMITER ;

-- Execute the stored procedure 
CALL GetAllTransactions();

-- Stored Procedure with IN Parameters (Filter Transactions by Type)
DELIMITER $$ 
CREATE PROCEDURE GetTransactionsByType(
	IN p_transaction_type VARCHAR(30)
)
BEGIN
		-- Retrieve transactions based on transaction type 
        SELECT * 
        FROM transactions
        WHERE transaction_type = p_transaction_type;
END $$
DELIMITER ;

-- Retrieve all payment transactions
CALL GetTransactionsByType('Payment');

-- Fraud Risk Classification (Using CASE WHEN)
SELECT 
	transaction_id,
    account_id,
    transaction_type,
    amount,
    transaction_date,
    transaction_status,
    CASE 
		WHEN amount >= 50000 THEN 'High Risk'
        WHEN amount >= 10000 THEN 'Medium Risk'
        ELSE 'Loe Risk'
	END AS risk_category
FROM transactions
ORDER BY amount DESC;

-- Identify High-Value Transactions
SELECT 
	transaction_id,
    account_id,
    transaction_type,
    amount,
    transaction_date,
    transaction_channel,
    city,
    transaction_status
FROM transactions
WHERE amount >= 50000
ORDER BY amount DESC;

-- Failed Transaction Analysis 
SELECT 
	transaction_id,
    account_id,
    transaction_type,
    amount,
    transaction_date,
    transaction_channel,
    city,
    transaction_status
FROM transactions
WHERE transaction_status = 'Failed'
ORDER BY transaction_date DESC;

-- Account-wise transaction Analysis 
SELECT 
	account_id,
    COUNT(transaction_id) AS total_transactions,
    SUM(amount) AS total_transaction_amount,
    AVG(amount) AS average_transaction_amount
FROM transactions
GROUP BY account_id
ORDER BY total_transaction_amount DESC;

-- Customer-wise Spending Analysis 
SELECT 
	c.customer_id, 
    c.first_name,
    c.last_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_spending,
    AVG(t.amount) AS average_spending
FROM customers c
INNER JOIN accounts a 
	ON c.customer_id = a.customer_id
INNER JOIN transactions t
	ON a.account_id = t.account_id
GROUP BY 
	c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spending DESC;

-- Merchant-wise Transaction Analysis 
SELECT 
	m.merchants_id,
    m.merchants_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_transaction_amount,
    AVG(t.amount) AS average_transaction_amount
FROM merchants m 
INNER JOIN transactions t 
	ON m.merchants_id = t.merchant_id
GROUP BY 
	m.merchants_id,
    m.merchants_name
ORDER BY total_transaction_amount DESC;

-- Fraud Alert Analysis 
SELECT 
	alert_type,
    risk_level,
    alert_status,
    COUNT(alert_id) AS total_alerts
FROM fraud_alerts
GROUP BY 
	alert_type,
    risk_level,
    alert_status
ORDER BY total_alerts DESC;

-- Multiple Transaction Analysis 
SELECT 
	account_id,
    COUNT(transaction_id) AS total_transactions,
    SUM(amount) AS total_transaction_amount
FROM transactions
GROUP BY account_id
HAVING COUNT(transaction_id) > 1
ORDER BY total_transactions DESC;

-- INNER JOIN Revision
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    a.account_id,
    a.account_type,
    a.balance
FROM customers c
INNER JOIN accounts a
    ON c.customer_id = a.customer_id
ORDER BY c.customer_id;
    
-- LEFT JOIN Revision
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    a.account_id,
    a.account_type,
    a.balance
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
ORDER BY c.customer_id;

-- RIGHT JOIN Revision 
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    a.account_id,
    a.account_type,
    a.balance
FROM customers c
RIGHT JOIN accounts a
    ON c.customer_id = a.customer_id
ORDER BY a.account_id;

-- Advanced Fraud Detection Analysis
SELECT
    t.transaction_id,
    t.account_id,
    t.amount,
    t.transaction_date,
    t.transaction_status,
    f.alert_type,
    f.risk_level,
    f.alert_status
FROM transactions t
INNER JOIN fraud_alerts f
    ON t.transaction_id = f.transaction_id
ORDER BY t.amount DESC;

-- Final SQL Project Summary
SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM customers
UNION ALL
SELECT 'Accounts', COUNT(*)
FROM accounts
UNION ALL
SELECT 'Merchants', COUNT(*)
FROM merchants
UNION ALL
SELECT 'Transactions', COUNT(*)
FROM transactions
UNION ALL
SELECT 'Fraud Alerts', COUNT(*)
FROM fraud_alerts;

-- Database Relationship Verification
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'banking_fraud_detection'
AND REFERENCED_TABLE_NAME IS NOT NULL;