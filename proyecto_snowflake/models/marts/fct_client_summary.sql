{{ config(materialized = 'table') }}

{% set statuses = ['ENTREGADO','DEVUELTO'] %}

WITH invoices AS (
    SELECT * FROM {{ ref('fct_invoices') }}
)

SELECT
    client_name,
    {% for status in statuses %}
        SUM(CASE WHEN invoice_status = '{{ status }}' THEN amount ELSE 0 END) AS {{ status | lower }}_amount
    {% if not loop.last %},{% endif %}
    {% endfor %}
FROM invoices
GROUP BY client_name
        