WITH source AS (
    SELECT * FROM {{ source('retailops_raw', 'raw_order_items') }}
),

renamed AS (
    SELECT
        order_item_id,
        order_id,
        product_id,
        try_to_number(quantity) AS quantity,
        {{ safe_to_number('unit_price', 18, 2) }} AS unit_price,
        {{ safe_to_number('discount_amount', 18, 2) }} AS discount_amount,
        try_to_timestamp_ntz(updated_at) AS updated_at,
        _source_file,
        _loaded_at
    FROM source
),

deduped AS (
    SELECT *
    FROM renamed
    QUALIFY row_number() OVER (
        PARTITION BY order_item_id
        ORDER BY updated_at DESC, _loaded_at DESC
    ) = 1
)

SELECT
    *,
    quantity * unit_price AS gross_line_amount,
    quantity * unit_price - coalesce(discount_amount, 0) AS net_line_amount
FROM deduped
