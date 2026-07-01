SELECT
    {{ create_surrogate_key(['product_id']) }} AS product_key,
    product_id,
    sku,
    product_name,
    category,
    unit_price,
    is_active,
    updated_at
FROM {{ ref('stg_products') }}
