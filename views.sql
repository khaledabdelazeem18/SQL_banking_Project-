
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