SELECT
    oi.order_item_id,
    oi.order_id,
    {{ create_surrogate_key(['oi.product_id']) }} AS product_key,
    oi.product_id,
    oi.quantity,
    oi.unit_price,
    oi.discount_amount,
    oi.gross_line_amount,
    oi.net_line_amount,
    oi.updated_at AS source_updated_at,
    current_timestamp() AS dbt_loaded_at
FROM {{ ref('stg_order_items') }} oi
