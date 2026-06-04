CREATE DATABASE banking_analytics;

USE banking_analytics;

SHOW TABLES;

SELECT COUNT(*)
FROM bank_transactions_data_2_augmented_clean_2;

SELECT *
FROM bank_transactions_data_2_augmented_clean_2
LIMIT 5;

DESCRIBE bank_transactions_data_2_augmented_clean_2;

SELECT SUM(TransactionAmount) AS Total_Amount
FROM bank_transactions_data_2_augmented_clean_2;

SELECT AVG(TransactionAmount) AS Avg_Amount
FROM bank_transactions_data_2_augmented_clean_2;

SELECT MAX(TransactionAmount) AS Highest_Transaction
FROM bank_transactions_data_2_augmented_clean_2;

SELECT MIN(TransactionAmount) AS Lowest_Transaction
FROM bank_transactions_data_2_augmented_clean_2;

SELECT TransactionType,
COUNT(*) AS Total_Transactions
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY TransactionType;

SELECT Channel,
COUNT(*) AS Total_Transactions
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY Channel
ORDER BY Total_Transactions DESC;

SELECT
    Location,
    SUM(TransactionAmount) AS Total_Amount
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY Location
ORDER BY Total_Amount DESC
LIMIT 10;

SELECT
    AccountID,
    SUM(TransactionAmount) AS Total_Spending
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY AccountID
ORDER BY Total_Spending DESC
LIMIT 10;

SELECT
    CustomerOccupation,
    SUM(TransactionAmount) AS Total_Spending
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY CustomerOccupation
ORDER BY Total_Spending DESC;

SELECT
    CASE
        WHEN CustomerAge < 25 THEN 'Young'
        WHEN CustomerAge BETWEEN 25 AND 45 THEN 'Adult'
        ELSE 'Senior'
    END AS Age_Group,
    COUNT(*) AS Total_Transactions
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY Age_Group;

SELECT
    Location,
    SUM(TransactionAmount) AS Total_Amount
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY Location
ORDER BY Total_Amount DESC
LIMIT 10;

SELECT
    AccountID,
    SUM(TransactionAmount) AS Total_Spending
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY AccountID
ORDER BY Total_Spending DESC
LIMIT 10;

SELECT
    CustomerOccupation,
    SUM(TransactionAmount) AS Total_Spending
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY CustomerOccupation
ORDER BY Total_Spending DESC;

SELECT
    CustomerOccupation,
    AVG(TransactionAmount) AS Avg_Transaction
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY CustomerOccupation
ORDER BY Avg_Transaction DESC;

SELECT
    AccountID,
    MAX(AccountBalance) AS Balance
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY AccountID
ORDER BY Balance DESC
LIMIT 10;

SELECT
    AccountID,
    Balance,
    RANK() OVER(ORDER BY Balance DESC) AS Balance_Rank
FROM
(
    SELECT
        AccountID,
        MAX(AccountBalance) AS Balance
    FROM bank_transactions_data_2_augmented_clean_2
    GROUP BY AccountID
) t
LIMIT 10;

SELECT
    AccountID,
    Balance,
    DENSE_RANK() OVER(ORDER BY Balance DESC) AS Dense_Balance_Rank
FROM
(
    SELECT
        AccountID,
        MAX(AccountBalance) AS Balance
    FROM bank_transactions_data_2_augmented_clean_2
    GROUP BY AccountID
) t
LIMIT 10;

SELECT
    AccountID,
    Balance,
    ROW_NUMBER() OVER(ORDER BY Balance DESC) AS Row_Num
FROM
(
    SELECT
        AccountID,
        MAX(AccountBalance) AS Balance
    FROM bank_transactions_data_2_augmented_clean_2
    GROUP BY AccountID
) t
LIMIT 10;

SELECT
    AccountID,
    TransactionDate,
    TransactionAmount,
    SUM(TransactionAmount) OVER(
        PARTITION BY AccountID
        ORDER BY STR_TO_DATE(TransactionDate, '%m/%d/%Y %H:%i')
    ) AS Running_Total
FROM bank_transactions_data_2_augmented_clean_2;

SELECT
    AccountID,
    TransactionDate,
    TransactionAmount,
    LAG(TransactionAmount) OVER(
        PARTITION BY AccountID
        ORDER BY STR_TO_DATE(TransactionDate, '%m/%d/%Y %H:%i')
    ) AS Previous_Transaction
FROM bank_transactions_data_2_augmented_clean_2;

SELECT
    AccountID,
    TransactionDate,
    TransactionAmount,
    TransactionAmount - LAG(TransactionAmount) OVER(
        PARTITION BY AccountID
        ORDER BY STR_TO_DATE(TransactionDate, '%m/%d/%Y %H:%i')
    ) AS Difference_From_Previous
