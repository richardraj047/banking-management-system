-- 01. DATABASE Creation 

CREATE DATABASE IF NOT EXISTS banking_management_system;

USE banking_management_system;

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_customer_gender
    CHECK (gender IN ('Male', 'Female', 'Other'))
);

-- 3. Create Accounts table
CREATE TABLE Accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    account_status VARCHAR(20) NOT NULL DEFAULT 'Active',
    opening_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_account_customer
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

    CONSTRAINT chk_account_type
    CHECK (account_type IN ('Savings', 'Current')),

    CONSTRAINT chk_account_balance
    CHECK (balance >= 0),

    CONSTRAINT chk_account_status
    CHECK (account_status IN ('Active', 'Frozen', 'Closed'))
);

-- 4. Create Transactions table

CREATE TABLE Transactions (
    transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    source_account_id INT NULL,
    destination_account_id INT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(255),
    transaction_status VARCHAR(20) NOT NULL DEFAULT 'Completed',

    CONSTRAINT fk_transaction_source
    FOREIGN KEY (source_account_id)
    REFERENCES Accounts(account_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

    CONSTRAINT fk_transaction_destination
    FOREIGN KEY (destination_account_id)
    REFERENCES Accounts(account_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

    CONSTRAINT chk_transaction_amount
    CHECK (amount > 0),

    CONSTRAINT chk_transaction_type
    CHECK (
        transaction_type IN ('Deposit', 'Withdrawal', 'Transfer')
    ),

    CONSTRAINT chk_transaction_status
    CHECK (
        transaction_status IN ('Completed', 'Pending', 'Failed')
    )
);

DELIMITER $$

CREATE TRIGGER validate_transaction
BEFORE INSERT ON Transactions
FOR EACH ROW
BEGIN

    IF NEW.transaction_type = 'Deposit' THEN

        IF NEW.source_account_id IS NOT NULL
           OR NEW.destination_account_id IS NULL THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid deposit account details';

        END IF;

    ELSEIF NEW.transaction_type = 'Withdrawal' THEN

        IF NEW.source_account_id IS NULL
           OR NEW.destination_account_id IS NOT NULL THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid withdrawal account details';

        END IF;

    ELSEIF NEW.transaction_type = 'Transfer' THEN

        IF NEW.source_account_id IS NULL
           OR NEW.destination_account_id IS NULL
           OR NEW.source_account_id = NEW.destination_account_id THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid transfer account details';

        END IF;

    END IF;

END$$

DELIMITER ;