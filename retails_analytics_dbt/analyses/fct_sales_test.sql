SELECT *
FROM {{ ref('fct_sales') }}

WHERE ABS(
    net_revenue - (gross_sales - discount_amount)
) > 0.01

OR ABS(
    total_cost - (quantity * unit_cost)
) > 0.01

OR ABS(
    gross_profit - (net_revenue - total_cost)
) > 0.01