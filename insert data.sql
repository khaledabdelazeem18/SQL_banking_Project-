
INSERT INTO Branches (BranchName, City, Address)
VALUES
('Downtown Branch', 'Cairo', 'Tahrir Square'),
('Nasr City Branch', 'Cairo', 'Abbas El Akkad'),
('Alex Branch', 'Alexandria', 'Stanley'),
('Mansoura Branch', 'Mansoura', 'Gomhoria Street'),
('Giza Branch', 'Giza', 'Dokki');

INSERT INTO Currencies (CurrencyCode, CurrencyName)
VALUES
('EGP', 'Egyptian Pound'),
('USD', 'US Dollar'),
('EUR', 'Euro');

INSERT INTO Employees (BranchID, FullName, JobTitle, HireDate, Salary)
VALUES
(1, 'Ahmed Hassan', 'Branch Manager', '2019-01-10', 25000),
(1, 'Mona Ali', 'Teller', '2021-03-15', 12000),
(2, 'Khaled Samir', 'Loan Officer', '2020-07-01', 16000),
(3, 'Sara Adel', 'Customer Service', '2022-02-20', 11000),
(4, 'Omar Nabil', 'Teller', '2021-09-10', 11500),
(5, 'Nour Youssef', 'Branch Manager', '2018-05-11', 24000);

INSERT INTO Customers (FullName, NationalID, Phone, Email, City)
VALUES
('Mohamed Khaled', '29801011234567', '01011111111', 'mohamed@email.com', 'Cairo'),
('Yara Mostafa', '29902021234567', '01022222222', 'yara@email.com', 'Giza'),
('Ali Gamal', '30003031234567', '01033333333', 'ali@email.com', 'Alexandria'),
('Nadine Sherif', '30104041234567', '01044444444', 'nadine@email.com', 'Cairo'),
('Hussein Adel', '29705051234567', '01055555555', 'hussein@email.com', 'Mansoura'),
('Farida Wael', '30206061234567', '01066666666', 'farida@email.com', 'Alexandria'),
('Karim Tarek', '29607071234567', '01077777777', 'karim@email.com', 'Giza'),
('Salma Hany', '30308081234567', '01088888888', 'salma@email.com', 'Cairo');

INSERT INTO Accounts (CustomerID, BranchID, CurrencyID, AccountNumber, AccountType, Balance, Status, OpenDate)
VALUES
(1, 1, 1, 'ACC10001', 'Savings', 50000, 'Active', '2023-01-10'),
(2, 5, 1, 'ACC10002', 'Current', 75000, 'Active', '2023-02-15'),
(3, 3, 2, 'ACC10003', 'Business', 120000, 'Active', '2023-03-20'),
(4, 1, 1, 'ACC10004', 'Savings', 30000, 'Active', '2023-04-11'),
(5, 4, 1, 'ACC10005', 'Current', 45000, 'Active', '2023-05-09'),
(6, 3, 3, 'ACC10006', 'Savings', 90000, 'Active', '2023-06-18'),
(7, 5, 1, 'ACC10007', 'Business', 150000, 'Active', '2023-07-21'),
(8, 2, 1, 'ACC10008', 'Savings', 22000, 'Active', '2023-08-01');

INSERT INTO Cards (AccountID, CardNumber, CardType, IssueDate, ExpiryDate, Status)
VALUES
(1, '4111111111111001', 'Debit', '2023-01-15', '2028-01-15', 'Active'),
(2, '4111111111111002', 'Debit', '2023-02-20', '2028-02-20', 'Active'),
(3, '4111111111111003', 'Credit', '2023-03-25', '2028-03-25', 'Active'),
(4, '4111111111111004', 'Debit', '2023-04-15', '2028-04-15', 'Active'),
(5, '4111111111111005', 'Credit', '2023-05-15', '2028-05-15', 'Blocked'),
(6, '4111111111111006', 'Debit', '2023-06-20', '2028-06-20', 'Active');

INSERT INTO Transactions (AccountID, TransactionType, Amount, TransactionDate, Channel, Status)
VALUES
(1, 'Deposit', 10000, '2024-01-05', 'Branch', 'Completed'),
(1, 'Withdrawal', 3000, '2024-01-12', 'ATM', 'Completed'),
(2, 'Deposit', 15000, '2024-02-03', 'Branch', 'Completed'),
(2, 'Card Payment', 2500, '2024-02-18', 'POS', 'Completed'),
(3, 'Deposit', 30000, '2024-03-01', 'Online Banking', 'Completed'),
(3, 'Transfer Out', 5000, '2024-03-10', 'Mobile App', 'Completed'),
(4, 'Withdrawal', 2000, '2024-04-08', 'ATM', 'Completed'),
(5, 'Deposit', 12000, '2024-04-15', 'Branch', 'Completed'),
(6, 'Card Payment', 4500, '2024-05-02', 'POS', 'Completed'),
(7, 'Deposit', 40000, '2024-05-19', 'Online Banking', 'Completed'),
(8, 'Withdrawal', 1500, '2024-06-05', 'ATM', 'Completed'),
(7, 'Transfer Out', 7000, '2024-06-12', 'Mobile App', 'Completed'),
(2, 'Deposit', 8000, '2024-07-01', 'Branch', 'Completed'),
(4, 'Card Payment', 1800, '2024-07-09', 'POS', 'Completed'),
(5, 'Withdrawal', 2500, '2024-08-11', 'ATM', 'Completed'),
(6, 'Deposit', 22000, '2024-08-21', 'Online Banking', 'Completed');

INSERT INTO Beneficiaries (CustomerID, BeneficiaryName, BeneficiaryAccountNumber, BankName)
VALUES
(1, 'Yara Mostafa', 'ACC10002', 'Internal Bank'),
(2, 'Mohamed Khaled', 'ACC10001', 'Internal Bank'),
(3, 'Karim Tarek', 'ACC10007', 'Internal Bank'),
(4, 'Salma Hany', 'ACC10008', 'Internal Bank'),
(7, 'Ali Gamal', 'ACC10003', 'Internal Bank');

INSERT INTO Transfers (FromAccountID, ToAccountID, Amount, TransferDate, Status)
VALUES
(1, 2, 5000, '2024-01-20', 'Completed'),
(3, 7, 10000, '2024-03-15', 'Completed'),
(7, 3, 7000, '2024-06-12', 'Completed'),
(4, 8, 2500, '2024-07-18', 'Completed');

INSERT INTO Loans (CustomerID, BranchID, LoanType, LoanAmount, InterestRate, StartDate, EndDate, Status)
VALUES
(1, 1, 'Personal', 100000, 12.5, '2023-01-01', '2026-01-01', 'Active'),
(3, 3, 'Business', 250000, 15.0, '2023-03-01', '2027-03-01', 'Active'),
(5, 4, 'Car', 180000, 13.0, '2023-05-01', '2026-05-01', 'Active'),
(7, 5, 'Home', 500000, 10.5, '2023-07-01', '2033-07-01', 'Active');

INSERT INTO LoanPayments (LoanID, PaymentDate, AmountPaid, PaymentStatus)
VALUES
(1, '2024-01-10', 5000, 'Paid'),
(1, '2024-02-10', 5000, 'Paid'),
(2, '2024-03-15', 10000, 'Paid'),
(2, '2024-04-15', 10000, 'Late'),
(3, '2024-05-12', 7500, 'Paid'),
(4, '2024-06-20', 15000, 'Paid');