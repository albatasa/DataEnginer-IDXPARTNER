-- Pastikan dulu kita sedang di DB DWH
USE DWH;
GO

-- Pastikan schema dw sudah ada
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'dw')
BEGIN
    EXEC('CREATE SCHEMA dw');
END
GO

-- Kalau FactTransaction sudah pernah ada, hapus dulu biar nggak bentrok
IF OBJECT_ID('dw.FactTransaction') IS NOT NULL
    DROP TABLE dw.FactTransaction;
GO

-- Buat FactTransaction
CREATE TABLE dw.FactTransaction(
    TransactionKey     BIGINT IDENTITY(1,1) PRIMARY KEY,
    TransactionID      VARCHAR(50),                -- degenerate key (from source)
    TransactionDate    DATETIME2 NOT NULL,
    AccountKey         INT NOT NULL,
    CustomerKey        INT NOT NULL,
    BranchKey          INT NULL,
    TransactionType    VARCHAR(20),                -- Deposit/Withdrawal/Transfer etc.
    Amount             DECIMAL(18,2) NOT NULL,

    CONSTRAINT FK_Fact_Account
        FOREIGN KEY (AccountKey)  REFERENCES dw.DimAccount(AccountKey),
    CONSTRAINT FK_Fact_Customer
        FOREIGN KEY (CustomerKey) REFERENCES dw.DimCustomer(CustomerKey),
    CONSTRAINT FK_Fact_Branch
        FOREIGN KEY (BranchKey)   REFERENCES dw.DimBranch(BranchKey)
);
GO

-- Index tanggal (buat query per hari/bulan lebih cepat)
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = 'IX_FactTransaction_Date'
      AND object_id = OBJECT_ID('dw.FactTransaction')
)
BEGIN
    CREATE INDEX IX_FactTransaction_Date 
        ON dw.FactTransaction(TransactionDate);
END
GO

-- Index unik di dimensi (kalau belum ada)
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = 'UX_DimCustomer_BK'
      AND object_id = OBJECT_ID('dw.DimCustomer')
)
BEGIN
    CREATE UNIQUE INDEX UX_DimCustomer_BK 
        ON dw.DimCustomer(CustomerID);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = 'UX_DimAccount_BK'
      AND object_id = OBJECT_ID('dw.DimAccount')
)
BEGIN
    CREATE UNIQUE INDEX UX_DimAccount_BK  
        ON dw.DimAccount(AccountID);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = 'UX_DimBranch_BK'
      AND object_id = OBJECT_ID('dw.DimBranch')
)
BEGIN
    CREATE UNIQUE INDEX UX_DimBranch_BK   
        ON dw.DimBranch(BranchID);
END
GO
