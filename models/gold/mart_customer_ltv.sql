WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(*) AS lifetime_orders,
        SUM(net_order_amount) AS lifetime_revenue,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date
    FROM {{ ref('fact_orders') }}
    WHERE order_status NOT IN ('cancelled', 'refunded')
    GROUP BY customer_id
)

SELECT
    c.customer_key,
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.country,
    c.customer_status,
    coalesce(o.lifetime_orders, 0) AS lifetime_orders,
    coalesce(o.lifetime_revenue, 0) AS lifetime_revenue,
    o.first_order_date,
    o.last_order_date,
    CASE
        WHEN coalesce(o.lifetime_revenue, 0) >= 1000 THEN 'high_value'
        WHEN coalesce(o.lifetime_revenue, 0) >= 300 THEN 'mid_value'
        ELSE 'low_value'
    END AS customer_value_segment
FROM {{ ref('dim_customers') }} c
LEFT JOIN customer_orders o
    ON c.customer_id = o.customer_id
