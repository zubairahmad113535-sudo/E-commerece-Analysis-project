create database primore;
use primore;
ALTER TABLE ecomarace RENAME TO E_commerce;
select count(*) from ecomerace;
CREATE TABLE ecomerace (
    order_id        VARCHAR(30),
    order_date      DATE,
    month           VARCHAR(15),
    ship_date       DATE,
    ship_mode       VARCHAR(30),
    customer_name   VARCHAR(100),
    segment         VARCHAR(30),
    state           VARCHAR(60),
    country         VARCHAR(60),
    market          VARCHAR(30),
    region          VARCHAR(30),
    product_id      VARCHAR(30),
    category        VARCHAR(50),
    sub_category    VARCHAR(50),
    sales           DECIMAL(12,2),
    quantity        INT,
    discount        DECIMAL(5,3),
    profit          DECIMAL(12,2),
    shipping_cost   DECIMAL(12,2),
    order_priority  VARCHAR(20),
    year            INT,
    product_name    VARCHAR(200)
);

-- 1. Top 10 profitable products
SELECT product_name,
       ROUND(SUM(profit), 2) AS total_profit
FROM ecomerace
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

--- Canon imageCLASS 2200 Advanced Copier	25199.94
--- Cisco Smart Phone, Full Size	17238.52
--- Motorola Smart Phone, Full Size	17027.14
--- Hoover Stove, Red	11807.96
--- Sauder Classic Bookcase, Traditional	10672.06

-- 2. Top 10 customers by sales
SELECT customer_name,
       SUM(Sales) AS total_sales
FROM sales_data
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 3. Region-wise total sales
SELECT region,
       SUM(Sales) AS total_sales
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;

-- 4. Category-wise average profit
SELECT category,
       ROUND(AVG(profit), 2) AS avg_profit
FROM sales_data
GROUP BY category
ORDER BY avg_profit DESC;

-- 5. Highest discount category (by average discount)
SELECT category,
       ROUND(AVG(discount), 4) AS avg_discount
FROM sales_data
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 1;

-- 6. Orders with negative profit
SELECT order_id, order_date, customer_name,
       product_name, Sales, discount, profit
FROM sales_data
WHERE profit < 0
ORDER BY profit ASC;

-- 7. Monthly sales trend
SELECT YEAR(order_date)  AS year,
       MONTH(order_date) AS month,
       SUM(Sales)        AS total_sales
FROM sales_data
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- 8. Market-wise revenue analysis
SELECT market,
       SUM(Sales)                      AS total_revenue,
       ROUND(SUM(profit), 2)           AS total_profit,
       COUNT(DISTINCT order_id)        AS total_orders,
       ROUND(SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM sales_data), 2) AS pct_of_total
FROM sales_data
GROUP BY market
ORDER BY total_revenue DESC;

-- 9. Top-performing sub-categories
SELECT sub_category,
       SUM(Sales)            AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales_data
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 10;

-- 10. Ship mode usage analysis
SELECT ship_mode,
       COUNT(*)                         AS order_lines,
       COUNT(DISTINCT order_id)         AS orders,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales_data), 2) AS pct_usage,
       ROUND(AVG(shipping_cost), 2)     AS avg_shipping_cost,
       ROUND(AVG(DATEDIFF(ship_date, order_date)), 1) AS avg_days_to_ship
FROM sales_data
GROUP BY ship_mode
ORDER BY order_lines DESC;