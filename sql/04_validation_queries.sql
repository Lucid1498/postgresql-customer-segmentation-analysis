-- ============================================================
-- Project: PostgreSQL Customer Segmentation Analysis
-- File: 04_validation_queries.sql
-- Purpose: Validate regional segmentation completeness and accuracy.
-- Run after: 03_regional_segmentation.sql
-- ============================================================

-- 1. Verify row counts.
SELECT 'customers' AS table_name, COUNT(*) AS row_count
FROM customer_segmentation.customers
UNION ALL
SELECT 'customers_na', COUNT(*) FROM customer_segmentation.customers_na
UNION ALL
SELECT 'customers_eu', COUNT(*) FROM customer_segmentation.customers_eu
UNION ALL
SELECT 'customers_asia', COUNT(*) FROM customer_segmentation.customers_asia
UNION ALL
SELECT 'customers_africa', COUNT(*) FROM customer_segmentation.customers_africa
UNION ALL
SELECT 'customers_sa', COUNT(*) FROM customer_segmentation.customers_sa
ORDER BY table_name;

-- 2. Verify each regional table contains only its intended region.
SELECT 'customers_na' AS table_name, region, COUNT(*) AS row_count
FROM customer_segmentation.customers_na
GROUP BY region
UNION ALL
SELECT 'customers_eu', region, COUNT(*)
FROM customer_segmentation.customers_eu
GROUP BY region
UNION ALL
SELECT 'customers_asia', region, COUNT(*)
FROM customer_segmentation.customers_asia
GROUP BY region
UNION ALL
SELECT 'customers_africa', region, COUNT(*)
FROM customer_segmentation.customers_africa
GROUP BY region
UNION ALL
SELECT 'customers_sa', region, COUNT(*)
FROM customer_segmentation.customers_sa
GROUP BY region
ORDER BY table_name;

-- 3. Check for duplicate customer IDs across regional tables.
WITH regional_customers AS (
    SELECT customer_id FROM customer_segmentation.customers_na
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_eu
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_asia
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_africa
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_sa
)
SELECT customer_id, COUNT(*) AS occurrence_count
FROM regional_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 4. Check for master customers missing from regional tables.
WITH regional_customers AS (
    SELECT customer_id FROM customer_segmentation.customers_na
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_eu
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_asia
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_africa
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_sa
)
SELECT c.customer_id
FROM customer_segmentation.customers AS c
LEFT JOIN regional_customers AS r
    ON c.customer_id = r.customer_id
WHERE r.customer_id IS NULL;

-- 5. Check for regional customers absent from the master table.
WITH regional_customers AS (
    SELECT customer_id FROM customer_segmentation.customers_na
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_eu
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_asia
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_africa
    UNION ALL
    SELECT customer_id FROM customer_segmentation.customers_sa
)
SELECT r.customer_id
FROM regional_customers AS r
LEFT JOIN customer_segmentation.customers AS c
    ON r.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 6. Full row comparison: master minus regional union.
SELECT *
FROM customer_segmentation.customers
EXCEPT
SELECT *
FROM (
    SELECT * FROM customer_segmentation.customers_na
    UNION ALL
    SELECT * FROM customer_segmentation.customers_eu
    UNION ALL
    SELECT * FROM customer_segmentation.customers_asia
    UNION ALL
    SELECT * FROM customer_segmentation.customers_africa
    UNION ALL
    SELECT * FROM customer_segmentation.customers_sa
) AS regional_customers;

-- 7. Full row comparison: regional union minus master.
SELECT *
FROM (
    SELECT * FROM customer_segmentation.customers_na
    UNION ALL
    SELECT * FROM customer_segmentation.customers_eu
    UNION ALL
    SELECT * FROM customer_segmentation.customers_asia
    UNION ALL
    SELECT * FROM customer_segmentation.customers_africa
    UNION ALL
    SELECT * FROM customer_segmentation.customers_sa
) AS regional_customers
EXCEPT
SELECT *
FROM customer_segmentation.customers;
