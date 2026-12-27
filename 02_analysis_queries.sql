-- Sales Data Analysis: business questions answered with SQL (MySQL)
USE sales_analysis;

-- 1. Overall KPIs: total sales, profit, orders and profit margin
SELECT
    ROUND(SUM(sales), 2)                    AS total_sales,
    ROUND(SUM(profit), 2)                   AS total_profit,
    COUNT(*)                                AS total_orders,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct,
    ROUND(AVG(sales), 2)                    AS avg_order_value
FROM orders;

-- 2. Sales and profit by region
SELECT region,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 2) AS margin_pct
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- 3. Sales and profit by category
SELECT category,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 2) AS margin_pct
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- 4. Top 5 products by sales
SELECT product, category, ROUND(SUM(sales), 2) AS total_sales, SUM(quantity) AS units_sold
FROM orders
GROUP BY product, category
ORDER BY total_sales DESC
LIMIT 5;

-- 5. Monthly sales trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       ROUND(SUM(sales), 2) AS total_sales,
       COUNT(*)             AS orders
FROM orders
GROUP BY month
ORDER BY month;

-- 6. Year-over-year comparison
SELECT YEAR(order_date) AS year,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       COUNT(*)              AS orders
FROM orders
GROUP BY year
ORDER BY year;

-- 7. Top 5 cities by sales
SELECT city, region, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY city, region
ORDER BY total_sales DESC
LIMIT 5;

-- 8. Sales by customer segment
SELECT segment, COUNT(*) AS orders, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY segment
ORDER BY total_sales DESC;

-- 9. Most used payment modes
SELECT payment_mode, COUNT(*) AS orders,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 1) AS share_pct
FROM orders
GROUP BY payment_mode
ORDER BY orders DESC;

-- 10. Effect of discount on profit
SELECT discount,
       COUNT(*)              AS orders,
       ROUND(AVG(profit), 2) AS avg_profit,
       SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_orders
FROM orders
GROUP BY discount
ORDER BY discount;

-- 11. Products that made a loss on at least one order
SELECT product, COUNT(*) AS loss_orders, ROUND(SUM(profit), 2) AS total_loss
FROM orders
WHERE profit < 0
GROUP BY product
ORDER BY total_loss;

-- 12. Average delivery time (days) by region
SELECT region, ROUND(AVG(DATEDIFF(ship_date, order_date)), 1) AS avg_ship_days
FROM orders
GROUP BY region;

-- 13. Top 5 customers by total spend
SELECT customer_id, COUNT(*) AS orders, ROUND(SUM(sales), 2) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- 14. Best-selling category in each region (window function)
SELECT region, category, total_sales
FROM (
    SELECT region, category, ROUND(SUM(sales), 2) AS total_sales,
           RANK() OVER (PARTITION BY region ORDER BY SUM(sales) DESC) AS rnk
    FROM orders
    GROUP BY region, category
) ranked
WHERE rnk = 1;
