
{{ config(materialized='view') }}


WITH sales_deduplicated  AS (
    SELECT
        s.sale_id AS sale_id,
        s.sale_date AS sale_date,
        s.quantity AS quantity,
        s.unit_price AS unit_price,
        s.unit_cost AS unit_cost,
        s.discount_amount AS discount_amount,
        s.payment_method AS payment_method,
        c.customer_id AS customer_id,
        p.product_id AS product_id,
        st.store_id AS store_id,
        s.updated_at AS updated_at,
        ROW_NUMBER() OVER (
            PARTITION BY
                s.sale_date,
                s.store_id,
                s.product_id,
                s.customer_id,
                s.quantity,
                s.unit_price,
                s.unit_cost,
                s.discount_amount,
                s.payment_method
                
            ORDER BY sale_id
        ) AS row_num

   FROM {{ ref('stg_sales') }} s
   LEFT JOIN {{ ref('stg_customers')}} c
    ON s.customer_id = c.customer_id
   LEFT JOIN {{ ref('stg_products')}} p
    ON s.product_id = p.product_id
   LEFT JOIN {{ ref('stg_stores')}} st
    ON s.store_id = st.store_id
)
,
sales AS(
    SELECT *
    FROM sales_deduplicated
    WHERE row_num = 1
),
sales_checks AS (

    SELECT
        *,

        quantity * unit_price AS gross_sales,

        CASE
            WHEN sale_id IS NULL THEN TRUE
            ELSE FALSE
        END AS missing_sale_id,

        CASE
            WHEN sale_date IS NULL THEN TRUE
            ELSE FALSE
        END AS missing_sale_date,

        CASE
            WHEN quantity IS NULL OR quantity <= 0 THEN TRUE
            ELSE FALSE
        END AS invalid_quantity,

        CASE
            WHEN unit_price IS NULL OR unit_price < 0 THEN TRUE
            ELSE FALSE
        END AS invalid_unit_price,

        CASE
            WHEN unit_cost IS NULL OR unit_cost < 0 THEN TRUE
            ELSE FALSE
        END AS invalid_unit_cost,

        CASE
            WHEN discount_amount IS NULL
                 OR discount_amount < 0
            THEN TRUE
            ELSE FALSE
        END AS invalid_discount,

        CASE
            WHEN quantity IS NOT NULL
                 AND unit_price IS NOT NULL
                 AND discount_amount IS NOT NULL
                 AND discount_amount > quantity * unit_price
            THEN TRUE
            ELSE FALSE
        END AS discount_exceeds_gross_sales

    FROM sales

),

final AS (

    SELECT
        *,

        CASE
            WHEN missing_sale_id
              OR missing_sale_date
              OR invalid_quantity
              OR invalid_unit_price
              OR invalid_unit_cost
              OR invalid_discount
              OR discount_exceeds_gross_sales
            THEN FALSE
            ELSE TRUE
        END AS is_valid_sale

    FROM sales_checks

)

SELECT *
FROM final
