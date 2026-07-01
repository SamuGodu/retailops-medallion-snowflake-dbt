-- Fails if a shipment is delivered before it was shipped.
SELECT
    order_id,
    first_shipped_at,
    first_delivered_at
FROM {{ ref('int_order_fulfillment') }}
WHERE first_delivered_at < first_shipped_at
