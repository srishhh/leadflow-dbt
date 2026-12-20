SELECT
    CAST(client_id AS VARCHAR) AS client_id,
    TRIM(client_name) AS client_name,
    TRIM(industry) AS industry,
    CAST(created_at AS DATE) AS created_at,
    CAST(is_active AS BOOLEAN) AS is_active
FROM {{ ref('clients') }}