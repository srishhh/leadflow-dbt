SELECT
    chat_id,
    COUNT(*) AS lead_count,
    SUM(
        CASE WHEN lead_status = 'new'
        THEN 1 ELSE 0 END
    ) AS new_lead_count,

    SUM(
        CASE WHEN lead_status = 'qualified'
        THEN 1 ELSE 0 END
    ) AS qualified_lead_count,

    SUM(
        CASE WHEN lead_status = 'converted'
        THEN 1 ELSE 0 END
    ) AS converted_lead_count,

    SUM(COALESCE(lead_value, 0)) AS total_lead_value

FROM {{ ref('stg_leads') }}
GROUP BY chat_id