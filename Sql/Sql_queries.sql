CREATE DATABASE IF NOT EXISTS regional_sales;
USE regional_sales;

CREATE TABLE sales (
    `order_number`        VARCHAR(20),
    `order_date`          DATE,
    `customer_name`       VARCHAR(100),
    `channel`             VARCHAR(20),
    `product_name`        VARCHAR(50),
    `quantity`            INT,
    `unit_price`          DECIMAL(10,2),
    `revenue`             DECIMAL(12,2),
    `cost`                DECIMAL(10,4),
    `state`               VARCHAR(5),
    `state_name`          VARCHAR(50),
    `us_region`           VARCHAR(20),
    `lat`                 DECIMAL(10,5),
    `lon`                 DECIMAL(10,5),
    `budget`              DECIMAL(12,3),
    `total_cost`          DECIMAL(12,4),
    `profit`              DECIMAL(12,4),
    `profit_margin_pct`   DECIMAL(6,2),
    `order_month_name`    VARCHAR(15),
    `order_month_num`     INT,
    `order_month`         VARCHAR(10),
    `order_year`          INT,
    `year_month`          VARCHAR(10)
);

USE regional_sales;
SELECT COUNT(*) AS total_rows FROM sales;

SELECT * FROM sales LIMIT 5;

# 1. Overall Business Performance
SELECT 
    ROUND(SUM(revenue)/1000000, 2) AS total_revenue_m,
    ROUND(SUM(profit)/1000000, 2) AS total_profit_m,
    ROUND(SUM(profit)/SUM(revenue)*100, 2) AS profit_margin_pct,
    COUNT(DISTINCT order_number) AS total_orders
FROM sales;

# 2. Region Performance
SELECT 
    us_region,
    ROUND(SUM(revenue)/1000000, 2) AS revenue_m,
    ROUND(SUM(profit)/1000000, 2) AS profit_m,
    ROUND(SUM(profit)/SUM(revenue)*100, 2) AS margin_pct,
    COUNT(DISTINCT order_number) AS total_orders
FROM sales
GROUP BY us_region
ORDER BY revenue_m DESC;

#3. Monthly Trend
SELECT 
    `year_month`,
    ROUND(SUM(revenue)/1000000, 2) AS revenue_m
FROM sales
WHERE order_year != 2018
GROUP BY `year_month`
ORDER BY `year_month`;

# 4. Monthly Growth
WITH monthly AS (
    SELECT 
        `year_month`,
        SUM(revenue) AS revenue
    FROM sales
    WHERE order_year != 2018
    GROUP BY `year_month`
)
SELECT 
    `year_month`,
    ROUND(revenue/1000000, 2) AS revenue_m,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY `year_month`)) 
        / LAG(revenue) OVER (ORDER BY `year_month`) * 100
    ,2) AS mom_growth_pct
FROM monthly;

# 5. Channel Performance
SELECT 
    channel,
    ROUND(SUM(revenue)/1000000, 2) AS revenue_m,
    ROUND(SUM(profit)/SUM(revenue)*100, 2) AS margin_pct,
    COUNT(DISTINCT order_number) AS total_orders,
    ROUND(SUM(revenue)/COUNT(DISTINCT order_number), 0) AS avg_order_value
FROM sales
GROUP BY channel
ORDER BY revenue_m DESC;

# 6. Product Performance
SELECT 
    product_name,
    ROUND(SUM(revenue)/1000000, 2) AS revenue_m,
    ROUND(SUM(profit)/1000000, 2) AS profit_m,
    ROUND(SUM(profit)/SUM(revenue)*100, 2) AS margin_pct
FROM sales
GROUP BY product_name
ORDER BY revenue_m DESC
LIMIT 10;

# 7. Worst Products
SELECT 
    product_name,
    ROUND(SUM(revenue)/1000000, 2) AS revenue_m,
    ROUND(SUM(profit)/1000000, 2) AS profit_m,
    ROUND(SUM(profit)/SUM(revenue)*100, 2) AS margin_pct
FROM sales
GROUP BY product_name
ORDER BY margin_pct ASC
LIMIT 10;

# 8. Budget vs Actual
SELECT
    product_name,
    ROUND(SUM(revenue)/1000000, 2) AS actual_m,
    ROUND(MAX(budget)/1000000, 2) AS budget_m,
    ROUND((SUM(revenue) - MAX(budget))/1000000, 2) AS variance_m,
    ROUND((SUM(revenue) - MAX(budget))/MAX(budget)*100, 1) AS variance_pct,
    CASE
        WHEN SUM(revenue) >= MAX(budget) THEN 'Above Target'
        WHEN SUM(revenue) >= MAX(budget)*0.95 THEN 'Near Target'
        ELSE 'Below Target'
    END AS performance_flag
FROM sales
WHERE order_year = 2017
  AND budget > 0
GROUP BY product_name
ORDER BY variance_pct DESC;

# 9. Top Customers
SELECT 
    customer_name,
    ROUND(SUM(revenue)/1000000, 2) AS revenue_m,
    ROUND(SUM(profit)/SUM(revenue)*100, 2) AS margin_pct,
    COUNT(DISTINCT order_number) AS total_orders
FROM sales
GROUP BY customer_name
ORDER BY revenue_m DESC
LIMIT 10;

# 10. State-Level Revenue
SELECT 
    state_name,
    us_region,
    ROUND(SUM(revenue)/1000000, 2) AS revenue_m
FROM sales
GROUP BY state_name, us_region
ORDER BY revenue_m DESC
LIMIT 10;

# 11. Revenue Contribution %
SELECT 
    us_region,
    ROUND(SUM(revenue)/1000000, 2) AS revenue_m,
    ROUND(SUM(revenue)*100 / SUM(SUM(revenue)) OVER(), 2) AS contribution_pct
FROM sales
GROUP BY us_region;
