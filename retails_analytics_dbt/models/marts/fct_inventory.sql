{{config( materialized = 'table')}}
SELECT 
    inventory_id,
    store_id,
    store_name,
    store_city,
    product_id,
    product_name,
    category,
    missing_product,
    missing_store,
    unit_cost,
    stock_quantity,
    reorder_level,
    stock_value,
    quantity_to_reorder,
    stock_status,
    last_restock_date,
    updated_at
FROM {{ ref('int_inventory')}}