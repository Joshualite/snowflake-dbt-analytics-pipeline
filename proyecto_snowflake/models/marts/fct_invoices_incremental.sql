{{
    config(
        materialized = 'incremental',
        unique_key = 'invoice_id'
    )
}}

WITH stg_invoices AS (
    SELECT * FROM {{ ref('stg_invoices') }}
    {% if is_incremental() %}
        WHERE invoice_id NOT IN (SELECT invoice_id FROM {{ this }} )
    {% endif %}
)

SELECT
    invoice_id,
    client_name,
    amount,
    invoice_status,
    CASE
       WHEN invoice_status = 'ENTREGADO' THEN amount
       ELSE 0
    END AS net_revenue
FROM stg_invoices