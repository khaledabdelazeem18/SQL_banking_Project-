CREATE DATABASE EnterpriseBankDB;
GO

USE EnterpriseBankDB;
GO

CREATE TABlE Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Address VARCHAR(200),
    CreatedAt DATETIME DEFAULT GETDATE()
);

CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    BranchID INT NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    JobTitle VARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(12,2) CHECK (Salary >= 0),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    NationalID VARCHAR(20) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100),
    City VARCHAR(50),
    CreatedAt DATETIME DEFAULT GETDATE()
);

CREATE TABLE Currencies (
    CurrencyID INT IDENTITY(1,1) PRIMARY KEY,
    CurrencyCode VARCHAR(10) UNIQUE NOT NULL,
    CurrencyName VARCHAR(50) NOT NULL
);

CREATE TABLE Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    BranchID INT NOT NULL,
    CurrencyID INT NOT NULL,
    AccountNumber VARCHAR(30) UNIQUE NOT NULL,
    AccountType VARCHAR(30) CHECK (AccountType IN ('Savings', 'Current', 'Business')),
    Balance DECIMAL(14,2) DEFAULT 0 CHECK (Balance >= 0),
    Status VARCHAR(20) DEFAULT 'Active' CHECK (Status IN ('Active', 'Blocked', 'Closed')),
    OpenDate DATE DEFAULT GETDATE(),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (CurrencyID) REFERENCES Currencies(CurrencyID)
);

