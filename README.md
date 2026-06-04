# Banking Analytics SQL Project

## Project Overview

This project analyzes banking transaction data using SQL. The objective is to understand customer transactions, account balances, spending patterns, transaction channels, customer segments, and possible risk indicators using MySQL queries.

## Dataset

The dataset contains banking transaction records with details such as:

- Transaction ID
- Account ID
- Transaction Amount
- Transaction Type
- Transaction Date
- Account Balance
- Customer Age
- Customer Occupation
- Transaction Channel
- Location
- Login Attempts

## Tools Used

- MySQL
- SQL
- GitHub

## SQL Concepts Used

- Database creation
- SELECT statements
- Aggregate functions
- GROUP BY
- ORDER BY
- LIMIT
- CASE statements
- Subqueries
- Common Table Expressions (CTE)
- Window functions
- RANK
- DENSE_RANK
- ROW_NUMBER
- LAG
- LEAD
- NTILE
- Views

## Analysis Performed

### 1. Basic Data Exploration

- Counted total records
- Viewed sample records
- Checked table structure
- Calculated total, average, minimum, and maximum transaction amount

### 2. Transaction Analysis

- Transaction count by transaction type
- Transaction count by channel
- Total transaction amount by location
- Highest transaction amounts

### 3. Customer Analysis

- Top accounts by total spending
- Customer occupation wise spending
- Age group wise transaction count
- Customer segmentation based on spending

### 4. Account Balance Analysis

- Top accounts by highest account balance
- Ranking accounts using RANK, DENSE_RANK, and ROW_NUMBER

### 5. Advanced SQL Analysis

- Running total using window functions
- Previous transaction analysis using LAG
- Next transaction analysis using LEAD
- Customer segmentation using NTILE
- Above-average spending customers using CTE
- Customer transaction summary using SQL View

### 6. Risk Analysis

- Accounts with multiple login attempts
- Risk category classification using CASE statement

## Key Business Insights

- Identified high-value customers based on total spending.
- Found accounts with the highest account balances.
- Analyzed customer spending patterns by occupation and age group.
- Compared transaction activity across different channels and locations.
- Detected possible risky accounts using login attempts.
- Created a customer transaction summary view for easier reporting.

## Project File

The complete SQL script is available here:

[banking_analytics_sql_project.sql](./banking_analytics_sql_project.sql)

## Author

Sumit Joshi
