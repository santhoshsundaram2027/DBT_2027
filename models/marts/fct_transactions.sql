
{{ 
    config(
            materialized='incremental',
            unique_key='TRANSACTION_ID',
            incremental_strategy='merge'
          ) 
}}

SELECT
    TRANSACTION_ID,
    CUSTOMER_ID,
    CUSTOMER_NAME,
    ACCOUNT_ID,
    BRANCH_ID,
    BRANCH_NAME,
    PRODUCT_ID,
    PRODUCT_NAME,
    TRANSACTION_DATE,
    TRANSACTION_TYPE,
    TRANSACTION_CHANNEL,
    AMOUNT,
    CURRENCY_CODE,
    DEBIT_CREDIT,
    TRANSACTION_STATUS

FROM {{ ref('int_transaction_details') }}

WHERE TRANSACTION_STATUS IN (
    'SUCCESS',
    'FAILED',
    'REVERSED'
)

{% if is_incremental() %}
   AND TRANSACTION_DATE >= (
                             SELECT DATEADD(day, -2, COALESCE(MAX(TRANSACTION_DATE),'1900-01-01'::TIMESTAMP_NTZ ) )
                             FROM {{ this }}
                           )
{% endif %}