CREATE TABLE Cards (
    CardID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL,
    CardNumber VARCHAR(30) UNIQUE NOT NULL,
    CardType VARCHAR(20) CHECK (CardType IN ('Debit', 'Credit')),
    IssueDate DATE DEFAULT GETDATE(),
    ExpiryDate DATE NOT NULL,
    Status VARCHAR(20) DEFAULT 'Active' CHECK (Status IN ('Active', 'Blocked', 'Expired')),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

CREATE TABLE Transactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionType VARCHAR(20) CHECK (TransactionType IN ('Deposit', 'Withdrawal', 'Card Payment', 'Transfer In', 'Transfer Out')),
    Amount DECIMAL(14,2) NOT NULL CHECK (Amount > 0),
    TransactionDate DATETIME DEFAULT GETDATE(),
    Channel VARCHAR(30) CHECK (Channel IN ('Branch', 'ATM', 'Mobile App', 'Online Banking', 'POS')),
    Status VARCHAR(20) DEFAULT 'Completed' CHECK (Status IN ('Completed', 'Pending', 'Failed')),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

CREATE TABLE Beneficiaries (
    BeneficiaryID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    BeneficiaryName VARCHAR(100) NOT NULL,
    BeneficiaryAccountNumber VARCHAR(30) NOT NULL,
    BankName VARCHAR(100) DEFAULT 'Internal Bank',
    CreatedAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Transfers (
    TransferID INT IDENTITY(1,1) PRIMARY KEY,
    FromAccountID INT NOT NULL,
    ToAccountID INT NOT NULL,
    Amount DECIMAL(14,2) NOT NULL CHECK (Amount > 0),
    TransferDate DATETIME DEFAULT GETDATE(),
    Status VARCHAR(20) DEFAULT 'Completed' CHECK (Status IN ('Completed', 'Pending', 'Failed')),
    FOREIGN KEY (FromAccountID) REFERENCES Accounts(AccountID),
    FOREIGN KEY (ToAccountID) REFERENCES Accounts(AccountID),
    CHECK (FromAccountID <> ToAccountID)
);

CREATE TABLE Loans (
    LoanID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    BranchID INT NOT NULL,
    LoanType VARCHAR(30) CHECK (LoanType IN ('Personal', 'Car', 'Home', 'Business')),
    LoanAmount DECIMAL(14,2) NOT NULL CHECK (LoanAmount > 0),
    InterestRate DECIMAL(5,2) NOT NULL CHECK (InterestRate >= 0),
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Status VARCHAR(20) DEFAULT 'Active' CHECK (Status IN ('Active', 'Closed', 'Defaulted')),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
    CHECK (EndDate > StartDate)
);

CREATE TABLE LoanPayments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    LoanID INT NOT NULL,
    PaymentDate DATE DEFAULT GETDATE(),
    AmountPaid DECIMAL(14,2) NOT NULL CHECK (AmountPaid > 0),
    PaymentStatus VARCHAR(20) DEFAULT 'Paid' CHECK (PaymentStatus IN ('Paid', 'Late', 'Failed')),
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);

CREATE TABLE AuditLogs (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    TableName VARCHAR(50) NOT NULL,
    ActionType VARCHAR(20) NOT NULL,
    RecordID INT,
    ActionDate DATETIME DEFAULT GETDATE(),
    Description VARCHAR(255)
);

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

USE EnterpriseBankDB;
GO

create view vw_CustomerAccountSummary AS
SELECT
    c.CustomerID,
    c.FullName AS CustomerName,
    c.City,
    a.AccountID,
    a.AccountNumber,
    a.AccountType,
    a.Balance,
    a.Status AS AccountStatus,
    b.BranchName,
    cu.CurrencyCode
FROM Customers c
INNER JOIN Accounts a ON c.CustomerID = a.CustomerID
INNER JOIN Branches b ON a.BranchID = b.BranchID
INNER JOIN Currencies cu ON a.CurrencyID = cu.CurrencyID;
GO

CREATE VIEW vw_TransactionDetails AS
SELECT
    t.TransactionID,
    c.FullName AS CustomerName,
    a.AccountNumber,
    b.BranchName,
    t.TransactionType,
    t.Amount,
    t.Channel,
    t.Status,
    t.TransactionDate
FROM Transactions t
INNER JOIN Accounts a ON t.AccountID = a.AccountID
INNER JOIN Customers c ON a.CustomerID = c.CustomerID
INNER JOIN Branches b ON a.BranchID = b.BranchID;
GO

CREATE VIEW vw_LoanPaymentStatus AS
SELECT
    l.LoanID,
    c.FullName AS CustomerName,
    b.BranchName,
    l.LoanType,
    l.LoanAmount,
    l.InterestRate,
    l.Status AS LoanStatus,
    ISNULL(SUM(lp.AmountPaid), 0) AS TotalPaid,
    l.LoanAmount - ISNULL(SUM(lp.AmountPaid), 0) AS RemainingAmount
FROM Loans l
INNER JOIN Customers c ON l.CustomerID = c.CustomerID
INNER JOIN Branches b ON l.BranchID = b.BranchID
LEFT JOIN LoanPayments lp ON l.LoanID = lp.LoanID
GROUP BY
    l.LoanID,
    c.FullName,
    b.BranchName,
    l.LoanType,
    l.LoanAmount,
    l.InterestRate,
    l.Status;
GO

CREATE VIEW vw_BranchPerformance AS
SELECT
    b.BranchID,
    b.BranchName,
    b.City,
    COUNT(DISTINCT e.EmployeeID) AS TotalEmployees,
    COUNT(DISTINCT a.AccountID) AS TotalAccounts,
    COUNT(t.TransactionID) AS TotalTransactions,
    ISNULL(SUM(t.Amount), 0) AS TotalTransactionAmount
FROM Branches b
LEFT JOIN Employees e ON b.BranchID = e.BranchID
LEFT JOIN Accounts a ON b.BranchID = a.BranchID
LEFT JOIN Transactions t ON a.AccountID = t.AccountID
GROUP BY
    b.BranchID,
    b.BranchName,
    b.City;
GO

CREATE VIEW vw_CardStatusReport AS
SELECT
    c.FullName AS CustomerName,
    a.AccountNumber,
    ca.CardNumber,
    ca.CardType,
    ca.Status AS CardStatus,
    ca.IssueDate,
    ca.ExpiryDate
FROM Cards ca
INNER JOIN Accounts a ON ca.AccountID = a.AccountID
INNER JOIN Customers c ON a.CustomerID = c.CustomerID;
GO

USE EnterpriseBankDB;
GO

--   BASIC QUERIES 

-- 1. Active accounts
SELECT AccountID, AccountNumber, AccountType, Balance, Status
FROM Accounts
WHERE Status = 'Active';

-- 2. Blocked cards
SELECT CardID, CardNumber, CardType, Status
FROM Cards
WHERE Status = 'Blocked';

-- 3. High-value loans above 150,000
SELECT LoanID, CustomerID, LoanType, LoanAmount, Status
FROM Loans
WHERE LoanAmount > 150000;

-- 4. Completed transactions
SELECT TransactionID, AccountID, TransactionType, Amount, Channel, TransactionDate
FROM Transactions
WHERE Status = 'Completed';

-- 5. Accounts with balance above 80,000
SELECT AccountNumber, AccountType, Balance
FROM Accounts
WHERE Balance > 80000;



   -- PART 2: joins 

-- 6. Customer accounts with branch and currency
select 
    c.FullName as CustomerName,
    a.AccountNumber,
    a.AccountType,
    a.Balance,
    b.BranchName,
    cu.CurrencyCode
FROM Customers c
JOIN Accounts a on c.CustomerID = a.CustomerID
JOIN Branches b on a.BranchID = b.BranchID
JOIN Currencies cu on a.CurrencyID = cu.CurrencyID
ORDER BY a.Balance DESC;

-- 7. Transaction details with customer and branch
SELECT
    t.TransactionID,
    c.FullName AS CustomerName,
    a.AccountNumber,
    b.BranchName,
    t.TransactionType,
    t.Amount,
    t.Channel,
    t.TransactionDate
FROM Transactions t
JOIN Accounts a ON t.AccountID = a.AccountID
JOIN Customers c ON a.CustomerID = c.CustomerID
JOIN Branches b ON a.BranchID = b.BranchID
ORDER BY t.TransactionDate;

-- 8. Loan details with customer and branch
select 
    l.LoanID,
    c.FullName as CustomerName,
    b.BranchName,
    l.LoanType,
    l.LoanAmount,
    l.InterestRate,
    l.Status
FROM Loans l
JOIN Customers c on l.CustomerID = c.CustomerID
JOIN Branches b ON l.BranchID = b.BranchID;

-- 9. Transfer sender and receiver details
Select
    tr.TransferID,
    sender.FullName as SenderName,
    fa.AccountNumber AS FromAccount,
    receiver.FullName AS ReceiverName,
    ta.AccountNumber AS ToAccount,
    tr.Amount,
    tr.TransferDate
FROM Transfers tr
JOIN Accounts fa ON tr.FromAccountID = fa.AccountID
JOIN Customers sender ON fa.CustomerID = sender.CustomerID
JOIN Accounts ta ON tr.ToAccountID = ta.AccountID
JOIN Customers receiver ON ta.CustomerID = receiver.CustomerID;

-- 10. Card ownership details
SELECT
    c.FullName AS CustomerName,
    a.AccountNumber,
    ca.CardNumber,
    ca.CardType,
    ca.Status AS CardStatus
FROM Cards ca
JOIN Accounts a ON ca.AccountID = a.AccountID
JOIN Customers c ON a.CustomerID = c.CustomerID;


-- PART 3: AGGREGATION QUERIES

-- 11. Total balance by branch
select
    b.BranchName,
    COUNT(a.AccountID) as TotalAccounts,
    SUM(a.Balance) as TotalBalance
FROM Branches b
JOIN Accounts a on b.BranchID = a.BranchID
GROUP BY b.BranchName
ORDER BY TotalBalance DESC;

-- 12. Total transaction amount by channel
SELECT
    Channel,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY Channel
ORDER BY TotalAmount DESC;

-- 13. Monthly transaction performance
SELECT
    YEAR(TransactionDate) AS TransactionYear,
    MONTH(TransactionDate) AS TransactionMonth,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
ORDER BY TransactionYear, TransactionMonth;

-- 14. Loan repayment summary
SELECT
    l.LoanID,
    c.FullName AS CustomerName,
    l.LoanType,
    l.LoanAmount,
    ISNULL(SUM(lp.AmountPaid), 0) AS TotalPaid,
    l.LoanAmount - ISNULL(SUM(lp.AmountPaid), 0) AS RemainingAmount
FROM Loans l
JOIN Customers c ON l.CustomerID = c.CustomerID
LEFT JOIN LoanPayments lp ON l.LoanID = lp.LoanID
GROUP BY l.LoanID, c.FullName, l.LoanType, l.LoanAmount
ORDER BY RemainingAmount DESC;

-- 15. Number of customers by city
SELECT
    City,
    COUNT(CustomerID) AS TotalCustomers
FROM Customers
GROUP BY City
ORDER BY TotalCustomers DESC;


--  ADVANCED SQL 

-- 16. Rank customers by total account balance
SELECT
    c.FullName,
    SUM(a.Balance) AS TotalBalance,
    RANK() OVER (ORDER BY SUM(a.Balance) DESC) AS BalanceRank
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
GROUP BY c.FullName;

-- 17. Top account in each branch
WITH RankedAccounts AS (
    SELECT
        b.BranchName,
        c.FullName AS CustomerName,
        a.AccountNumber,
        a.Balance,
        ROW_NUMBER() OVER (
            PARTITION BY b.BranchID
            ORDER BY a.Balance DESC
        ) AS rn
    FROM Accounts a
    JOIN Customers c ON a.CustomerID = c.CustomerID
    JOIN Branches b ON a.BranchID = b.BranchID
)
SELECT BranchName, CustomerName, AccountNumber, Balance
FROM RankedAccounts
WHERE rn = 1;

-- 18. Running transaction amount per account
SELECT
    a.AccountNumber,
    t.TransactionDate,
    t.TransactionType,
    t.Amount,
    SUM(t.Amount) OVER (
        PARTITION BY a.AccountID
        ORDER BY t.TransactionDate
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTransactionAmount
FROM Accounts a
JOIN Transactions t ON a.AccountID = t.AccountID
ORDER BY a.AccountNumber, t.TransactionDate;

-- 19. Previous transaction amount using LAG
SELECT
    a.AccountNumber,
    t.TransactionDate,
    t.TransactionType,
    t.Amount,
    LAG(t.Amount) OVER (
        PARTITION BY a.AccountID
        ORDER BY t.TransactionDate
    ) AS PreviousTransactionAmount
FROM Accounts a
JOIN Transactions t ON a.AccountID = t.AccountID;

-- 20. Customer value segmentation
SELECT
    c.FullName,
    SUM(a.Balance) AS TotalBalance,
    CASE
        WHEN SUM(a.Balance) >= 100000 THEN 'High Value'
        WHEN SUM(a.Balance) >= 50000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS CustomerSegment
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
GROUP BY c.FullName;

-- 21. Customers who have loans
SELECT
    c.FullName
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Loans l
    WHERE l.CustomerID = c.CustomerID
);

-- 22. Accounts with no card
SELECT
    a.AccountID,
    a.AccountNumber,
    c.FullName AS CustomerName
FROM Accounts a
JOIN Customers c ON a.CustomerID = c.CustomerID
WHERE NOT EXISTS (
    SELECT 1
    FROM Cards ca
    WHERE ca.AccountID = a.AccountID
);

-- 23. Late loan payments
SELECT
    c.FullName,
    l.LoanType,
    lp.PaymentDate,
    lp.AmountPaid,
    lp.PaymentStatus
FROM LoanPayments lp
JOIN Loans l ON lp.LoanID = l.LoanID
JOIN Customers c ON l.CustomerID = c.CustomerID
WHERE lp.PaymentStatus = 'Late';

-- 24. Dense rank branches by transaction amount
WITH BranchTransactions AS (
    SELECT
        b.BranchName,
        ISNULL(SUM(t.Amount), 0) AS TotalTransactionAmount
    FROM Branches b
    LEFT JOIN Accounts a ON b.BranchID = a.BranchID
    LEFT JOIN Transactions t ON a.AccountID = t.AccountID
    GROUP BY b.BranchName
)
SELECT
    BranchName,
    TotalTransactionAmount,
    DENSE_RANK() OVER (ORDER BY TotalTransactionAmount DESC) AS BranchRank
FROM BranchTransactions;

-- 25. Union of customers with loans and customers with blocked cards
SELECT DISTINCT c.FullName, 'Has Loan' AS CustomerFlag
FROM Customers c
JOIN Loans l ON c.CustomerID = l.CustomerID

UNION

SELECT DISTINCT c.FullName, 'Has Blocked Card' AS CustomerFlag
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
JOIN Cards ca ON a.AccountID = ca.AccountID
WHERE ca.Status = 'Blocked';

---  INDEXES 


-- 1. Improve joins between Accounts and Customers
CREATE INDEX idx_Accounts_CustomerID
ON Accounts(CustomerID);

-- 2. Improve joins between Accounts and Branches
CREATE INDEX idx_Accounts_BranchID
ON Accounts(BranchID);

-- 3. Improve transaction analysis by account
CREATE INDEX idx_Transactions_AccountID
ON Transactions(AccountID);

-- 4. Improve monthly transaction reports
CREATE INDEX idx_Transactions_TransactionDate
ON Transactions(TransactionDate);

-- 5. Improve transaction filtering by type
CREATE INDEX idx_Transactions_Type
ON Transactions(TransactionType);

-- 6. Improve loan reports by customer
CREATE INDEX idx_Loans_CustomerID
ON Loans(CustomerID);

-- 7. Improve loan payment analysis
CREATE INDEX idx_LoanPayments_LoanID
ON LoanPayments(LoanID);

-- 8. Improve transfer analysis by source account
CREATE INDEX idx_Transfers_FromAccountID
ON Transfers(FromAccountID);

-- 9. Improve transfer analysis by destination account
CREATE INDEX idx_Transfers_ToAccountID
ON Transfers(ToAccountID);

-- 10. Improve card reporting by account
CREATE INDEX idx_Cards_AccountID
ON Cards(AccountID);
GO
