-- deposit_money

DELIMITER $$

CREATE PROCEDURE deposit_money(
    IN p_account_id INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN
    DECLARE v_status VARCHAR(20);

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_status = NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Deposit amount must be greater than zero';
    END IF;

    START TRANSACTION;

    SELECT account_status
    INTO v_status
    FROM Accounts
    WHERE account_id = p_account_id
    FOR UPDATE;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account does not exist';
    END IF;

    IF v_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is not active';
    END IF;

    UPDATE Accounts
    SET balance = balance + p_amount
    WHERE account_id = p_account_id;

    INSERT INTO Transactions (
        source_account_id,
        destination_account_id,
        transaction_type,
        amount,
        description
    )
    VALUES (
        NULL,
        p_account_id,
        'Deposit',
        p_amount,
        'Cash deposit'
    );

    COMMIT;

END$$

DELIMITER ;



-- withdraw_money
-- create withdrawal procedure

DELIMITER $$

CREATE PROCEDURE withdraw_money(
    IN p_account_id INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN
    DECLARE v_status VARCHAR(20);
    DECLARE v_balance DECIMAL(15,2);

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_status = NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Withdrawal amount must be greater than zero';
    END IF;

    START TRANSACTION;

    SELECT account_status, balance
    INTO v_status, v_balance
    FROM Accounts
    WHERE account_id = p_account_id
    FOR UPDATE;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account does not exist';
    END IF;

    IF v_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is not active';
    END IF;

    IF v_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient account balance';
    END IF;

    UPDATE Accounts
    SET balance = balance - p_amount
    WHERE account_id = p_account_id;

    INSERT INTO Transactions (
        source_account_id,
        destination_account_id,
        transaction_type,
        amount,
        description
    )
    VALUES (
        p_account_id,
        NULL,
        'Withdrawal',
        p_amount,
        'Cash withdrawal'
    );

    COMMIT;

END$$

DELIMITER ;




-- transfer_money
-- Phase 4 Step 3 : Fund transfer procedure

-- Create Transfer Money
DELIMITER $$

CREATE PROCEDURE transfer_money(
    IN p_source_account INT,
    IN p_destination_account INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN
    DECLARE v_source_status VARCHAR(20);
    DECLARE v_destination_status VARCHAR(20);

    DECLARE v_source_balance DECIMAL(15,2);
    DECLARE v_destination_balance DECIMAL(15,2);

    DECLARE v_not_found BOOLEAN DEFAULT FALSE;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_not_found = TRUE;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transfer amount must be greater than zero';
    END IF;

    IF p_source_account = p_destination_account THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Source and destination accounts cannot be the same';
    END IF;

    START TRANSACTION;

    SELECT account_status, balance
    INTO v_source_status, v_source_balance
    FROM Accounts
    WHERE account_id = p_source_account
    FOR UPDATE;

    IF v_not_found THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Source account does not exist';
    END IF;

    SELECT account_status, balance
    INTO v_destination_status, v_destination_balance
    FROM Accounts
    WHERE account_id = p_destination_account
    FOR UPDATE;

    IF v_not_found THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Destination account does not exist';
    END IF;

    IF v_source_status <> 'Active'
       OR v_destination_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Both accounts must be active';
    END IF;

    IF v_source_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient account balance';
    END IF;

    UPDATE Accounts
    SET balance = balance - p_amount
    WHERE account_id = p_source_account;

    UPDATE Accounts
    SET balance = balance + p_amount
    WHERE account_id = p_destination_account;

    INSERT INTO Transactions (
        source_account_id,
        destination_account_id,
        transaction_type,
        amount,
        description
    )
    VALUES (
        p_source_account,
        p_destination_account,
        'Transfer',
        p_amount,
        'Fund transfer'
    );

    COMMIT;

END$$

DELIMITER ;
