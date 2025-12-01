USE DWH;
GO

SELECT 
    t.TransactionID,
    c.CustomerName,
    t.TransactionDate,
    a.AccountType,
    a.Balance,          -- saldo dari DimAccount
    t.Amount,           -- nilai transaksi
    t.TransactionType
FROM dw.FactTransaction t
JOIN dw.DimAccount   a ON t.AccountKey  = a.AccountKey
JOIN dw.DimCustomer  c ON t.CustomerKey = c.CustomerKey
WHERE c.CustomerName LIKE '%SHELLY JUWITA%'   -- atau '%Shelly%'
ORDER BY 
    t.TransactionDate,
    t.TransactionID;
