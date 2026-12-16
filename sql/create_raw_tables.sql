
-- =====================================================
-- KIVU RETAIL DISTRIBUTION
-- PostgreSQL - Raw Layer
-- Creation of source tables
-- =====================================================

CREATE SCHEMA IF NOT EXISTS raw;

CREATE TABLE raw.stores (
    store_id TEXT PRIMARY KEY,
    store_name TEXT,
    city TEXT
);

CREATE TABLE raw.products (
    product_id TEXT PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    brand TEXT,
    unit_cost NUMERIC(10,2),
    selling_price NUMERIC(10,2),
    reorder_level INTEGER
);

CREATE TABLE raw.customers (
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT,
    customer_type TEXT,
    city TEXT
);

CREATE TABLE raw.sales (
    sale_id TEXT PRIMARY KEY,
    sale_date DATE,
    store_id TEXT,
    product_id TEXT,
    customer_id TEXT,
    quantity INTEGER,
    unit_price NUMERIC(10,2),
    unit_cost NUMERIC(10,2),
    discount_amount NUMERIC(10,2),
    payment_method TEXT
);

CREATE TABLE raw.inventory (
    inventory_id TEXT PRIMARY KEY,
    store_id TEXT,
    product_id TEXT,
    stock_quantity INTEGER,
    last_restock_date DATE
);
