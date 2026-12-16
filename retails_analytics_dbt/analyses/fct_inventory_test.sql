SELECT *
FROM {{ ref('fct_inventory') }}

WHERE stock_quantity < 0

OR (
    stock_status = 'OUT_OF_STOCK'
    AND stock_quantity <> 0
)

OR (
    stock_status = 'LOW_STOCK'
    AND stock_quantity >= reorder_level
)

OR (
    stock_status = 'HEALTHY'
    AND stock_quantity < reorder_level
)