# Architecture

## Medallion layers

| Layer | Snowflake object | Purpose |
|---|---|---|
| Bronze | `RAW.raw_*` tables | Store raw source extracts with `_source_file` and `_loaded_at` metadata. |
| Silver | `SILVER.stg_*` dbt views | Clean, cast, normalize, deduplicate, and validate source records. |
| Intermediate | `INTERMEDIATE.int_*` dbt views | Build reusable business logic like revenue reconciliation and fulfillment timing. |
| Gold | `GOLD.dim_*`, `GOLD.fact_*`, `GOLD.mart_*` dbt tables | Serve analytics-ready facts, dimensions, and KPI marts. |

## Data contract examples

- `order_id` must be unique in `stg_orders`.
- Every `stg_order_items.order_id` must exist in `stg_orders`.
- Every `stg_order_items.product_id` must exist in `stg_products`.
- `order_status` must be one of: created, paid, shipped, delivered, cancelled, refunded.
- Net order revenue cannot be negative.
- Fulfillment dates cannot move backward.

## Main business questions answered

1. How much net revenue do we generate per day and channel?
2. Which customers generate the most lifetime value?
3. Are orders shipping within the 48-hour SLA?
4. Are captured payments aligned with calculated order revenue?
5. Which statuses and channels create operational risk?
