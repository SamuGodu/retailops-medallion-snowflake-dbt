SELECT
    {{ create_surrogate_key(['customer_id']) }} AS customer_key,
    customer_id,
    first_name,
    last_name,
    email,
    country,
    signup_date,
    customer_status,
    updated_at
FROM {{ ref('stg_customers') }}
