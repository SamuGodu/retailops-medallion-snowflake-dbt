WITH source AS (
    SELECT * FROM {{ source('retailops_raw', 'raw_shipments') }}
),

renamed AS (
    SELECT
        shipment_id,
        order_id,
        lower(trim(carrier)) AS carrier,
        lower(trim(shipment_status)) AS shipment_status,
        try_to_timestamp_ntz(shipped_at) AS shipped_at,
        try_to_timestamp_ntz(delivered_at) AS delivered_at,
        try_to_timestamp_ntz(updated_at) AS updated_at,
        _source_file,
        _loaded_at
    FROM source
),

deduped AS (
    SELECT *
    FROM renamed
    QUALIFY row_number() OVER (
        PARTITION BY shipment_id
        ORDER BY updated_at DESC, _loaded_at DESC
    ) = 1
)

SELECT * FROM deduped
