-- ============================================================
-- Project: PostgreSQL Customer Segmentation Analysis
-- File: 05_customer_analysis.sql
-- Purpose: Analyze regional performance and customer value.
-- Run after: 03_regional_segmentation.sql
-- ============================================================

-- 1. Regional customer summary.
SELECT
    region,
    COUNT(*) AS customer_count,
    SUM(total_orders) AS total_orders,
    ROUND(AVG(total_orders), 2) AS average_orders_per_customer,
    ROUND(SUM(lifetime_value), 2) AS total_lifetime_value,
    ROUND(AVG(lifetime_value), 2) AS average_lifetime_value
FROM customer_segmentation.customers
GROUP BY region
ORDER BY total_lifetime_value DESC;

-- 2. Customer segment distribution.
SELECT
    customer_segment,
    COUNT(*) AS customer_count,
    ROUND(AVG(total_orders), 2) AS average_orders,
    ROUND(AVG(lifetime_value), 2) AS average_lifetime_value,
    ROUND(SUM(lifetime_value), 2) AS total_lifetime_value
FROM customer_segmentation.customers
GROUP BY customer_segment
ORDER BY average_lifetime_value DESC;

-- 3. Segment distribution by region.
SELECT
    region,
    customer_segment,
    COUNT(*) AS customer_count,
    ROUND(AVG(lifetime_value), 2) AS average_lifetime_value
FROM customer_segmentation.customers
GROUP BY region, customer_segment
ORDER BY region, average_lifetime_value DESC;

-- 4. Top customers by lifetime value.
SELECT
    customer_id,
    customer_name,
    country,
    region,
    total_orders,
    lifetime_value,
    customer_segment
FROM customer_segmentation.customers
ORDER BY lifetime_value DESC
LIMIT 10;

-- 5. Customer value per order.
SELECT
    customer_id,
    customer_name,
    region,
    total_orders,
    lifetime_value,
    ROUND(lifetime_value / NULLIF(total_orders, 0), 2) AS average_value_per_order,
    customer_segment
FROM customer_segmentation.customers
ORDER BY average_value_per_order DESC;

-- 6. Rank customers from least recent to most recent activity.
SELECT
    customer_id,
    customer_name,
    region,
    last_order_date,
    total_orders,
    lifetime_value,
    customer_segment
FROM customer_segmentation.customers
ORDER BY last_order_date ASC;

-- 7. Registration-year profile.
SELECT
    EXTRACT(YEAR FROM registration_date) AS registration_year,
    COUNT(*) AS customers_registered,
    ROUND(AVG(lifetime_value), 2) AS average_lifetime_value
FROM customer_segmentation.customers
GROUP BY EXTRACT(YEAR FROM registration_date)
ORDER BY registration_year;
