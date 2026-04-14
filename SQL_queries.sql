What are the top 5 products by sales?
Which region generates highest profit?
What is the monthly sales trend?
Which category gives maximum profit?
Does discount affect profit negatively?
Which segment buys the most?
Which state has highest sales?

USE superstore;
SHOW TABLES;
SELECT Product_Name, SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 5;

SELECT Region, SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Region
ORDER BY Total_Profit DESC;

SELECT MONTH(Order_Date) AS Month, SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Month
ORDER BY Month;

SELECT Category, SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Category
ORDER BY Total_Profit DESC;

SELECT Discount, AVG(Profit) AS Avg_Profit
FROM orders
GROUP BY Discount
ORDER BY Discount;

SELECT Segment, SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Segment
ORDER BY Total_Sales DESC;

SELECT State, SUM(Sales) AS Total_Sales
FROM orders
GROUP BY State
ORDER BY Total_Sales DESC;