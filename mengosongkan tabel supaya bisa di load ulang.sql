USE DWH;
GO
TRUNCATE TABLE dw.FactTransaction;  -- kalau sudah ada
TRUNCATE TABLE dw.DimAccount;       -- supaya FK nanti aman
TRUNCATE TABLE dw.DimBranch;
TRUNCATE TABLE dw.DimCustomer;