FROM bank_transactions_data_2_augmented_clean_2;

SELECT
    AccountID,
    TransactionDate,
    TransactionAmount,
    LEAD(TransactionAmount) OVER(
        PARTITION BY AccountID
        ORDER BY STR_TO_DATE(TransactionDate, '%m/%d/%Y %H:%i')
    ) AS Next_Transaction
FROM bank_transactions_data_2_augmented_clean_2;

SELECT
    AccountID,
    Total_Spending,
    NTILE(4) OVER(ORDER BY Total_Spending DESC) AS Customer_Segment
FROM
(
    SELECT
        AccountID,
        SUM(TransactionAmount) AS Total_Spending
    FROM bank_transactions_data_2_augmented_clean_2
    GROUP BY AccountID
) t;

WITH Customer_Spending AS
(
    SELECT
        AccountID,
        SUM(TransactionAmount) AS Total_Spending
    FROM bank_transactions_data_2_augmented_clean_2
    GROUP BY AccountID
)
SELECT *
FROM Customer_Spending
WHERE Total_Spending >
(
    SELECT AVG(Total_Spending)
    FROM Customer_Spending
)
ORDER BY Total_Spending DESC;

WITH Customer_Balance AS
(
    SELECT
        AccountID,
        MAX(AccountBalance) AS Balance
    FROM bank_transactions_data_2_augmented_clean_2
    GROUP BY AccountID
)
SELECT
    AccountID,
    Balance,
    RANK() OVER(ORDER BY Balance DESC) AS Balance_Rank
FROM Customer_Balance;

ALTER TABLE bank_transactions_data_2_augmented_clean_2
CHANGE COLUMN `ï»¿TransactionID` TransactionID TEXT;

SELECT
    TransactionID,
    AccountID,
    TransactionAmount,
    TransactionType,
    Channel,
    Location
FROM bank_transactions_data_2_augmented_clean_2
WHERE TransactionAmount >
(
    SELECT AVG(TransactionAmount)
    FROM bank_transactions_data_2_augmented_clean_2
)
ORDER BY TransactionAmount DESC;

SELECT
    AccountID,
    COUNT(*) AS Total_Transactions,
    MAX(LoginAttempts) AS Max_Login_Attempts,
    SUM(TransactionAmount) AS Total_Amount
FROM bank_transactions_data_2_augmented_clean_2
WHERE LoginAttempts > 1
GROUP BY AccountID
ORDER BY Max_Login_Attempts DESC, Total_Amount DESC;

SELECT
    AccountID,
    COUNT(*) AS Total_Transactions,
    SUM(TransactionAmount) AS Total_Amount,
    MAX(LoginAttempts) AS Max_Login_Attempts,
    CASE
        WHEN MAX(LoginAttempts) >= 4 THEN 'High Risk'
        WHEN MAX(LoginAttempts) BETWEEN 2 AND 3 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS Risk_Category
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY AccountID
ORDER BY Max_Login_Attempts DESC, Total_Amount DESC;

SELECT
    YEAR(STR_TO_DATE(TransactionDate, '%m/%d/%Y %H:%i')) AS Year,
    MONTH(STR_TO_DATE(TransactionDate, '%m/%d/%Y %H:%i')) AS Month,
    COUNT(*) AS Total_Transactions,
    SUM(TransactionAmount) AS Total_Amount,
    AVG(TransactionAmount) AS Avg_Amount
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY Year, Month
ORDER BY Year, Month;

CREATE VIEW customer_transaction_summary AS
SELECT
    AccountID,
    COUNT(*) AS Total_Transactions,
    SUM(TransactionAmount) AS Total_Spending,
    AVG(TransactionAmount) AS Avg_Transaction,
    MAX(AccountBalance) AS Highest_Balance,
    AVG(AccountBalance) AS Avg_Balance,
    MAX(LoginAttempts) AS Max_Login_Attempts
FROM bank_transactions_data_2_augmented_clean_2
GROUP BY AccountID;

SELECT *
FROM customer_transaction_summary
ORDER BY Total_Spending DESC
LIMIT 10;

SELECT
    CASE
        WHEN Total_Spending >= 100000 THEN 'Premium Customer'
        WHEN Total_Spending >= 75000 THEN 'High Value Customer'
        WHEN Total_Spending >= 50000 THEN 'Medium Value Customer'
        ELSE 'Low Value Customer'
    END AS Customer_Category,
    COUNT(*) AS Total_Customers
FROM customer_transaction_summary
GROUP BY Customer_Category
ORDER BY Total_Customers DESC;













