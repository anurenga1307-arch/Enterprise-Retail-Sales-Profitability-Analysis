SELECT SUM(Sales) AS Total_Sales
FROM sales;

-- Category-wise Sales
SELECT Category, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Category;

-- Region-wise Sales
SELECT Region, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Category-wise Profit
SELECT Category, SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Monthly Sales Analysis
SELECT
    MONTH(Order_Date) AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY MONTH(Order_Date)
ORDER BY Sales_Month;

-- Top 10 Products by Sales
SELECT Product_Name, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- Customer Segment-wise Sales
SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    COUNT(Order_ID) AS Total_Orders
FROM sales
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- Average Order Value
SELECT
    SUM(Sales) / COUNT(DISTINCT Order_ID) AS Average_Order_Value
FROM sales;

-- Overall Profit Margin
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2)
    AS Profit_Margin_Percentage
FROM sales;

-- Shipping Mode Analysis
SELECT
    Ship_Mode,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Shipping_Cost) AS Total_Shipping_Cost
FROM sales
GROUP BY Ship_Mode
ORDER BY Total_Sales DESC;

-- Payment Mode Analysis
SELECT
    Payment_Mode,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Payment_Mode
ORDER BY Total_Orders DESC;

-- Top 10 Cities by Sales
SELECT
    City,
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;

-- Discount Impact Analysis
SELECT
    Discount,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Discount
ORDER BY Discount;

-- High-Value Orders
SELECT
    Order_ID,
    Product_Name,
    Sales,
    Profit
FROM sales
WHERE Sales > 5000;

-- High Sales and High Profit
SELECT
    Order_ID,
    Product_Name,
    Sales,
    Profit
FROM sales
WHERE Sales > 5000 AND Profit > 1000;

-- High Sales or High Profit
SELECT
    Order_ID,
    Product_Name,
    Sales,
    Profit
FROM sales
WHERE Sales > 5000 OR Profit > 2000;

-- Category Filter using IN
SELECT
    Order_ID,
    Category,
    Product_Name,
    Sales
FROM sales
WHERE Category IN ('Technology', 'Furniture');

-- Sales Range using BETWEEN
SELECT
    Order_ID,
    Product_Name,
    Sales,
    Profit
FROM sales
WHERE Sales BETWEEN 1000 AND 5000;

-- Search Products using LIKE
SELECT
    Product_Name,
    Category,
    Sales,
    Profit
FROM sales
WHERE Product_Name LIKE '%Chair%';

-- Exclude Technology Category
SELECT
    Order_ID,
    Category,
    Product_Name,
    Sales
FROM sales
WHERE Category NOT IN ('Technology');

-- Display Unique Categories
SELECT DISTINCT Category
FROM sales;

-- Top 10 Highest Profit Orders
SELECT
    Order_ID,
    Product_Name,
    Sales,
    Profit
FROM sales
ORDER BY Profit DESC
LIMIT 10;

-- Top 10 Lowest Profit Orders
SELECT
    Order_ID,
    Product_Name,
    Sales,
    Profit
FROM sales
ORDER BY Profit ASC
LIMIT 10;

-- Top 10 Highest Sales Orders
SELECT
    Order_ID,
    Product_Name,
    Sales,
    Profit
FROM sales
ORDER BY Sales DESC
LIMIT 10;
