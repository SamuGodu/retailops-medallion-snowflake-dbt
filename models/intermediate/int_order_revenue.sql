WITH order_items AS (
    SELECT * FROM {{ ref('stg_order_items') }}
),

payments AS (
    SELECT * FROM {{ ref('stg_payments') }}
),

item_revenue AS (
    SELECT
        order_id,
        COUNT(*) AS item_line_count,
        SUM(quantity) AS total_units,
        SUM(gross_line_amount) AS gross_order_amount,
        SUM(coalesce(discount_amount, 0)) AS total_discount_amount,
        SUM(net_line_amount) AS net_order_amount
    FROM order_items
    GROUP BY order_id
),

payment_summary AS (
    SELECT
        order_id,
        SUM(CASE WHEN payment_status = 'captured' THEN amount ELSE 0 END) AS captured_payment_amount,
        COUNT_IF(payment_status = 'failed') AS failed_payment_count,
        MAX(paid_at) AS last_paid_at
    FROM payments
    GROUP BY order_id
)

SELECT
    i.order_id,
    i.item_line_count,
    i.total_units,
    i.gross_order_amount,
    i.total_discount_amount,
    i.net_order_amount,
    coalesce(p.captured_payment_amount, 0) AS captured_payment_amount,
    p.failed_payment_count,
    p.last_paid_at,
    i.net_order_amount - coalesce(p.captured_payment_amount, 0) AS revenue_payment_variance
FROM item_revenue i
LEFT JOIN payment_summary p
    ON i.order_id = p.order_id
