SELECT
    CAST(chat_id AS VARCHAR) AS chat_id,
    CAST(client_id AS VARCHAR) AS client_id,
    CAST(visitor_id AS VARCHAR) AS visitor_id,

    CAST(started_at AS TIMESTAMP) AS started_at,
    CAST(ended_at AS TIMESTAMP) AS ended_at,

    LOWER(TRIM(status)) AS status,
    LOWER(TRIM(channel)) AS channel,

    CAST(afr_enabled AS BOOLEAN) AS afr_enabled

FROM {{ ref('chats') }}