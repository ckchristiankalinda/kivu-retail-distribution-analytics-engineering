{{config( materialized= 'view')}}

SELECT
    NULLIF(TRIM(product_id),'') AS product_id,
    CASE WHEN 
        NULLIF(TRIM(product_name),'') IS NULL THEN 'Unknown' ELSE NULLIF(TRIM(product_name),'') END AS product_name,
    CASE WHEN 
        NULLIF(TRIM(category),'') IS NULL THEN 'Unknown' ELSE NULLIF(TRIM(category),'') END AS category,
    CASE WHEN 
        NULLIF(TRIM(brand),'') IS NULL THEN 'Unknown' ELSE NULLIF(TRIM(brand),'') END AS brand,
    unit_cost,
    selling_price,
    reorder_level

FROM {{source('raw', 'products')}}