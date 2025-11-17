-- Task 3 SQL Queries

-- 1. Get first 10 orders
SELECT Order_ID, Customer_Name, Order_Date
FROM orders
LIMIT 10;

-- 2. Orders from USA
SELECT Order_ID, Customer_Name, Country, Sales
FROM orders
WHERE Country = 'USA';

-- 3. Orders sorted by Sales descending
SELECT Order_ID, Customer_Name, Sales
FROM orders
ORDER BY Sales DESC;

-- 4. Total sales per Country
SELECT Country, SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Country
ORDER BY Total_Sales DESC;

-- 5. Customers with more than 2 orders
SELECT Customer_Name
FROM orders
GROUP BY Customer_Name
HAVING COUNT(Order_ID) > 2;

-- 6. Create view of sales per Category
CREATE VIEW Sales_By_Category AS
SELECT Category, SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Category;
