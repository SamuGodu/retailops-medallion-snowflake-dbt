# RetailOps Medallion Pipeline — Snowflake + dbt

Portfolio Data Engineering project using **Snowflake** and **dbt Core** to build a Medallion Architecture pipeline for retail operations data.

The pipeline ingests raw CSV files into Snowflake, transforms them through Silver, Intermediate, and Gold dbt models, validates data quality with automated tests, and produces analytics-ready marts for sales, customer value, and fulfillment performance.

---

## Business Scenario

RetailOps is an online store receiving daily operational files from multiple systems.

| File | Source System | Purpose |
|---|---|---|
| `customers.csv` | CRM | Customer profile data |
| `products.csv` | Catalog | Product master data |
| `orders.csv` | Order Management | Order headers |
| `order_items.csv` | Checkout | Order line items |
| `payments.csv` | Payment Processor | Payment transactions |
| `shipments.csv` | Fulfillment Provider | Shipment tracking |

The goal is to create reliable analytics models for:

- Daily sales reporting
- Customer lifetime value
- Fulfillment SLA monitoring

---

## Architecture

### Data Flow

    CSV Source Files
          |
          v
    Snowflake Internal Stage
          |
          v
    RAW Layer
          |
          v
    SILVER Layer
          |
          v
    INTERMEDIATE Layer
          |
          v
    GOLD Layer

### Layer Responsibilities

| Layer | Purpose |
|---|---|
| RAW | Stores ingested source data with lineage metadata |
| SILVER | Cleans, casts, standardizes, and deduplicates records |
| INTERMEDIATE | Applies business logic and reusable transformations |
| GOLD | Publishes facts, dimensions, and analytical marts |

---

## Tech Stack

- Snowflake
- dbt Core
- dbt Snowflake adapter
- SQL
- Git / GitHub
- GitHub Actions mock CI

---

## Skills Demonstrated

- Snowflake warehouse, database, schema, role, and stage setup
- Internal stage ingestion using `COPY INTO`
- Medallion Architecture: RAW, SILVER, INTERMEDIATE, GOLD
- dbt source definitions
- dbt staging, intermediate, fact, dimension, and mart models
- Incremental dbt model
- dbt snapshots for customer history tracking
- dbt generic tests: `unique`, `not_null`, `relationships`, `accepted_values`
- Custom dbt singular tests for business rules
- Data quality checks for duplicates, nulls, invalid statuses, orphan records, and revenue logic
- Analytics modeling for sales, customer LTV, and fulfillment SLA tracking

---

## Project Structure

    retailops-medallion-snowflake-dbt/
    ├── data/sample/                  # Mock CSV source files
    ├── snowflake/                    # Snowflake setup and ingestion scripts
    ├── models/
    │   ├── bronze/                   # dbt source definitions
    │   ├── silver/                   # Clean staging models
    │   ├── intermediate/             # Business logic models
    │   └── gold/                     # Facts, dimensions, marts
    ├── tests/                        # Custom dbt singular tests
    ├── macros/                       # Reusable dbt macros
    ├── snapshots/                    # Customer snapshot example
    ├── docs/images/                  # Execution screenshots
    ├── .github/workflows/            # Mock CI pipeline
    ├── dbt_project.yml
    ├── packages.yml
    ├── profiles.yml.example
    ├── .env.example
    └── requirements.txt

---

## Data Model Outputs

### Gold Dimensions

| Model | Purpose |
|---|---|
| `dim_customers` | Customer dimension |
| `dim_products` | Product dimension |

### Gold Facts

| Model | Purpose |
|---|---|
| `fact_orders` | Order-level fact table |
| `fact_order_items` | Order line-item fact table |
| `fact_payments` | Payment transaction fact table |

### Gold Marts

| Model | Purpose |
|---|---|
| `mart_daily_sales` | Daily sales reporting by date and channel |
| `mart_customer_ltv` | Customer lifetime value analysis |
| `mart_fulfillment_sla` | Fulfillment performance and SLA tracking |

---

## Execution Evidence

### dbt Run

The pipeline successfully built 16 dbt models:

- 1 incremental model
- 7 table models
- 8 view models

