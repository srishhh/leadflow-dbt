SELECT
    client_id,
    client_name,
    industry,
    created_at,
    is_active

FROM {{ ref('stg_clients') }}