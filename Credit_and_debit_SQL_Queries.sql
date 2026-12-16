USE bank_analytics;
SET SESSION sql_mode = 'ANSI_QUOTES';

ALTER TABLE cd_data
CHANGE COLUMN `ï»¿Customer ID`
`Customer ID` TEXT;

-- KPIs 1 to 4: Total Credit, Total Debit, Credit-to-Debit Ratio & Net Flow
SELECT 
    ROUND(SUM(CASE WHEN "Transaction Type" = 'Credit' THEN Amount ELSE 0 END), 2) AS Total_Credit_Amount,
    ROUND(SUM(CASE WHEN "Transaction Type" = 'Debit' THEN Amount ELSE 0 END), 2) AS Total_Debit_Amount,
    ROUND(
        SUM(CASE WHEN "Transaction Type" = 'Credit' THEN Amount ELSE 0 END) / 
        NULLIF(SUM(CASE WHEN "Transaction Type" = 'Debit' THEN Amount ELSE 0 END), 0), 
    2) AS Credit_to_Debit_Ratio,
    ROUND(
        SUM(CASE WHEN "Transaction Type" = 'Credit' THEN Amount ELSE 0 END) - 
        SUM(CASE WHEN "Transaction Type" = 'Debit' THEN Amount ELSE 0 END), 
    2) AS Net_Transaction_Amount
FROM cd_data;

-- KPI 5: Account Activity Ratio
SELECT 
    "Customer ID",
    "Customer Name",
    COUNT(*) AS Total_Transactions,
    MAX(Balance) AS Account_Balance,
    ROUND(COUNT(*) / NULLIF(MAX(Balance), 0), 4) AS Account_Activity_Ratio
FROM cd_data
GROUP BY  "Customer ID", "Customer Name"
ORDER BY Account_Activity_Ratio DESC;

-- KPI 6A: Transactions Per Day
SELECT 
    DATE("Transaction Date") AS Txn_Day,
    COUNT(*) AS Total_Transactions
FROM cd_data
GROUP BY DATE("Transaction Date")
ORDER BY Txn_Day;

-- KPI 6B: Transactions Per Week
SELECT 
    YEAR("Transaction Date") AS Txn_Year,
    WEEK("Transaction Date") AS Txn_Week,
    COUNT(*) AS Total_Transactions
FROM cd_data
GROUP BY YEAR("Transaction Date"), WEEK("Transaction Date")
ORDER BY Txn_Year, Txn_Week;

-- KPI 6C: Transactions Per Month
SELECT 
    DATE_FORMAT("Transaction Date", '%Y-%m') AS Txn_Month,
    COUNT(*) AS Total_Transactions
FROM cd_data
GROUP BY Txn_Month
ORDER BY Txn_Month;

-- KPI 7: Total Transaction Amount by Branch
SELECT 
    Branch,
    ROUND(SUM(Amount), 2) AS Total_Transaction_Amount,
    COUNT(*) AS Total_Transactions
FROM cd_data
GROUP BY Branch
ORDER BY Total_Transaction_Amount DESC;