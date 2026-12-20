SELECT
    lead_id,
    chat_id,
    client_id,
    captured_at,
    CAST(captured_at AS DATE) AS lead_date,
    lead_status,
    lead_value,
    visitor_id,
    chat_started_at,
    chat_status,
    channel,
    afr_enabled,
    client_name,
    industry,
    client_is_active

FROM {{ ref('int_lead_enriched') }}