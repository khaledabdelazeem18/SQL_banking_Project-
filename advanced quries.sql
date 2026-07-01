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
