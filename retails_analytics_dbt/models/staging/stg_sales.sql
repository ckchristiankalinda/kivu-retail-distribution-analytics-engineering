{{ config(materialized='view') }}

SELECT
    NULLIF(TRIM(sale_id), '') AS sale_id,
    sale_date,
    NULLIF(TRIM(store_id), '') AS store_id,
    NULLIF(TRIM(product_id), '') AS product_id,
    NULLIF(TRIM(customer_id), '') AS customer_id,
    quantity,
    unit_price,
    unit_cost,
    discount_amount,
    LOWER(TRIM(payment_method)) AS payment_method,
    updated_at

FROM {{ source('raw', 'sales') }}