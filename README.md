# RetailOps Medallion Pipeline — Snowflake + dbt

A concise portfolio-ready Data Engineering mock project that uses **Snowflake** as the warehouse and **dbt** for transformations, testing, documentation, and lineage.

## Business scenario
RetailOps is an online store. Raw files arrive daily from operational systems:

- `customers.csv` from CRM
- `products.csv` from catalog system
- `orders.csv` from order management
- `order_items.csv` from checkout
- `payments.csv` from payment processor
- `shipments.csv` from fulfillment provider

The goal is to create clean analytics models for revenue, customer lifetime value, and fulfillment SLA monitoring.

## Architecture

```text
Local CSV / Cloud Storage
        |
        v
Snowflake Internal Stage
        |
        v
BRONZE / RAW tables
  - raw_customers
  - raw_products
  - raw_orders
  - raw_order_items
  - raw_payments
  - raw_shipments
        |
        v
SILVER / dbt staging models
  - typed, cleaned, deduplicated records
  - source metadata preserved
  - business status normalization
        |
        v
INTERMEDIATE / dbt business joins
  - order revenue
  - fulfillment performance
        |
        v
GOLD / dbt marts
  - dim_customers
  - dim_products
  - fact_orders
  - fact_order_items
  - mart_daily_sales
  - mart_customer_ltv
  - mart_fulfillment_sla
```

## Skills demonstrated

- Snowflake database/schema/warehouse setup
- Snowflake internal stage and `COPY INTO` ingestion
- Bronze/Silver/Gold medallion architecture
- dbt source definitions
- dbt staging, intermediate, and mart models
- dbt incremental model configuration
- Custom schema generation so dbt builds directly into `SILVER`, `INTERMEDIATE`, `GOLD`, and `SNAPSHOTS`
- dbt generic tests: `unique`, `not_null`, `relationships`, `accepted_values`
- dbt singular tests for business rules
- Snapshot example for slowly changing customer attributes
- Data quality checks: duplicates, nulls, invalid statuses, orphan records, negative revenue
- Analytics modeling: dimensions, facts, daily sales, customer LTV, SLA performance
- CI/CD mockup with GitHub Actions

## Tech stack

- Snowflake
- dbt Core
- dbt Snowflake adapter
- SQL
- GitHub Actions mock CI

## Project structure

```text
retailops_medallion_snowflake_dbt/
├── data/sample/                  # mock CSV source files
├── snowflake/                    # warehouse setup + ingestion scripts
├── models/
│   ├── bronze/                   # dbt sources over raw Snowflake tables
│   ├── silver/                   # cleaned staging models
│   ├── intermediate/             # business joins and calculations
│   └── gold/                     # facts, dimensions, marts
├── tests/                        # custom dbt singular tests
├── macros/                       # reusable dbt SQL macros
├── snapshots/                    # SCD snapshot example
├── .github/workflows/            # mock CI pipeline
├── dbt_project.yml
├── packages.yml
├── profiles.yml.example
├── .env.example
└── requirements.txt
```

## How to run

### 1. Create Python environment

```bash
python -m venv .venv
source .venv/bin/activate      # Mac/Linux
# .venv\Scripts\activate       # Windows PowerShell
pip install -r requirements.txt
```

### 2. Configure dbt connection

Copy the sample profile:

```bash
mkdir -p ~/.dbt
cp profiles.yml.example ~/.dbt/profiles.yml
```

Then update the environment variables in `.env.example` or directly in your shell.

### 3. Run Snowflake setup scripts

Run these scripts in Snowflake Snowsight, in order:

```text
snowflake/00_admin_setup.sql
snowflake/01_create_raw_tables.sql
snowflake/02_create_stages_and_file_formats.sql
```

### 4. Upload mock data to Snowflake internal stage

From SnowSQL or Snowflake CLI, upload the sample CSVs:

```sql
PUT file://data/sample/customers.csv    @RETAILOPS_DB.RAW.RETAILOPS_STAGE AUTO_COMPRESS=TRUE OVERWRITE=TRUE;
PUT file://data/sample/products.csv     @RETAILOPS_DB.RAW.RETAILOPS_STAGE AUTO_COMPRESS=TRUE OVERWRITE=TRUE;
PUT file://data/sample/orders.csv       @RETAILOPS_DB.RAW.RETAILOPS_STAGE AUTO_COMPRESS=TRUE OVERWRITE=TRUE;
PUT file://data/sample/order_items.csv  @RETAILOPS_DB.RAW.RETAILOPS_STAGE AUTO_COMPRESS=TRUE OVERWRITE=TRUE;
PUT file://data/sample/payments.csv     @RETAILOPS_DB.RAW.RETAILOPS_STAGE AUTO_COMPRESS=TRUE OVERWRITE=TRUE;
PUT file://data/sample/shipments.csv    @RETAILOPS_DB.RAW.RETAILOPS_STAGE AUTO_COMPRESS=TRUE OVERWRITE=TRUE;
```

Then run:

```text
snowflake/03_load_bronze_copy_into.sql
snowflake/04_operational_checks.sql
```

### 5. Run dbt

```bash
dbt debug
dbt deps
dbt run
dbt test
dbt docs generate
dbt docs serve
```

## Interview explanation

Use this explanation:

> I designed a mock RetailOps pipeline using Snowflake and dbt with a Medallion Architecture. The Bronze layer stores raw operational extracts with ingestion metadata. The Silver layer standardizes data types, removes duplicates, normalizes statuses, and preserves source lineage. The Gold layer creates dimensional models and business marts for revenue, customer LTV, and fulfillment SLA tracking. I used dbt tests for primary keys, relationships, accepted values, and custom business rules, so the pipeline is not just transforming data but validating reliability before analytics consumption.

## What makes this stronger than a tutorial clone

This is not just “load CSV and make charts.” It demonstrates actual Data Engineering thinking:

- You separate raw ingestion from business transformation.
- You preserve source metadata for debugging.
- You validate cardinality before joining facts.
- You test referential integrity between orders, customers, items, payments, and shipments.
- You build reusable marts that answer business questions.
- You create a project structure that can later support orchestration, CI/CD, cloud storage, and production monitoring.

## Future improvements

Add these only after the core project works:

1. Replace local files with AWS S3 external stage.
2. Add Airflow DAG for ingestion + dbt execution.
3. Add Snowpipe for continuous loading.
4. Add Great Expectations or Elementary for observability.
5. Add Tableau/Power BI dashboard over Gold marts.
6. Add GitHub Actions that runs dbt tests on pull requests.
7. Add incremental loading by `updated_at` watermark.