![dbt run success](docs/images/dbt_run_success.png)

### dbt Tests

The project passed 62 dbt tests covering:

- Not-null checks
- Unique key checks
- Relationship checks
- Accepted values
- Custom business-rule validations

![dbt test success](docs/images/dbt_test_success.png)

### dbt Lineage

The dbt documentation lineage graph shows the flow from raw Snowflake source tables into Silver staging models, Intermediate business logic, and Gold analytical marts.

![dbt lineage](docs/images/dbt_lineage.png)

### Snowflake Gold Layer

The Gold schema contains the final dimensional and analytical models created by dbt.

![Snowflake gold schema](docs/images/snowflake_gold_schema.png)

### Gold Mart Previews

Daily sales mart:

![Daily sales preview](docs/images/mart_daily_sales_preview.png)

Customer lifetime value mart:

![Customer LTV preview](docs/images/mart_customer_ltv_preview.png)

---

## How to Run

### 1. Create Python environment

Run:

    python -m venv .venv

Windows PowerShell:

    .\.venv\Scripts\Activate.ps1
    pip install -r requirements.txt

Mac/Linux:

    source .venv/bin/activate
    pip install -r requirements.txt

---

### 2. Configure dbt profile

Copy the example profile:

    New-Item -ItemType Directory -Force -Path "$HOME\.dbt"
    Copy-Item .\profiles.yml.example "$HOME\.dbt\profiles.yml" -Force

Set the required Snowflake environment variables:

    $env:SNOWFLAKE_ACCOUNT="your_account_identifier"
    $env:SNOWFLAKE_USER="your_username"
    $env:SNOWFLAKE_PASSWORD="your_password"
    $env:SNOWFLAKE_ROLE="RETAILOPS_TRANSFORMER"
    $env:SNOWFLAKE_WAREHOUSE="RETAILOPS_WH"
    $env:SNOWFLAKE_DATABASE="RETAILOPS_DB"
    $env:SNOWFLAKE_SCHEMA="RAW"

---

### 3. Run Snowflake setup scripts

Run these scripts in Snowflake Snowsight:

    snowflake/00_admin_setup.sql
    snowflake/01_create_raw_tables.sql
    snowflake/02_create_stages_and_file_formats.sql

---

### 4. Upload source files

Upload the files from:

    data/sample/

Into the Snowflake stage:

    RETAILOPS_DB.RAW.RETAILOPS_STAGE

Files:

    customers.csv
    products.csv
    orders.csv
    order_items.csv
    payments.csv
    shipments.csv

Verify the stage contents:

    USE ROLE RETAILOPS_TRANSFORMER;
    USE WAREHOUSE RETAILOPS_WH;
    USE DATABASE RETAILOPS_DB;
    USE SCHEMA RAW;

    LIST @retailops_stage;

---

### 5. Load RAW tables

Run these scripts in Snowflake Snowsight:

    snowflake/03_load_bronze_copy_into.sql
    snowflake/04_operational_checks.sql

---

### 6. Run dbt

    dbt debug
    dbt deps
    dbt run
    dbt test
    dbt snapshot
    dbt docs generate
    dbt docs serve

---

## Validation Results

| Step | Result |
|---|---|
| Snowflake RAW load | Successful |
| dbt run | 16 models built |
| dbt test | 62 tests passed |
| dbt snapshot | 1 snapshot created |
| dbt docs | Generated and served locally |

---

## Interview Summary

I built a Snowflake and dbt Medallion Architecture pipeline for retail operations data.

The pipeline loads raw CSV files into Snowflake using an internal stage and `COPY INTO`. The RAW layer preserves source data and ingestion metadata. dbt then transforms the data into Silver staging models, Intermediate business logic models, and Gold analytics marts.

The Gold layer supports daily sales reporting, customer lifetime value analysis, and fulfillment SLA tracking. The project includes 62 dbt tests covering primary keys, null checks, relationships, accepted values, and custom business-rule validations.

---

## Future Improvements

- Replace local file uploads with AWS S3 external stage
- Add Airflow orchestration
- Add Snowpipe for continuous ingestion
- Add Power BI or Tableau dashboard over Gold marts
- Add production-grade CI/CD for dbt validation
