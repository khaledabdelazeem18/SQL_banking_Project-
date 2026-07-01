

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