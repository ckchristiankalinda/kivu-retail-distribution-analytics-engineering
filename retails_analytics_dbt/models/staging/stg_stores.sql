{{config( materialized='view'
)}}

SELECT 
    NULLIF(TRIM(store_id),'') AS store_id,
    NULLIF(TRIM(store_name),'') AS store_name,
    LOWER(TRIM(city)) AS city
    
FROM{{source('raw','store')}}