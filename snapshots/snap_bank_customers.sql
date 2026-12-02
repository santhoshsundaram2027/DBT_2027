
{% snapshot snap_bank_customers %}

{{
    config(
        target_schema='SNAPSHOTS',
        unique_key='CUSTOMER_ID',
        strategy='check',
        check_cols=[
                    'CUSTOMER_NAME',
                    'EMAIL',
                    'PHONE',
                    'CITY',
                    'STATE',
                    'CUSTOMER_TYPE'
                   ]
    )       
}}

SELECT *
FROM {{ source('banking', 'BANK_CUSTOMERS') }}

{% endsnapshot %}
