-- Instacart Market Basket Analysis
-- Business SQL Queries

-- 1. Top 10 Most Ordered Products
SELECT
    p.product_name,
    COUNT(*) AS total_orders
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_orders DESC
LIMIT 10;


-- 2. Top 10 Products by Reorder Rate
SELECT
    p.product_name,
    COUNT(*) AS total_orders,
    ROUND(AVG(oi.reordered) * 100, 2) AS reorder_rate_percent
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
HAVING COUNT(*) >= 1000
ORDER BY reorder_rate_percent DESC
LIMIT 10;


-- 3. Department Sales Volume and Reorder Rate
SELECT
    p.department,
    COUNT(*) AS total_ordered_items,
    ROUND(AVG(oi.reordered) * 100, 2) AS reorder_rate_percent
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.department
ORDER BY total_ordered_items DESC;


-- 4. Orders by Hour of Day
SELECT
    order_hour_of_day,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_hour_of_day
ORDER BY order_hour_of_day;


-- 5. Average Basket Size
SELECT
    ROUND(AVG(basket_size), 2) AS average_basket_size
FROM (
    SELECT
        order_id,
        COUNT(product_id) AS basket_size
    FROM order_items
    GROUP BY order_id
);


-- 6. Top Aisles by Order Volume
SELECT
    p.aisle,
    COUNT(*) AS total_ordered_items,
    ROUND(AVG(oi.reordered) * 100, 2) AS reorder_rate_percent
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.aisle
ORDER BY total_ordered_items DESC
LIMIT 15;


-- 7. Customer Order Frequency
SELECT
    user_id,
    COUNT(order_id) AS total_orders,
    ROUND(AVG(days_since_prior_order), 2) AS avg_days_between_orders
FROM orders
GROUP BY user_id
ORDER BY total_orders DESC
LIMIT 20;