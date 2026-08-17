-- ============================================================
-- E-COMMERCE SALES & CUSTOMER SEGMENTATION ANALYSIS
-- ============================================================

-- 1. Overall Business Metrics
SELECT
    COUNT(DISTINCT CustomerID) AS Total_Customers,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    COUNT(DISTINCT StockCode) AS Total_Products,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM ecommerce_customer_segmentation;


-- 2. Revenue by Country
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM ecommerce_customer_segmentation
GROUP BY Country
ORDER BY Total_Revenue DESC;


-- 3. Top 10 Products by Revenue
SELECT
    StockCode,
    Description,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM ecommerce_customer_segmentation
GROUP BY StockCode, Description
ORDER BY Total_Revenue DESC
LIMIT 10;


-- 4. Revenue by Customer Segment
SELECT
    Customer_Segment,
    COUNT(DISTINCT CustomerID) AS Customers,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM ecommerce_customer_segmentation
GROUP BY Customer_Segment
ORDER BY Total_Revenue DESC;


-- 5. Average Revenue by Customer Segment
SELECT
    Customer_Segment,
    COUNT(DISTINCT CustomerID) AS Customers,
    ROUND(AVG(Monetary), 2) AS Average_Customer_Revenue
FROM ecommerce_customer_segmentation
GROUP BY Customer_Segment
ORDER BY Average_Customer_Revenue DESC;


-- 6. Top 10 Customers
SELECT
    CustomerID,
    ROUND(MAX(Monetary), 2) AS Customer_Revenue,
    MAX(Frequency) AS Number_of_Orders,
    MAX(Recency) AS Recency_Days
FROM ecommerce_customer_segmentation
GROUP BY CustomerID
ORDER BY Customer_Revenue DESC
LIMIT 10;


-- 7. Monthly Revenue
SELECT
    strftime('%Y-%m', InvoiceDate) AS Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM ecommerce_customer_segmentation
GROUP BY Month
ORDER BY Month;


-- 8. Revenue by RFM Score
SELECT
    RFM_Score,
    COUNT(DISTINCT CustomerID) AS Customers,
    ROUND(SUM(Revenue), 2) AS Revenue
FROM ecommerce_customer_segmentation
GROUP BY RFM_Score
ORDER BY RFM_Score DESC;