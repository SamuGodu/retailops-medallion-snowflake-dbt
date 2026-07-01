WITH source AS (
    SELECT * FROM {{ source('retailops_raw', 'raw_payments') }}
),

renamed AS (
    SELECT
        payment_id,
        order_id,
        lower(trim(payment_method)) AS payment_method,
        lower(trim(payment_status)) AS payment_status,
        {{ safe_to_number('amount', 18, 2) }} AS amount,
        try_to_timestamp_ntz(paid_at) AS paid_at,
        try_to_timestamp_ntz(updated_at) AS updated_at,
        _source_file,
        _loaded_at
    FROM source
),

deduped AS (
    SELECT *
    FROM renamed
    QUALIFY row_number() OVER (
        PARTITION BY payment_id
        ORDER BY updated_at DESC, _loaded_at DESC
    ) = 1
)

SELECT * FROM deduped
