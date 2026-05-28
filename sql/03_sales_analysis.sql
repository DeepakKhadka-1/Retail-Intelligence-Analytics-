USE retail_db;

SELECT
ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales;

-- Purpose: Calculate total business revenue
-- Why using it: Measure overall sales performance
-- Business use: First KPI in analysis
-- Expected output: Total sales value

SELECT
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales;

-- Purpose: Calculate overall profit
-- Why using it: Revenue alone cannot show performance
-- Business use: Measure profitability
-- Expected output: Total profit value


SELECT
ROUND(AVG(Sales),2) AS Average_Sales
FROM retail_sales;

-- Purpose: Calculate average order value
-- Why using it: Understand customer spending behavior
-- Business use: Analyze transaction size
-- Expected output: Average sales value

SELECT
Category,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Purpose: Compare category sales and profit
-- Why using it: Revenue and profit should be analyzed together
-- Business use: Identify strongest and weakest categories
-- Expected output: Sales and profit values for Technology, Furniture and Office Supplies


SELECT
Region,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Purpose: Compare regional sales and profit
-- Why using it: Different regions perform differently
-- Business use: Identify strongest and weakest markets
-- Expected output: Sales and profit values for West, East, South and Central regions

SELECT
Segment,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- Purpose: Compare customer segment sales and profit
-- Why using it: Customer groups contribute differently
-- Business use: Identify most valuable customer segment
-- Expected output: Sales and profit values for Consumer, Corporate and Home Office

SELECT
Sub_Category,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Sub_Category
ORDER BY Total_Profit ASC;

-- Purpose: Compare product sub-category sales and profit
-- Why using it: High sales products may still create losses
-- Business use: Identify loss-making and profitable products
-- Expected output: Sub-category sales and profit sorted from lowest profit to highest


SELECT
Discount,
ROUND(AVG(Profit),2) AS Average_Profit
FROM retail_sales
GROUP BY Discount
ORDER BY Discount;
-- Purpose: Analyze discount impact on profit
-- Why using it: Higher discounts may reduce earnings
-- Business use: Identify discount levels causing losses
-- Expected output: Average profit for each discount level

SELECT
Month,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Month
ORDER BY Total_Sales DESC;

-- Purpose: Compare monthly sales and profit
-- Why using it: Business performance changes over time
-- Business use: Identify peak and low performing months
-- Expected output: Monthly sales and profit values

SELECT
State,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY State
ORDER BY Total_Profit ASC
LIMIT 10;

-- Purpose: Identify lowest profit states
-- Why using it: Some locations may create losses
-- Business use: Identify weak markets
-- Expected output: Bottom 10 states by profit

SELECT
State,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY State
ORDER BY Total_Profit DESC
LIMIT 10;

-- Purpose: Identify highest profit states
-- Why using it: Strong markets help understand success areas
-- Business use: Find regions suitable for expansion
-- Expected output: Top 10 profit generating states