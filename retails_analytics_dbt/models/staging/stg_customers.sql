{{config( materialized= 'view')}}

SELECT
    NULLIF(TRIM(customer_id),'') AS customer_id,
    CASE WHEN NULLIF(TRIM(customer_name),'') IS NULL THEN 'Unknown' ELSE NULLIF(TRIM(customer_name),'') END AS customer_name,
    LOWER(TRIM(customer_type)) AS customer_type,
    NULLIF(TRIM(city),'') AS city,
    updated_at
FROM {{ source('raw', 'customers')}}