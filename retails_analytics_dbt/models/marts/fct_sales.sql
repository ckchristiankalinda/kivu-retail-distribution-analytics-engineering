{{config( materialized = 'incremental', unique_key = 'sale_id')}}
SELECT 
    sale_id,
    sale_date,
    store_id,
    product_id,
    customer_id,
    unit_price,
    unit_cost,
    quantity,
    discount_amount,
    total_cost,
    gross_sales,
    net_revenue,
    gross_profit,
    gross_margin_pct,
    payment_method,
    updated_at
FROM{{ ref('int_sales_enriched')}}


{% if is_incremental() %}
    WHERE updated_at > (SELECT COALESCE(MAX(updated_at), TIMESTAMP '1900-01-01 00:00:00') FROM {{ this}})
 {%endif%}