-- ============================================================
-- Project: PostgreSQL Customer Segmentation Analysis
-- File: 03_regional_segmentation.sql
-- Purpose: Create horizontal regional subsets from the master table.
-- Run after: 02_data_load.sql
-- ============================================================

CREATE TABLE customer_segmentation.customers_na AS
SELECT *
FROM customer_segmentation.customers
WHERE region = 'North America';

CREATE TABLE customer_segmentation.customers_eu AS
SELECT *
FROM customer_segmentation.customers
WHERE region = 'Europe';

CREATE TABLE customer_segmentation.customers_asia AS
SELECT *
FROM customer_segmentation.customers
WHERE region = 'Asia';

CREATE TABLE customer_segmentation.customers_africa AS
SELECT *
FROM customer_segmentation.customers
WHERE region = 'Africa';

CREATE TABLE customer_segmentation.customers_sa AS
SELECT *
FROM customer_segmentation.customers
WHERE region = 'South America';

-- Add primary keys to preserve uniqueness inside each regional table.
ALTER TABLE customer_segmentation.customers_na
    ADD PRIMARY KEY (customer_id);

ALTER TABLE customer_segmentation.customers_eu
    ADD PRIMARY KEY (customer_id);

ALTER TABLE customer_segmentation.customers_asia
    ADD PRIMARY KEY (customer_id);

ALTER TABLE customer_segmentation.customers_africa
    ADD PRIMARY KEY (customer_id);

ALTER TABLE customer_segmentation.customers_sa
    ADD PRIMARY KEY (customer_id);
