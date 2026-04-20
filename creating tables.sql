--create database demo_projects
--use demo_projects
--drop database demo_projects

-- 1. Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY,
    FullName NVARCHAR(100),
    DOB DATE,
    Email NVARCHAR(100),
    PhoneNumber NVARCHAR(20),
    Address NVARCHAR(255),
    NationalID NVARCHAR(50),
    TaxID NVARCHAR(50),
    EmploymentStatus NVARCHAR(50),
    AnnualIncome DECIMAL(18,2),
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME
);

-- 4. Branches
CREATE TABLE Branches (
    BranchID INT PRIMARY KEY IDENTITY,
    BranchName NVARCHAR(100),
    Address NVARCHAR(255),
    City NVARCHAR(50),
    State NVARCHAR(50),
    Country NVARCHAR(50),
    ManagerID INT,
    ContactNumber NVARCHAR(20)
);

-- 5. Employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY,
    BranchID INT,
    FullName NVARCHAR(100),
    Position NVARCHAR(50),
    Department NVARCHAR(50),
    Salary DECIMAL(18,2),
    HireDate DATE,
    Status NVARCHAR(20),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

-- Manager FK (self-reference after creation)
ALTER TABLE Branches
ADD CONSTRAINT FK_Branch_Manager FOREIGN KEY (ManagerID)
REFERENCES Employees(EmployeeID);

-- 2. Accounts
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    AccountType NVARCHAR(50),
    Balance DECIMAL(18,2),
    Currency NVARCHAR(10),
    Status NVARCHAR(20),
    BranchID INT,
    CreatedDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

-- 3. Transactions
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY IDENTITY,
    AccountID INT,
    TransactionType NVARCHAR(50),
    Amount DECIMAL(18,2),
    Currency NVARCHAR(10),
    Date DATETIME,
    Status NVARCHAR(20),
    ReferenceNo NVARCHAR(50),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

