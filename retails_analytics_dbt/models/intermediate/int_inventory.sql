
{{ config(materialized='view') }}

WITH inventory AS (

    SELECT
        inventory_id,
        store_id,
        product_id,
        stock_quantity,
        last_restock_date,
        updated_at

    FROM {{ ref('stg_inventory') }}

),

inventory_enriched AS (

    SELECT
        i.inventory_id,
        i.store_id,
        s.store_name,
        s.city AS store_city,

        i.product_id,
        p.product_name,
        p.category,
        p.brand,

        i.stock_quantity,
        p.reorder_level,
        p.unit_cost,

        i.last_restock_date,

        CASE
            WHEN s.store_id IS NULL THEN TRUE
            ELSE FALSE
        END AS missing_store,

        CASE
            WHEN p.product_id IS NULL THEN TRUE
            ELSE FALSE
        END AS missing_product,
        i.updated_at

    FROM inventory AS i

    LEFT JOIN {{ ref('stg_products') }} AS p
        ON i.product_id = p.product_id

    LEFT JOIN {{ ref('stg_stores') }} AS s
        ON i.store_id = s.store_id

),

final AS (

    SELECT
        *,

        CASE
            WHEN stock_quantity IS NULL THEN 'UNKNOWN'
            WHEN stock_quantity < 0 THEN 'INVALID_STOCK'
            WHEN stock_quantity = 0 THEN 'OUT_OF_STOCK'
            WHEN reorder_level IS NULL THEN 'UNKNOWN'
            WHEN stock_quantity < reorder_level THEN 'LOW_STOCK'
            ELSE 'HEALTHY'
        END AS stock_status,

        CASE
            WHEN stock_quantity IS NULL OR stock_quantity < 0
                OR unit_cost IS NULL
            THEN NULL
            ELSE stock_quantity * unit_cost
        END AS stock_value,

        CASE
            WHEN stock_quantity IS NULL OR stock_quantity < 0
                OR reorder_level IS NULL
            THEN NULL
            ELSE GREATEST(reorder_level - stock_quantity, 0)
        END AS quantity_to_reorder

    FROM inventory_enriched

)

SELECT *
FROM final
