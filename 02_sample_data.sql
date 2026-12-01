-- Customers

INSERT INTO Customers
(first_name, last_name, date_of_birth, gender, email, phone, address)
VALUES
('John', 'Mathew', '1998-05-12', 'Male', 'john@gmail.com', '9876543210', 'Kochi'),
('Anjali', 'Nair', '2000-08-20', 'Female', 'anjali@gmail.com', '9876543211', 'Trivandrum'),
('Rahul', 'Menon', '1997-03-15', 'Male', 'rahul@gmail.com', '9876543212', 'Kozhikode');

-- Accounts
INSERT INTO Accounts
(customer_id, account_number, account_type, balance)
VALUES
(1, 'ACC1001', 'Savings', 10000.00),
(1, 'ACC1002', 'Current', 25000.00),
(2, 'ACC1003', 'Savings', 15000.00),
(3, 'ACC1004', 'Savings', 20000.00);