{{ config(
    materialized='incremental',
    unique_key='order_id',
    incremental_strategy='merge'
) }}

WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),

revenue AS (
    SELECT * FROM {{ ref('int_order_revenue') }}
),

fulfillment AS (
    SELECT * FROM {{ ref('int_order_fulfillment') }}
)

SELECT
    o.order_id,
    {{ create_surrogate_key(['o.customer_id']) }} AS customer_key,
    o.customer_id,
    o.order_ts,
    o.order_date,
    o.order_status,
    o.channel,
    r.item_line_count,
    r.total_units,
    r.gross_order_amount,
    r.total_discount_amount,
    r.net_order_amount,
    r.captured_payment_amount,
    r.revenue_payment_variance,
    f.first_shipped_at,
    f.first_delivered_at,
    f.hours_to_ship,
    f.hours_to_deliver_after_ship,
    f.shipped_within_48h,
    o.updated_at AS source_updated_at,
    current_timestamp() AS dbt_loaded_at
FROM orders o
LEFT JOIN revenue r ON o.order_id = r.order_id
LEFT JOIN fulfillment f ON o.order_id = f.order_id

{% if is_incremental() %}
WHERE o.updated_at > (SELECT COALESCE(MAX(source_updated_at), '1900-01-01') FROM {{ this }})
{% endif %}
