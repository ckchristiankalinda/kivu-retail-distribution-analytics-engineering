SELECT 
    store_id,
    store_name,
    city
FROM{{ ref('stg_stores')}}
