SELECT
Customer_Name,
ROUND(SUM(Sales),2) AS Total_Sales,
RANK() OVER(
ORDER BY SUM(Sales) DESC
) AS Customer_Rank
FROM retail_sales
GROUP BY Customer_Name;

-- Purpose: Rank customers based on sales
-- Why using it: Identify highest revenue customers
-- Business use: Customer prioritization and retention
-- Expected output: Customer ranking by sales

SELECT
Customer_Name,
ROUND(SUM(Sales),2) AS Total_Sales,
DENSE_RANK() OVER(
ORDER BY SUM(Sales) DESC
) AS Dense_Customer_Rank
FROM retail_sales
GROUP BY Customer_Name;

-- Purpose: Create continuous customer ranking
-- Why using it: Avoid skipped rank values
-- Business use: Better customer comparison
-- Expected output: Dense ranking of customers

SELECT
Customer_Name,
ROUND(SUM(Sales),2) AS Total_Sales,
ROW_NUMBER() OVER(
ORDER BY SUM(Sales) DESC
) AS Row_Num
FROM retail_sales
GROUP BY Customer_Name;

-- Purpose: Generate unique sequence number
-- Why using it: Every customer gets unique order
-- Business use: Customer prioritization
-- Expected output: Sequential customer numbering

SELECT
Year,
Month,
ROUND(SUM(Sales),2) AS Monthly_Sales,
ROUND(
SUM(SUM(Sales)) OVER(
ORDER BY Year,Month
),2
) AS Running_Total
FROM retail_sales
GROUP BY Year,Month
ORDER BY Year,Month;

-- Purpose: Calculate cumulative sales trend
-- Why using it: Track business growth over time
-- Business use: Measure revenue progression
-- Expected output: Monthly sales and running total

SELECT
Year,
Month,
ROUND(SUM(Sales),2) AS Monthly_Sales,
ROUND(
AVG(SUM(Sales)) OVER(
ORDER BY Year,Month
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
),2
) AS Moving_Average
FROM retail_sales
GROUP BY Year,Month
ORDER BY Year,Month;

-- Purpose: Calculate moving average sales
-- Why using it: Reduce monthly fluctuations
-- Business use: Identify trend direction
-- Expected output: Monthly sales with moving average

SELECT
Customer_Name,
ROUND(SUM(Sales),2) AS Total_Sales,
NTILE(4) OVER(
ORDER BY SUM(Sales) DESC
) AS Customer_Group
FROM retail_sales
GROUP BY Customer_Name;

-- Purpose: Divide customers into groups
-- Why using it: Segment customers by spending
-- Business use: Customer tier analysis
-- Expected output: Customers divided into 4 groups

SELECT
Category,
Year,
ROUND(SUM(Sales),2) AS Total_Sales,
LAG(
ROUND(SUM(Sales),2)
) OVER(
PARTITION BY Category
ORDER BY Year
) AS Previous_Year_Sales
FROM retail_sales
GROUP BY Category,Year
ORDER BY Category,Year;

-- Purpose: Compare current and previous sales
-- Why using it: Measure yearly growth
-- Business use: Trend analysis by category
-- Expected output: Current year sales and previous year sales

SELECT
Category,
Year,
ROUND(SUM(Sales),2) AS Total_Sales,
LEAD(
ROUND(SUM(Sales),2)
) OVER(
PARTITION BY Category
ORDER BY Year
) AS Next_Year_Sales
FROM retail_sales
GROUP BY Category,Year
ORDER BY Category,Year;

-- Purpose: Compare current and future sales
-- Why using it: Analyze forward trend movement
-- Business use: Growth forecasting
-- Expected output: Current year sales and next year sales

SELECT
Customer_Name,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(
SUM(Sales)/
SUM(SUM(Sales)) OVER()*100,
2
) AS Contribution_Percent
FROM retail_sales
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;

-- Purpose: Calculate customer contribution percentage
-- Why using it: Identify customer impact on revenue
-- Business use: Focus on high value customers
-- Expected output: Customer sales contribution percentage