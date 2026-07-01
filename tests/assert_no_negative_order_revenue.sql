-- Fails if any order has negative net revenue.
SELECT
    order_id,
    net_order_amount
FROM {{ ref('fact_orders') }}
WHERE net_order_amount < 0
