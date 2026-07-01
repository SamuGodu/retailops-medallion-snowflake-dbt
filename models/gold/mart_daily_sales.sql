SELECT
    order_date,
    channel,
    COUNT(*) AS order_count,
    COUNT_IF(order_status = 'cancelled') AS cancelled_order_count,
    SUM(total_units) AS total_units_sold,
    SUM(gross_order_amount) AS gross_revenue,
    SUM(total_discount_amount) AS discount_amount,
    SUM(net_order_amount) AS net_revenue,
    AVG(net_order_amount) AS avg_order_value
FROM {{ ref('fact_orders') }}
GROUP BY order_date, channel
