USE WAREHOUSE RETAILOPS_WH;
USE DATABASE RETAILOPS_DB;
USE SCHEMA RAW;

CREATE OR REPLACE TABLE raw_customers (
  customer_id STRING,
  first_name STRING,
  last_name STRING,
  email STRING,
  country STRING,
  signup_date STRING,
  customer_status STRING,
  updated_at STRING,
  _source_file STRING,
  _loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE raw_products (
  product_id STRING,
  sku STRING,
  product_name STRING,
  category STRING,
  unit_price STRING,
  active_flag STRING,
  updated_at STRING,
  _source_file STRING,
  _loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE raw_orders (
  order_id STRING,
  customer_id STRING,
  order_date STRING,
  order_status STRING,
  channel STRING,
  updated_at STRING,
  _source_file STRING,
  _loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE raw_order_items (
  order_item_id STRING,
  order_id STRING,
  product_id STRING,
  quantity STRING,
  unit_price STRING,
  discount_amount STRING,
  updated_at STRING,
  _source_file STRING,
  _loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE raw_payments (
  payment_id STRING,
  order_id STRING,
  payment_method STRING,
  payment_status STRING,
  amount STRING,
  paid_at STRING,
  updated_at STRING,
  _source_file STRING,
  _loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE raw_shipments (
  shipment_id STRING,
  order_id STRING,
  carrier STRING,
  shipment_status STRING,
  shipped_at STRING,
  delivered_at STRING,
  updated_at STRING,
  _source_file STRING,
  _loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);
