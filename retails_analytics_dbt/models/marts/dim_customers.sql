SELECT 
    customer_id,
    customer_name,
    customer_type,
    city,
    updated_at
FROM{{ ref('stg_customers')}}