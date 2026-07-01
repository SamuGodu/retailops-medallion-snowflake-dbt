# Interview Talk Track

## 60-second version

I built a mock RetailOps Data Engineering project using Snowflake and dbt. Raw CSV files are loaded into Snowflake Bronze tables using internal stages and COPY INTO. dbt then transforms the raw tables into Silver staging models where I clean, cast, deduplicate, and normalize records. From there, I create intermediate models for reusable business logic, like order revenue and fulfillment timing. Finally, I publish Gold models: customer and product dimensions, order facts, daily sales, customer LTV, and fulfillment SLA marts. The project includes dbt tests for uniqueness, not-null checks, relationships, accepted values, and custom business rules.

## Strong technical points to mention

- I kept Bronze raw because raw data should stay auditable and replayable.
- I added `_source_file` and `_loaded_at` metadata for lineage and debugging.
- I used dbt sources to formally define raw Snowflake tables.
- I used window functions with `row_number()` to deduplicate by business key and latest update timestamp.
- I separated staging, intermediate, and marts to keep transformations maintainable.
- I validated join cardinality through relationships tests.
- I created custom dbt tests for negative revenue, payment variance, missing items, and fulfillment date consistency.
- I made `fact_orders` incremental to demonstrate scalable loading logic.
- I included a snapshot to show how slowly changing customer data could be tracked.

## Weak answer to avoid

Do not say: "I followed a tutorial and loaded data into dbt."

Say this instead: "I designed the project around common production patterns: raw landing, typed staging, reusable business transformations, tested dimensional marts, and CI-friendly dbt execution."

## What to build next

1. Add Airflow orchestration.
2. Replace internal stage with AWS S3 external stage.
3. Add dashboard screenshots from Tableau or Power BI.
4. Add alerting for failed dbt tests.
5. Add incremental load watermark table.