-- 6. CreditCards
CREATE TABLE CreditCards (
    CardID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    CardNumber NVARCHAR(20),
    CardType NVARCHAR(50),
    CVV NVARCHAR(5),
    ExpiryDate DATE,
    [Limit] DECIMAL(18,2),
    Status NVARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 7. CreditCardTransactions
CREATE TABLE CreditCardTransactions (
    TransactionID INT PRIMARY KEY IDENTITY,
    CardID INT,
    Merchant NVARCHAR(100),
    Amount DECIMAL(18,2),
    Currency NVARCHAR(10),
    Date DATETIME,
    Status NVARCHAR(20),
    FOREIGN KEY (CardID) REFERENCES CreditCards(CardID)
);

-- 8. OnlineBankingUsers
CREATE TABLE OnlineBankingUsers (
    UserID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    Username NVARCHAR(50),
    PasswordHash NVARCHAR(255),
    LastLogin DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 9. BillPayments
CREATE TABLE BillPayments (
    PaymentID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    BillerName NVARCHAR(100),
    Amount DECIMAL(18,2),
    Date DATETIME,
    Status NVARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 10. MobileBankingTransactions
CREATE TABLE MobileBankingTransactions (
    TransactionID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    DeviceID NVARCHAR(100),
    AppVersion NVARCHAR(20),
    TransactionType NVARCHAR(50),
    Amount DECIMAL(18,2),
    Date DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 11. Loans
CREATE TABLE Loans (
    LoanID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    LoanType NVARCHAR(50),
    Amount DECIMAL(18,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,
    Status NVARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 12. LoanPayments
CREATE TABLE LoanPayments (
    PaymentID INT PRIMARY KEY IDENTITY,
    LoanID INT,
    AmountPaid DECIMAL(18,2),
    PaymentDate DATE,
    RemainingBalance DECIMAL(18,2),
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);

-- 13. CreditScores
CREATE TABLE CreditScores (
    CustomerID INT PRIMARY KEY,
    CreditScore INT,
    UpdatedAt DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 14. DebtCollection
CREATE TABLE DebtCollection (
    DebtID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    AmountDue DECIMAL(18,2),
    DueDate DATE,
    CollectorAssigned NVARCHAR(100),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 15. KYC
CREATE TABLE KYC (
    KYCID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    DocumentType NVARCHAR(50),
    DocumentNumber NVARCHAR(50),
    VerifiedBy NVARCHAR(100),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 16. FraudDetection
CREATE TABLE FraudDetection (
    FraudID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    TransactionID INT,
    RiskLevel NVARCHAR(20),
    ReportedDate DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 17. AML Cases
CREATE TABLE AMLCases (
    CaseID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    CaseType NVARCHAR(50),
    Status NVARCHAR(20),
    InvestigatorID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 18. RegulatoryReports
CREATE TABLE RegulatoryReports (
    ReportID INT PRIMARY KEY IDENTITY,
    ReportType NVARCHAR(50),
    SubmissionDate DATE
);

-- 19. Departments
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY IDENTITY,
    DepartmentName NVARCHAR(100),
    ManagerID INT
);

-- 20. Salaries
CREATE TABLE Salaries (
    SalaryID INT PRIMARY KEY IDENTITY,
    EmployeeID INT,
    BaseSalary DECIMAL(18,2),
    Bonus DECIMAL(18,2),
    Deductions DECIMAL(18,2),
    PaymentDate DATE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- 21. EmployeeAttendance
CREATE TABLE EmployeeAttendance (
    AttendanceID INT PRIMARY KEY IDENTITY,
    EmployeeID INT,
    CheckInTime DATETIME,
    CheckOutTime DATETIME,
    TotalHours DECIMAL(5,2),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- 22. Investments
CREATE TABLE Investments (
    InvestmentID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    InvestmentType NVARCHAR(50),
    Amount DECIMAL(18,2),
    ROI DECIMAL(5,2),
    MaturityDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 23. StockTradingAccounts
CREATE TABLE StockTradingAccounts (
    AccountID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    BrokerageFirm NVARCHAR(100),
    TotalInvested DECIMAL(18,2),
    CurrentValue DECIMAL(18,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 24. ForeignExchange
CREATE TABLE ForeignExchange (
    FXID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    CurrencyPair NVARCHAR(20),
    ExchangeRate DECIMAL(10,4),
    AmountExchanged DECIMAL(18,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 25. InsurancePolicies
CREATE TABLE InsurancePolicies (
    PolicyID INT PRIMARY KEY IDENTITY,
    CustomerID INT,
    InsuranceType NVARCHAR(50),
    PremiumAmount DECIMAL(18,2),
    CoverageAmount DECIMAL(18,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 26. Claims
CREATE TABLE Claims (
    ClaimID INT PRIMARY KEY IDENTITY,
    PolicyID INT,
    ClaimAmount DECIMAL(18,2),
    Status NVARCHAR(20),
    FiledDate DATE,
    FOREIGN KEY (PolicyID) REFERENCES InsurancePolicies(PolicyID)
);

-- 27. UserAccessLogs
CREATE TABLE UserAccessLogs (
    LogID INT PRIMARY KEY IDENTITY,
    UserID INT,
    ActionType NVARCHAR(100),
    Timestamp DATETIME
);

-- 28. CyberSecurityIncidents
CREATE TABLE CyberSecurityIncidents (
    IncidentID INT PRIMARY KEY IDENTITY,
    AffectedSystem NVARCHAR(100),
    ReportedDate DATETIME,
    ResolutionStatus NVARCHAR(50)
);

-- 29. Merchants
CREATE TABLE Merchants (
    MerchantID INT PRIMARY KEY IDENTITY,
    MerchantName NVARCHAR(100),
    Industry NVARCHAR(50),
    Location NVARCHAR(100),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 30. MerchantTransactions
CREATE TABLE MerchantTransactions (
    TransactionID INT PRIMARY KEY IDENTITY,
    MerchantID INT,
    Amount DECIMAL(18,2),
    PaymentMethod NVARCHAR(50), 
    Date DATETIME,
    FOREIGN KEY (MerchantID) REFERENCES Merchants(MerchantID)
);
select * from INFORMATION_SCHEMA.TABLES
