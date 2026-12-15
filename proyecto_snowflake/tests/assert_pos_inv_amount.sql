SELECT
  invoice_id,
  amount
FROM {{ ref('fct_invoices') }}
WHERE amount < 0