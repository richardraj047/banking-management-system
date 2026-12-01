# Banking Management System

## Project Overview

The **Banking Management System** is a database-driven project developed using MySQL. It simulates essential banking operations, including customer management, account management, deposits, withdrawals, and fund transfers.

The project focuses on relational database design, data integrity, transaction management, stored procedures, and SQL-based business reporting.

## Project Objectives

- Design a relational database for banking operations.
- Maintain customer and account information.
- Perform deposits, withdrawals, and fund transfers.
- Ensure data consistency using constraints and triggers.
- Automate banking operations using stored procedures.
- Generate business reports using SQL queries.

## Technologies Used

- MySQL Community Server
- MySQL Workbench
- SQL
- diagrams.net (database design)

## Database Structure

The project consists of three main tables:

### 1. Customers
Stores customer information.

Key columns:
- customer_id
- first_name
- last_name
- date_of_birth
- gender
- email
- phone
- address
- registration_date

### 2. Accounts
Stores customer bank account information.

Key columns:
- account_id
- customer_id
- account_number
- account_type
- balance
- account_status
- opening_date

### 3. Transactions
Stores deposit, withdrawal, and transfer records.

Key columns:
- transaction_id
- source_account_id
- destination_account_id
- transaction_type
- amount
- transaction_date
- description
- transaction_status

## Key Features

### Stored Procedures
Three stored procedures automate banking operations:

- `deposit_money()` – Deposits money into an account.
- `withdraw_money()` – Withdraws money after checking the available balance.
- `transfer_money()` – Transfers money between two accounts.

### Data Integrity and Validation
- Primary key and foreign key constraints.
- Unique email, phone, and account numbers.
- CHECK constraints for valid account types, balances, and transaction details.
- A trigger to validate transaction account details.

### Transaction Management
- Uses database transactions.
- Uses row locking with `SELECT ... FOR UPDATE`.
- Commits successful operations.
- Rolls back operations when errors occur.

### SQL Analysis and Reporting
The project includes SQL queries using:

- SELECT and WHERE
- AND, OR, IN, NOT IN
- BETWEEN and LIKE
- DISTINCT
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- COUNT(), SUM(), and AVG()
- ORDER BY and LIMIT

## Project Folder Structure

```text
Banking_Management_System/
│
├── 01_Database_creation.sql
├── 02_sample_data.sql
├── 03_stored_procedures.sql
├── 04_sql_practice.sql
├── 05_analysis_reports.sql
│
└── README.md
```

## How to Run the Project

1. Install MySQL Community Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your MySQL server.
3. Execute `01_Database_creation.sql`.
4. Execute `02_sample_data.sql`.
5. Execute `03_stored_procedures.sql`.
6. Execute `04_sql_practice.sql` to explore SQL concepts.
7. Execute `05_analysis_reports.sql` to view analytical reports.

Execute the scripts in the order shown above.

## Sample Project Data

The project uses simulated data:

- 3 customers
- 4 bank accounts
- 3 completed transactions

## Project Outcome

The project demonstrates the practical application of MySQL in designing a relational database, automating banking operations, maintaining data integrity, handling financial transactions, and generating SQL-based reports.

## Disclaimer

This is an educational database project. It uses simulated customer and banking information and is not intended for real-world financial transactions.

## Author

**Richard P Raj**

