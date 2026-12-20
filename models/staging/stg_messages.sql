SELECT
    CAST(message_id AS VARCHAR) AS message_id,
    CAST(chat_id AS VARCHAR) AS chat_id,

    LOWER(TRIM(sender_type)) AS sender_type,

    CAST(sent_at AS TIMESTAMP) AS sent_at,

    TRIM(message_text) AS message_text,

    CAST(ai_assisted AS BOOLEAN) AS ai_assisted

FROM {{ ref('messages') }}