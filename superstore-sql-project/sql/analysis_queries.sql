--sales analysis queries will go here
SELECT COUNT (*) FROM superstore_sales;
---BUSINESS OVERVIEW
--Total Revenue
SELECT ROUND(SUM(sales),2) AS total_revenue
FROM superstore_sales;
--Total Profit
SELECT ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales;
--Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales;
-- Average Profit per Order Analysis
SELECT ROUND(AVG(order_profit), 2) AS avg_profit_per_order
FROM (
    SELECT order_id,
           SUM(profit) AS order_profit
    FROM superstore_sales
    GROUP BY order_id
) AS order_level;
---PRODUCT ANALYSIS
--Top 10 Products by Sales
SELECT product_name,
       ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;
--Most Ordered Products
SELECT product_name,
       SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 10;
--Products Making Losses
SELECT product_name,
       ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit ;
--Most Profitable Products
SELECT product_name, 
        ROUND(SUM(profit),2) AS total_profit
FROM superstore_sales
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10; 
--Products with High Salaes but low Profit
SELECT product_name, 
        ROUND(SUM(sales),2) AS total_sales,
        ROUND(SUM(profit),2) AS total_profit
FROM superstore_sales
GROUP BY product_name
HAVING SUM(sales) > 1000
ORDER BY total_profit ASC;
--
---REGIONAL ANALYSIS
--Sales by Region
SELECT region,
       ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;
---TIME ANALYSIS
--Monthly Sales Trend
SELECT 
    TO_CHAR(TO_DATE(order_date, 'MM/DD/YYYY'), 'YYYY-MM') AS month,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM superstore_sales
GROUP BY month
ORDER BY month;
--Sales by Year
SELECT 
    EXTRACT(YEAR FROM TO_DATE(order_date, 'MM/DD/YYYY')) AS year,
    ROUND(SUM(sales), 2) AS yearly_sales
FROM superstore_sales
GROUP BY year
ORDER BY yearly_sales DESC;
--Yearly Sales and Profit Analysis
SELECT 
    EXTRACT(YEAR FROM TO_DATE(order_date, 'MM/DD/YYYY')) AS year,
    ROUND(SUM(sales), 2) AS yearly_sales,
    ROUND(SUM(profit), 2) AS yearly_profit
FROM superstore_sales
GROUP BY year
ORDER BY year;
---CUSTOMER ANALYSIS
--Top Customers by Profit
SELECT customer_name, ROUND(SUM(PROFIT),2) AS total_profit_per_customer
FROM superstore_sales
GROUP BY customer_name
ORDER BY total_profit_per_customer DESC
LIMIT 10;

SELECT 
    EXTRACT(YEAR FROM TO_DATE(order_date, 'MM/DD/YYYY')) AS year,
    ROUND(SUM(profit), 2) AS yearly_profit
FROM superstore_sales
GROUP BY year
ORDER BY yearly_profit ASC;            