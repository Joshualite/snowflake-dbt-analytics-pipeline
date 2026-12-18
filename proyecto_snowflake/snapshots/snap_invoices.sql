{% snapshot snap_invoices %}

{{
    config(
        target_schema = 'ANALYTICS',
        unique_key = 'invoice_id',
        strategy = 'check',
        check_cols = ['status','amount']
    )
}}

SELECT * FROM {{ source('raw_data', 'INVOICES') }}

{% endsnapshot %}