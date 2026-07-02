USE ROLE RETAILOPS_TRANSFORMER;
USE WAREHOUSE RETAILOPS_WH;
USE DATABASE RETAILOPS_DB;
USE SCHEMA RAW;

-- Row counts by raw table
SELECT 'raw_customers' AS table_name, COUNT(*) AS row_count FROM raw_customers
UNION ALL SELECT 'raw_products', COUNT(*) FROM raw_products
UNION ALL SELECT 'raw_orders', COUNT(*) FROM raw_orders
UNION ALL SELECT 'raw_order_items', COUNT(*) FROM raw_order_items
UNION ALL SELECT 'raw_payments', COUNT(*) FROM raw_payments
UNION ALL SELECT 'raw_shipments', COUNT(*) FROM raw_shipments;

-- Duplicate natural keys in Bronze
SELECT customer_id, COUNT(*) AS records
FROM raw_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*) AS records
FROM raw_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Orphan order items before dbt transformation
SELECT oi.order_item_id, oi.order_id
FROM raw_order_items oi
LEFT JOIN raw_orders o ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Bad numeric data before casting
SELECT *
FROM raw_order_items
WHERE TRY_TO_NUMBER(quantity) IS NULL
   OR TRY_TO_NUMBER(unit_price) IS NULL
   OR TRY_TO_NUMBER(discount_amount) IS NULL;
