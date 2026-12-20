SELECT
    c.chat_id,
    c.client_id,
    c.visitor_id,
    c.started_at,
    c.ended_at,
    c.status,
    c.channel,
    c.afr_enabled,

    COALESCE(m.message_count, 0) AS message_count,
    COALESCE(m.visitor_message_count, 0) AS visitor_message_count,
    COALESCE(m.agent_message_count, 0) AS agent_message_count,
    COALESCE(m.afr_message_count, 0) AS afr_message_count,

    m.first_message_at,
    m.last_message_at,

    COALESCE(l.lead_count, 0) AS lead_count,
    COALESCE(l.new_lead_count, 0) AS new_lead_count,
    COALESCE(l.qualified_lead_count, 0) AS qualified_lead_count,
    COALESCE(l.converted_lead_count, 0) AS converted_lead_count,
    COALESCE(l.total_lead_value, 0) AS total_lead_value

FROM {{ ref('stg_chats') }} AS c

LEFT JOIN {{ ref('int_chat_message_metrics') }} AS m
    ON c.chat_id = m.chat_id

LEFT JOIN {{ ref('int_chat_lead_metrics') }} AS l
    ON c.chat_id = l.chat_id