USE DWH;
GO

SELECT 
    CAST(TransactionDate AS date) AS [Date],
    COUNT(*)                     AS TotalTransactions,
    SUM(Amount)                  AS TotalAmount
FROM dw.FactTransaction
GROUP BY 
    CAST(TransactionDate AS date)
ORDER BY 
    [Date];
