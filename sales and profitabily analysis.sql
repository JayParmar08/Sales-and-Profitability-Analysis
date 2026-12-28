CREATE DATABASE sales_analysis;

USE sales_analysis;

SELECT * FROM sales_data;

-- Total Sales, Profit and Quantity
SELECT SUM(Sales) as Total_sales, SUM(Quantity) as Total_Quantity,
SUM(Profit) as Total_Profit FROM sales_data;

-- Category-wise sales and profit.
SELECT Category, SUM(Sales) as Total_Sales, 
SUM(Profit) as Total_Profit
FROM sales_data
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Region-wise performance

SELECT Region, SUM(Sales) as Total_Sales,
SUM(Profit) as Total_Profit
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Top 10 profitable products

SELECT Product, SUM(Sales) as Total_Sales,
SUM(Profit) as Total_Profit 
FROM sales_data
GROUP BY Product
ORDER BY Total_Profit DESC
LIMIT 10;

-- Products generating losses

SELECT Product, SUM(Profit) as Total_Profit
FROM sales_data
GROUP BY Product 
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

-- Monthly sales performance
SELECT YEAR(date) as Year, MONTH(date) as Month,
SUM(Sales) as Monthy_sales,
SUM(Profit) as Monthly_Profit
FROM sales_data
GROUP BY Year(date), MONTH(date)
ORDER BY Year, Month;

-- Segment-wise profitability

SELECT Segment, SUM(Sales) as Total_Sales,
SUM(Profit) as Total_Profit,
ROUND ((SUM(Profit) / SUM(Sales)) * 100, 2) as Profit_Margin
FROM sales_data
GROUP BY Segment;

-- Analyse discount impact
SELECT Discount, 
SUM(Sales) as Total_Sales,
SUM(Profit) as Total_Profit,
AVG(Profit) as Avg_Profit
FROM sales_data
GROUP BY Discount
ORDER BY Discount;

-- Shipping performance

SELECT Ship_Mode, COUNT(*) as total_orders, 
AVG(datediff(ship_date, date)) as avg_ship
FROM sales_data
GROUP BY Ship_Mode;

-- CTE to find the most profitable categories

WITH category_Profit AS (
SELECT Category, SUM(Profit) as total_profit
FROM sales_data
GROUP BY Category
)
SELECT *
FROM Category_Profit
ORDER BY Total_Profit DESC;


-- Discount Impact on Margins

SELECT CASE
	WHEN Discount = 0 THEN '0% (No Discount)'
	WHEN Discount <= 0.15 THEN '1% - 15%'
	WHEN Discount <= 0.30 THEN '16% - 30%'
	ELSE '30%+'
END AS discount_tier,
COUNT(*) AS orders,
ROUND(AVG(Discount) * 100, 1) AS avg_discount_pct,
ROUND(SUM(Sales), 2) AS total_sales,
ROUND(SUM(Profit), 2) AS total_profit,
ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS effective_margin_pct
FROM sales_data
GROUP BY 1
ORDER BY avg_discount_pct;

-- Shipping Mode & Delivery SLA Breakdown

SELECT Ship_Mode, Payment_Method,
COUNT(*) as orders,
ROUND(AVG(Delivery_Days), 2) as avg_delivery_days,
MIN(Delivery_Days) as Min_Delivery_days,
MAX(Delivery_Days) as Max_Delivery_Days
FROM sales_data
GROUP BY Ship_Mode, Payment_Method
ORDER BY orders DESC;
