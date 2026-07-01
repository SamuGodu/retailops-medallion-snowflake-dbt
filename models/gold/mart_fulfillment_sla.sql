SELECT
    order_date,
    channel,
    COUNT(*) AS total_orders,
    COUNT_IF(first_shipped_at IS NOT NULL) AS shipped_orders,
    COUNT_IF(shipped_within_48h) AS orders_shipped_within_48h,
    ROUND(COUNT_IF(shipped_within_48h) / NULLIF(COUNT(*), 0) * 100, 2) AS pct_shipped_within_48h,
    AVG(hours_to_ship) AS avg_hours_to_ship,
    AVG(hours_to_deliver_after_ship) AS avg_hours_to_deliver_after_ship
FROM {{ ref('fact_orders') }}
WHERE order_status NOT IN ('cancelled', 'refunded')
GROUP BY order_date, channel
