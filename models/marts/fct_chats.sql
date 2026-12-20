SELECT
    chat_id,
    client_id,
    visitor_id,
    CAST(started_at AS DATE) AS chat_date,
    started_at,
    ended_at,
    CASE
        WHEN ended_at IS NOT NULL
        THEN DATE_DIFF('second', started_at, ended_at)
        ELSE NULL
    END AS chat_duration_seconds,
    status,
    channel,
    afr_enabled,
    message_count,
    visitor_message_count,
    agent_message_count,
    afr_message_count,
    first_message_at,
    last_message_at,
    lead_count,
    new_lead_count,
    qualified_lead_count,
    converted_lead_count,
    total_lead_value

FROM {{ ref('int_chat_enriched') }}