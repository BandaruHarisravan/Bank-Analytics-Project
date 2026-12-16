create database bank_analytics;

USE bank_analytics;

SHOW TABLES;
SELECT COUNT(*) AS Total_Records
FROM bank_data;

-- 1
SELECT ROUND(SUM(`Loan Amount`),2) AS Total_Loan_Amount
FROM bank_data;


-- 2
SELECT COUNT(DISTINCT `Account ID`) AS Total_Loans
FROM bank_data;


-- 3
SELECT ROUND(SUM(`Total Pymnt`),2) AS Total_Collection
FROM bank_data;


-- 4
SELECT ROUND(SUM(`Total Rrec int`),2) AS Total_Interest
FROM bank_data;


-- 5
SELECT
    COUNT(DISTINCT `Account ID`) AS Default_Loan_Count
FROM bank_data
WHERE TRIM(`Is Default Loan`) = 'Y';


-- 6
SELECT
    ROUND(
        COUNT(DISTINCT CASE
            WHEN TRIM(`Is Default Loan`) = 'Y'
            THEN `Account ID`
        END) * 100.0
        / NULLIF(COUNT(DISTINCT `Account ID`), 0),
        2
    ) AS Default_Loan_Rate
FROM bank_data;


-- 7
SELECT
    COUNT(DISTINCT `Client id`) AS Delinquent_Client_Count
FROM bank_data
WHERE TRIM(`Is Delinquent Loan`) = 'Y';


-- 8
SELECT
    ROUND(
        COUNT(DISTINCT CASE
            WHEN TRIM(`Is Delinquent Loan`) = 'Y'
            THEN `Client id`
        END) * 100.0
        / NULLIF(COUNT(DISTINCT `Client id`), 0),
        2
    ) AS Delinquent_Client_Rate
FROM bank_data;


-- 9
SELECT
    COUNT(DISTINCT `Account ID`) AS No_Verified_Loan_Count
FROM bank_data
WHERE TRIM(`Verification Status`) = 'Not Verified';





