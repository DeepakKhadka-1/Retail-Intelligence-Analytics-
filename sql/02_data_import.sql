USE retail_db;

CREATE TABLE retail_sales (
Row_ID INT,
Order_ID VARCHAR(50),
Order_Date VARCHAR(30),
Ship_Date VARCHAR(30),
Ship_Mode VARCHAR(50),
Customer_ID VARCHAR(50),
Customer_Name VARCHAR(255),
Segment VARCHAR(50),
Country VARCHAR(100),
City VARCHAR(100),
State VARCHAR(100),
Postal_Code INT,
Region VARCHAR(50),
Product_ID VARCHAR(100),
Category VARCHAR(100),
Sub_Category VARCHAR(100),
Product_Name TEXT,
Sales FLOAT,
Quantity INT,
Discount FLOAT,
Profit FLOAT,
Year INT,
Month INT,
Profit_Margin FLOAT,
Shipping_Days INT
);

-- Purpose: Create retail table
-- Why using it: Store cleaned retail dataset
-- Expected output: retail_sales table created


USE retail_db;

-- Purpose: Select retail database
-- Why using it: Run analysis in correct database
-- Expected output: Database changed



SELECT COUNT(*) 
FROM retail_sales;

-- Purpose: Count total records
-- Why using it: Verify import success
-- Business use: Ensure all transactions loaded
-- Expected output: Around 9994








