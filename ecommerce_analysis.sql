
-- ==================================================
-- E-COMMERCE SALES & CUSTOMER BEHAVIOUR ANALYSIS
-- SQL PROJECT
-- ==================================================


-- 1. TOTAL REVENUE
SELECT
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM sales;


-- 2. TOTAL NUMBER OF ORDERS
SELECT
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM sales;


-- 3. TOP 10 COUNTRIES BY REVENUE
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM sales
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;


-- 4. TOP 10 PRODUCTS BY REVENUE
SELECT
    Description,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM sales
GROUP BY Description
ORDER BY Total_Revenue DESC
LIMIT 10;


-- 5. MONTHLY REVENUE ANALYSIS
SELECT
    strftime('%Y-%m', InvoiceDate) AS Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM sales
GROUP BY Month
ORDER BY Month;


-- 6. TOP 10 REPEAT CUSTOMERS
SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Spent
FROM sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
HAVING COUNT(DISTINCT InvoiceNo) > 1
ORDER BY Total_Spent DESC
LIMIT 10;
