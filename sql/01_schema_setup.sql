-- ============================================================
-- Project: PostgreSQL Customer Segmentation Analysis
-- File: 01_schema_setup.sql
-- Purpose: Create the project schema and master customer table.
-- ============================================================

DROP SCHEMA IF EXISTS customer_segmentation CASCADE;

CREATE SCHEMA customer_segmentation;

CREATE TABLE customer_segmentation.customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(200),
    city VARCHAR(50),
    country VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    registration_date DATE,
    total_orders INTEGER,
    lifetime_value NUMERIC(10, 2),
    last_order_date DATE,
    customer_segment VARCHAR(20)
);
