
{{ config(materialized='view') }}

WITH valid_sales AS (

    SELECT
        sale_id,
        sale_date,
        store_id,
        product_id,
        customer_id,
        quantity,
        unit_price,
        unit_cost,
        discount_amount,
        payment_method,
        gross_sales,
        updated_at

    FROM {{ ref('int_sales_validated') }}

    WHERE is_valid_sale = TRUE

),

financial_calculations AS (

    SELECT
        *,

        gross_sales - discount_amount AS net_revenue,

        quantity * unit_cost AS total_cost

    FROM valid_sales

),

final AS (

    SELECT
        *,

        net_revenue - total_cost AS gross_profit,

        CASE
            WHEN net_revenue = 0 THEN NULL
            ELSE ROUND(
                (net_revenue - total_cost) / net_revenue * 100,
                2
            )
        END AS gross_margin_pct

    FROM financial_calculations

)

SELECT *
FROM final
