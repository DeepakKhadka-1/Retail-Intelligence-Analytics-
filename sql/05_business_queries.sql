SELECT
Category,
COUNT(*) AS Total_Orders
FROM retail_sales
GROUP BY Category
ORDER BY Total_Orders DESC;

-- Purpose: Count orders by category
-- Why using it: Understand category demand
-- Business use: Identify most ordered category
-- Expected output: Order count for each category

SELECT
Ship_Mode,
ROUND(AVG(Shipping_Days),2) AS Avg_Shipping_Days
FROM retail_sales
GROUP BY Ship_Mode
ORDER BY Avg_Shipping_Days;

-- Purpose: Analyze shipping performance
-- Why using it: Delivery speed affects customer experience
-- Business use: Compare shipping methods
-- Expected output: Average delivery days for each shipping mode

SELECT
Region,
ROUND(AVG(Discount),2) AS Avg_Discount,
ROUND(AVG(Profit),2) AS Avg_Profit
FROM retail_sales
GROUP BY Region
ORDER BY Avg_Discount DESC;

-- Purpose: Compare regional discount and profit
-- Why using it: Discounts may impact earnings
-- Business use: Identify risky discount regions
-- Expected output: Region-wise average discount and profit

SELECT
Year,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Year
ORDER BY Year;

-- Purpose: Compare yearly business performance
-- Why using it: Measure growth over years
-- Business use: Identify revenue trend
-- Expected output: Year-wise sales and profit

SELECT
Category,
ROUND(AVG(Shipping_Days),2) AS Avg_Shipping_Days,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Category
ORDER BY Avg_Shipping_Days DESC;

-- Purpose: Compare category shipping time and profit
-- Why using it: Delivery efficiency may affect performance
-- Business use: Identify categories needing logistics improvement
-- Expected output: Shipping days and profit by category

SELECT
Segment,
ROUND(AVG(Discount),2) AS Avg_Discount,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Segment
ORDER BY Avg_Discount DESC;

-- Purpose: Compare customer segment discount and profit
-- Why using it: Different customers receive different discounts
-- Business use: Identify profitable customer groups
-- Expected output: Segment-wise discount and profit analysis


SELECT
Ship_Mode,
COUNT(*) AS Total_Orders,
ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY Ship_Mode
ORDER BY Total_Sales DESC;

-- Purpose: Compare shipping mode usage and sales
-- Why using it: Delivery method impacts operations
-- Business use: Identify most used shipping channel
-- Expected output: Orders and sales by shipping mode

SELECT
Category,
ROUND(AVG(Discount),2) AS Avg_Discount,
ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Category
ORDER BY Avg_Discount DESC;

-- Purpose: Compare category discount and profit
-- Why using it: Discount strategy affects profitability
-- Business use: Identify risky categories
-- Expected output: Discount and profit by category