{{config( materialized= 'view')}}

SELECT
    NULLIF(TRIM(inventory_id),'') AS inventory_id,
    NULLIF(TRIM(store_id),'') AS store_id,
    NULLIF(TRIM(product_id),'') AS product_id,
    stock_quantity,
    last_restock_date,
    updated_at
FROM{{ source('raw', 'inventory')}}