-- Pastikan pakai database DWH
USE DWH;
GO

-- Kalau schema dw belum ada, buat dulu
IF NOT EXISTS (
    SELECT 1 FROM sys.schemas WHERE name = 'dw'
)
BEGIN
    EXEC('CREATE SCHEMA dw');
END
GO

-- DimCustomer
IF OBJECT_ID('dw.DimCustomer') IS NOT NULL
    DROP TABLE dw.DimCustomer;
GO

CREATE TABLE dw.DimCustomer(
    CustomerKey      INT IDENTITY(1,1) PRIMARY KEY,    -- surrogate key
    CustomerID       VARCHAR(50) UNIQUE,               -- business key dari sumber
    CustomerName     VARCHAR(200),
    Address          VARCHAR(300),
    CityName         VARCHAR(100),
    StateName        VARCHAR(100),
    Age              INT,
    Gender           VARCHAR(20),
    Email            VARCHAR(200),
    RowIsCurrent     BIT DEFAULT(1),                   -- kalau nanti pakai SCD
    RowStartDate     DATETIME2 DEFAULT SYSUTCDATETIME(),
    RowEndDate       DATETIME2 NULL
);
GO

-- DimAccount
IF OBJECT_ID('dw.DimAccount') IS NOT NULL
    DROP TABLE dw.DimAccount;
GO

CREATE TABLE dw.DimAccount(
    AccountKey       INT IDENTITY(1,1) PRIMARY KEY,
    AccountID        VARCHAR(50) UNIQUE,               -- business key
    AccountType      VARCHAR(50),
    Balance          DECIMAL(18,2),
    Status           VARCHAR(20),                      -- Active/Inactive
    CustomerID       VARCHAR(50)                       -- referensi ke DimCustomer.CustomerID
);
GO

-- DimBranch
IF OBJECT_ID('dw.DimBranch') IS NOT NULL
    DROP TABLE dw.DimBranch;
GO

CREATE TABLE dw.DimBranch(
    BranchKey        INT IDENTITY(1,1) PRIMARY KEY,
    BranchID         VARCHAR(50) UNIQUE,
    BranchName       VARCHAR(200),
    CityName         VARCHAR(100),
    StateName        VARCHAR(100)
);
GO
