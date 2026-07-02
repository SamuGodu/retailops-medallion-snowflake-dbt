USE ROLE RETAILOPS_TRANSFORMER;
USE WAREHOUSE RETAILOPS_WH;
USE DATABASE RETAILOPS_DB;
USE SCHEMA RAW;

TRUNCATE TABLE raw_customers;
TRUNCATE TABLE raw_products;
TRUNCATE TABLE raw_orders;
TRUNCATE TABLE raw_order_items;
TRUNCATE TABLE raw_payments;
TRUNCATE TABLE raw_shipments;

COPY INTO raw_customers (
  customer_id, first_name, last_name, email, country, signup_date, customer_status, updated_at, _source_file
)
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, METADATA$FILENAME
  FROM @retailops_stage/customers.csv.gz
)
FILE_FORMAT = (FORMAT_NAME = csv_with_header)
ON_ERROR = 'ABORT_STATEMENT';

COPY INTO raw_products (
  product_id, sku, product_name, category, unit_price, active_flag, updated_at, _source_file
)
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, METADATA$FILENAME
  FROM @retailops_stage/products.csv.gz
)
FILE_FORMAT = (FORMAT_NAME = csv_with_header)
ON_ERROR = 'ABORT_STATEMENT';

COPY INTO raw_orders (
  order_id, customer_id, order_date, order_status, channel, updated_at, _source_file
)
FROM (
  SELECT $1, $2, $3, $4, $5, $6, METADATA$FILENAME
  FROM @retailops_stage/orders.csv.gz
)
FILE_FORMAT = (FORMAT_NAME = csv_with_header)
ON_ERROR = 'ABORT_STATEMENT';

COPY INTO raw_order_items (
  order_item_id, order_id, product_id, quantity, unit_price, discount_amount, updated_at, _source_file
)
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, METADATA$FILENAME
  FROM @retailops_stage/order_items.csv.gz
)
FILE_FORMAT = (FORMAT_NAME = csv_with_header)
ON_ERROR = 'ABORT_STATEMENT';

COPY INTO raw_payments (
  payment_id, order_id, payment_method, payment_status, amount, paid_at, updated_at, _source_file
)
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, METADATA$FILENAME
  FROM @retailops_stage/payments.csv.gz
)
FILE_FORMAT = (FORMAT_NAME = csv_with_header)
ON_ERROR = 'ABORT_STATEMENT';

COPY INTO raw_shipments (
  shipment_id, order_id, carrier, shipment_status, shipped_at, delivered_at, updated_at, _source_file
)
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, METADATA$FILENAME
  FROM @retailops_stage/shipments.csv.gz
)
FILE_FORMAT = (FORMAT_NAME = csv_with_header)
ON_ERROR = 'ABORT_STATEMENT';
