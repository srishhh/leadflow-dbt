SELECT
    l.lead_id,
    l.chat_id,
    l.client_id,
    l.captured_at,
    l.lead_status,
    l.lead_value,
    c.visitor_id,
    c.started_at AS chat_started_at,
    c.status AS chat_status,
    c.channel,
    c.afr_enabled,
    cl.client_name,
    cl.industry,
    cl.is_active AS client_is_active

FROM {{ ref('stg_leads') }} AS l
LEFT JOIN {{ ref('stg_chats') }} AS c
    ON l.chat_id = c.chat_id
LEFT JOIN {{ ref('stg_clients') }} AS cl
    ON l.client_id = cl.client_id