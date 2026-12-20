SELECT
    chat_id,
    COUNT(*) AS message_count,
    SUM(
        CASE WHEN sender_type = 'visitor'
        THEN 1 ELSE 0 END
    ) AS visitor_message_count,

    SUM(
        CASE WHEN sender_type = 'agent'
        THEN 1 ELSE 0 END
    ) AS agent_message_count,

    SUM(
        CASE WHEN sender_type = 'afr'
        THEN 1 ELSE 0 END
    ) AS afr_message_count,

    MIN(sent_at) AS first_message_at,
    MAX(sent_at) AS last_message_at

FROM {{ ref('stg_messages') }}
GROUP BY chat_id
