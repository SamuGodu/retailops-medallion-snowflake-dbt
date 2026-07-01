WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),

shipments AS (
    SELECT * FROM {{ ref('stg_shipments') }}
),

latest_shipment AS (
    SELECT
        order_id,
        shipment_status AS latest_shipment_status
    FROM shipments
    QUALIFY row_number() OVER (
        PARTITION BY order_id
        ORDER BY updated_at DESC
    ) = 1
),

shipment_summary AS (
    SELECT
        order_id,
        MIN(shipped_at) AS first_shipped_at,
        MIN(delivered_at) AS first_delivered_at,
        COUNT(*) AS shipment_count
    FROM shipments
    GROUP BY order_id
)

SELECT
    o.order_id,
    o.order_ts,
    o.order_date,
    o.order_status,
    s.first_shipped_at,
    s.first_delivered_at,
    ls.latest_shipment_status,
    s.shipment_count,
    DATEDIFF('hour', o.order_ts, s.first_shipped_at) AS hours_to_ship,
    DATEDIFF('hour', s.first_shipped_at, s.first_delivered_at) AS hours_to_deliver_after_ship,
    CASE
        WHEN s.first_shipped_at IS NULL THEN FALSE
        WHEN DATEDIFF('hour', o.order_ts, s.first_shipped_at) <= 48 THEN TRUE
        ELSE FALSE
    END AS shipped_within_48h
FROM orders o
LEFT JOIN shipment_summary s
    ON o.order_id = s.order_id
LEFT JOIN latest_shipment ls
    ON o.order_id = ls.order_id
