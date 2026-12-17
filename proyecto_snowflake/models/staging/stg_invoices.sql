{{ config(materialized = 'view') }}

WITH source AS (
    SELECT * FROM {{ source('raw_data','INVOICES') }}
),

cleaned AS (
    SELECT
        CAST(invoice_id AS VARCHAR) AS invoice_id,
        {{ clean_text('client_name') }}  AS client_name,
        CAST(amount AS FLOAT) AS amount,
        {{ clean_text('status') }} AS invoice_status
    FROM source
)

SELECT * FROM cleaned
