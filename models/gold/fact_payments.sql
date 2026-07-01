SELECT
    payment_id,
    order_id,
    payment_method,
    payment_status,
    amount,
    paid_at,
    updated_at AS source_updated_at,
    current_timestamp() AS dbt_loaded_at
FROM {{ ref('stg_payments') }}
