CREATE DATABASE ecommerce_analysis;

USE ecommerce_analysis;
SELECT * 
FROM orders
LIMIT 2;


-- to find the total sale-- 
select round(sum(sales),2) as total_sales
from orders;

-- To find the total Profit-- 
select round(sum(profit),2) as total_profit
from orders;

-- Finding Top 10 Products by Sales-- 

select `Product Name`,
round(sum(sales),2) as revenue
from orders
group by `Product Name`
order by revenue desc
limit 10;

-- Finding Sales by Region-- 

select region, round(sum(sales),2) as total_sales
from orders
group by region
order by total_sales desc;

-- Finding Monthly Sales Trend-- 

SELECT 
    MONTH(`Order Date`) AS month_number,
    ROUND(SUM(sales),2) AS monthly_sales
FROM orders
GROUP BY MONTH(`Order Date`)
ORDER BY month_number;

SELECT `Order Date`
FROM orders
LIMIT 5;

UPDATE orders
SET `Order Date` = STR_TO_DATE(`Order Date`, '%m/%d/%Y');


-- Find Top 5 Customers-- 

SELECT 
    `Customer Name`,
    ROUND(SUM(sales),2) AS total_spent
FROM orders
GROUP BY `Customer Name`
ORDER BY total_spent DESC
LIMIT 5;

SET SQL_SAFE_UPDATES = 0;

