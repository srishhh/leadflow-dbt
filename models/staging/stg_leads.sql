SELECT
    CAST(lead_id AS VARCHAR) AS lead_id,
    CAST(chat_id AS VARCHAR) AS chat_id,
    CAST(client_id AS VARCHAR) AS client_id,

    CAST(captured_at AS TIMESTAMP) AS captured_at,

    LOWER(TRIM(lead_status)) AS lead_status,

    CAST(lead_value AS DECIMAL(12, 2)) AS lead_value

FROM {{ ref('leads') }}