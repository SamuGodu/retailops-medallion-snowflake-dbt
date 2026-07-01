-- Fails when captured payment differs from calculated net revenue by more than $1.
-- Created/cancelled/refunded orders are excluded because they can legitimately have variance.
SELECT
    order_id,
    net_order_amount,
    captured_payment_amount,
    revenue_payment_variance
FROM {{ ref('fact_orders') }}
WHERE order_status NOT IN ('created', 'cancelled', 'refunded')
  AND ABS(revenue_payment_variance) > 1
