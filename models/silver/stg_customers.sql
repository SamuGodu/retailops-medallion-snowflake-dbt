WITH source AS (
    SELECT * FROM {{ source('retailops_raw', 'raw_customers') }}
),

renamed AS (
    SELECT
        customer_id,
        initcap(trim(first_name)) AS first_name,
        initcap(trim(last_name)) AS last_name,
        lower(trim(email)) AS email,
        upper(trim(country)) AS country,
        try_to_date(signup_date) AS signup_date,
        lower(trim(customer_status)) AS customer_status,
        try_to_timestamp_ntz(updated_at) AS updated_at,
        _source_file,
        _loaded_at
    FROM source
),

deduped AS (
    SELECT *
    FROM renamed
    QUALIFY row_number() OVER (
        PARTITION BY customer_id
        ORDER BY updated_at DESC, _loaded_at DESC
    ) = 1
)

SELECT * FROM deduped
