create database nykaa_data;
use nykaa_data;
select * from Channel;
select  * from customers;
select  * from orders;
select * from products;

describe orders;
ALTER TABLE products
    RENAME COLUMN `ï»¿Product ID` TO product_id,
    RENAME COLUMN `Product Name` TO product_name,
    RENAME COLUMN `Brand` TO brand,
    RENAME COLUMN `Category` TO category,
    RENAME COLUMN `MRP (â‚¹)` TO mrp;
    
ALTER TABLE customers
    RENAME COLUMN `ï»¿Customer ID` TO customer_id,
    RENAME COLUMN `Welcome Offer` TO welcome_offer,
    RENAME COLUMN `First Order Date` TO first_order_date,
    RENAME COLUMN `City Tier` TO city_tier,
    RENAME COLUMN `City` TO city,
    RENAME COLUMN `Age Group` TO age_group,
    RENAME COLUMN `Acquisition Channel` TO acquisition_channel;
    
    ALTER TABLE channels
    RENAME COLUMN `ï»¿Acquisition Channel` TO acquisition_channel,
    RENAME COLUMN `Channel Type` TO channel_type,
    RENAME COLUMN `Spend Jun-Aug (â‚¹)` TO spend_jun_aug,
	RENAME COLUMN `What the money paid` TO what_money_paid;
    
    ALTER TABLE orders
    RENAME COLUMN `ï»¿Order ID` TO order_id,
    RENAME COLUMN `Order Date` TO order_date,
    RENAME COLUMN `Customer ID` TO customer_id,
    RENAME COLUMN `Product ID` TO product_id,
    RENAME COLUMN `Quantity` TO quantity,
    RENAME COLUMN `Discount %` TO discount_percent,
    RENAME COLUMN `Order Type` TO order_type;
    
----------------- Business Insight ----------------------
-- KPI's  
-- Total Revenue
SELECT
    ROUND(SUM(p.mrp * o.quantity * (1 - o.discount_percent / 100)) / 1000000, 2) AS total_revenue_million
FROM orders AS o
JOIN products AS p
    ON o.product_id = p.product_id; -- 2.18M 
    
-- Total Customers 
select count(distinct customer_id) as Total_cutomers from customers; --  total Customes : 2000

-- Total Orders 
select count(distinct order_id)  as total_order from orders; -- Total Orders : 3028

-- Repeated Customes;
SELECT
    COUNT(*) AS repeated_customers
FROM (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(DISTINCT order_id) > 1
) AS repeat_buyers; --  603

-- Repeated Rate 
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS repeat_customer_rate_pct
FROM (
    SELECT customer_id, COUNT(DISTINCT order_id) AS order_count
    FROM orders
    GROUP BY customer_id
) AS customer_orders;

--  CAC 
SELECT
    ROUND(
        (SELECT SUM(spend_jun_aug) FROM channel)
        / (SELECT COUNT(DISTINCT customer_id) FROM customers)
        / 100000,
        2
    ) AS cac_lakhs;