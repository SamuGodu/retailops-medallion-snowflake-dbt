WITH source AS (
    SELECT * FROM {{ source('retailops_raw', 'raw_orders') }}
),

renamed AS (
    SELECT
        order_id,
        customer_id,
        try_to_timestamp_ntz(order_date) AS order_ts,
        cast(try_to_timestamp_ntz(order_date) AS date) AS order_date,
        lower(trim(order_status)) AS order_status,
        lower(trim(channel)) AS channel,
        try_to_timestamp_ntz(updated_at) AS updated_at,
        _source_file,
        _loaded_at
    FROM source
),

deduped AS (
    SELECT *
    FROM renamed
    QUALIFY row_number() OVER (
        PARTITION BY order_id
        ORDER BY updated_at DESC, _loaded_at DESC
    ) = 1
)

SELECT * FROM deduped
