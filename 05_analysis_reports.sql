-- REPORT 1 — TRANSACTION SUMMARY

SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount
FROM Transactions
WHERE transaction_status = 'Completed'
GROUP BY transaction_type;

-- REPORT 2 — CUSTOMER ACCOUNT SUMMARY

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(a.account_id) AS total_accounts,
    SUM(a.balance) AS total_balance
FROM Customers c
LEFT JOIN Accounts a
    ON c.customer_id = a.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name;
    
-- REPORT 3 — HIGH-BALANCE CUSTOMERS

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(a.balance) AS combined_balance
FROM Customers c
JOIN Accounts a
    ON c.customer_id = a.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING SUM(a.balance) > 18000;

-- REPORT 4 — HIGHEST-BALANCE CUSTOMER

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(a.balance) AS combined_balance
FROM Customers c
JOIN Accounts a
    ON c.customer_id = a.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY combined_balance DESC
LIMIT 1;

-- REPORT 5 — TOP TWO CUSTOMERS BY BALANCE

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(a.balance) AS combined_balance
FROM Customers c
JOIN Accounts a
    ON c.customer_id = a.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY combined_balance DESC
LIMIT 2;

-- REPORT 6 — CUSTOMERS WITH MORE THAN ONE ACCOUNT

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(a.account_id) AS account_count
FROM Customers c
JOIN Accounts a
    ON c.customer_id = a.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING COUNT(a.account_id) > 1;

-- REPORT 5 — CUSTOMERS WITH NO ACCOUNT

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    a.account_id
FROM Customers c
LEFT JOIN Accounts a
    ON c.customer_id = a.customer_id
WHERE a.account_id IS NULL;