-- BASIC FILTERING AND SORTING

-- 1. Accounts with balance greater than 10000
SELECT account_id, account_number, account_type, balance
FROM Accounts
WHERE balance > 10000;


-- 2. Accounts with balance less than 15000
SELECT account_id, account_number, balance
FROM Accounts
WHERE balance < 15000;


-- 3. Sort accounts by balance (highest first)
SELECT account_id, account_number, balance
FROM Accounts
ORDER BY balance DESC;


-- 4. Top 2 accounts by balance
SELECT account_id, account_number, balance
FROM Accounts
ORDER BY balance DESC
LIMIT 2;



-- ACCOUNT TYPE AND MULTIPLE CONDITIONS

-- 5. Find Savings accounts
SELECT account_id, account_number, balance
FROM Accounts
WHERE account_type = 'Savings';


-- 6. Savings accounts with balance greater than 10000
SELECT account_id, account_number, balance
FROM Accounts
WHERE account_type = 'Savings'
AND balance > 10000
ORDER BY balance DESC;


-- 7. Savings accounts above 15000 OR Current accounts above 20000
SELECT account_id, account_number, account_type, balance
FROM Accounts
WHERE
    (account_type = 'Savings' AND balance > 15000)
    OR
    (account_type = 'Current' AND balance > 20000);



-- IN OPERATOR

-- 8. Find John Mathew and Anjali Nair using customer IDs
SELECT customer_id, first_name, last_name
FROM Customers
WHERE customer_id IN (1, 2);

-- Find all accounts belonging to either the Savings or Current account types using IN.
SELECT account_id, account_number, balance
FROM Accounts
WHERE account_id IN (1, 3, 4);

-- 2. Your practice exercise
-- Business requirement: Find all accounts except account IDs 1 and 3.

-- Display:
-- - account_id
-- - account_number
-- - account_type
-- - balance

SELECT
    account_id,
    account_number,
    account_type,
    balance
FROM Accounts
WHERE account_id NOT IN (1, 3);

-- Exercise: Combine IN with AND
-- Business requirement: Find all Savings and Current accounts that have a balance greater than ₹15,000.
SELECT
    account_id,
    account_number,
    account_type,
    balance
FROM accounts
WHERE account_type IN ('Savings', 'Current')
  AND balance > 15000;
  
-- Next exercise: Combine NOT IN with OR
-- Business requirement: Find accounts that meet either of these conditions:
-- 1. The account is NOT a Savings account.
-- 2. The account balance is less than ₹15,000.
SELECT
    account_id,
    account_number,
    account_type,
    balance
FROM accounts
WHERE account_type NOT IN ('Savings')
   OR balance < 15000;
   
-- Next exercise: Using parentheses ()
-- Business requirement: Find accounts that satisfy either of these two conditions:
-- 1. Savings accounts with a balance greater than ₹15,000.
-- 2. Current accounts with a balance greater than ₹20,000.

SELECT
    account_id,
    account_number,
    account_type,
    balance
FROM accounts
WHERE
    (account_type = 'Savings' AND balance > 15000)
    OR
    (account_type = 'Current' AND balance > 20000);
    
-- Exercise: Find all unique account types available in the accounts table.
	SELECT DISTINCT account_type
	FROM accounts;
    
-- Next exercise: Find the unique transaction_type values in the transactions table.

-- Display only transaction_type.
SELECT DISTINCT transaction_type
FROM transactions;

-- Your exercise
-- Business requirement: Find all accounts with a balance between ₹15,000 and ₹27,000.

-- Display:
-- - account_id
-- - account_number
-- - balance
-- Try writing the query
SELECT
    account_id,
    account_number,
    balance
FROM accounts
WHERE balance BETWEEN 15000 AND 27000;

-- Exercise 1: Find all customers whose first name starts with the letter A.
SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE first_name LIKE 'A%';

-- Business requirement: Find all customers whose last name ends with the letter n.
SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE last_name LIKE '%n';

-- Find all customers whose first name contains the letter a anywhere in the name.
SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE first_name LIKE '%a%';

-- Find customers whose first name has exactly four characters.
SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE first_name LIKE '____';

-- Find customers whose first name starts with A AND whose last name ends with r.
SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE first_name LIKE 'A%'
  AND last_name LIKE '%r';
  
-- Business requirement: Find customers whose first name either:
-- - Starts with J, OR
-- - Ends with l.

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE first_name LIKE 'J%'
   OR first_name LIKE '%l';
		
-- Find all transactions where source_account_id is missing.
SELECT
    transaction_id,
    source_account_id,
    destination_account_id,
    transaction_type,
    amount
FROM transactions
WHERE source_account_id IS NULL;

-- Find all transactions where a source account is recorded.

SELECT
    transaction_id,
    source_account_id,
    destination_account_id,
    transaction_type,
    amount
FROM transactions
WHERE source_account_id IS NOT NULL;

-- Find the total number of unique customers who have made transactions.
-- Display the result as unique_customers.
SELECT
    COUNT(DISTINCT source_account_id) AS unique_source_accounts
FROM transactions;

-- Find the total number of unique destination accounts in the transactions table.

-- Display the result as unique_destination_accounts.
SELECT
    COUNT(DISTINCT destination_account_id) AS unique_destination_accounts
FROM transactions;

-- Business requirement: Find how many different transaction types exist in your transactions table.

-- Display the result as unique_transaction_types.
SELECT
    COUNT(DISTINCT transaction_type) AS unique_transaction_types
FROM transactions;

-- Business requirement: Count how many transactions belong to each transaction type.
SELECT
    transaction_type,
    COUNT(transaction_id) AS total_transactions
FROM transactions
GROUP BY transaction_type;

-- Exercise: Calculate the total transaction amount for each transaction type.
SELECT
    transaction_type,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY transaction_type;

-- Business requirement: Calculate the average transaction amount for each transaction type.
SELECT
    transaction_type,
    AVG(amount) AS average_amount
FROM transactions
GROUP BY transaction_type;

-- Business requirement: Generate a summary for each transaction type
SELECT
    transaction_type,
    COUNT(transaction_type) AS total_transactions,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount
FROM transactions
GROUP BY transaction_type;


-- ---------------------------------------------------------------------------------------------
-- A. Check account balances

SELECT account_id, account_number, balance
FROM accounts
ORDER BY account_id;

-- B. Check transaction records
SELECT *
FROM transactions
ORDER BY transaction_id;

-- C. Check customer count
SELECT COUNT(*) AS total_customers
FROM customers;