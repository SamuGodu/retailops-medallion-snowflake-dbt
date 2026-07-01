WITH source AS (
    SELECT * FROM {{ source('retailops_raw', 'raw_products') }}
),

renamed AS (
    SELECT
        product_id,
        upper(trim(sku)) AS sku,
        trim(product_name) AS product_name,
        initcap(trim(category)) AS category,
        {{ safe_to_number('unit_price', 18, 2) }} AS unit_price,
        CASE
            WHEN lower(active_flag) IN ('true', '1', 'yes', 'y') THEN TRUE
            ELSE FALSE
        END AS is_active,
        try_to_timestamp_ntz(updated_at) AS updated_at,
        _source_file,
        _loaded_at
    FROM source
),

deduped AS (
    SELECT *
    FROM renamed
    QUALIFY row_number() OVER (
        PARTITION BY product_id
        ORDER BY updated_at DESC, _loaded_at DESC
    ) = 1
)

SELECT * FROM deduped
