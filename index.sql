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