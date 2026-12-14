{{ config(materialized = 'table') }}

WITH stg_invoices AS (
    SELECT * FROM {{ ref('stg_invoices') }}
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