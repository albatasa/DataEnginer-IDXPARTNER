USE DWH;
GO

CREATE VIEW dw.v_DailyTransactionSummary
AS
SELECT 
    CAST(TransactionDate AS date) AS [Date],
    COUNT(*)                     AS TotalTransactions,
    SUM(Amount)                  AS TotalAmount
FROM dw.FactTransaction
GROUP BY 
    CAST(TransactionDate AS date);
GO
