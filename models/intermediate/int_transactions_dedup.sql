
{{
  config(
    materialized='incremental',
    unique_key='TRANSACTION_ID',
    incremental_strategy='merge'
  )
}}

WITH transaction_data AS (

    SELECT
        TRANSACTION_ID,
        ACCOUNT_ID,
        TRANSACTION_DATE,
        TRANSACTION_TYPE,
        TRANSACTION_CHANNEL,
        AMOUNT,
        CURRENCY_CODE,
        DEBIT_CREDIT,
        TRANSACTION_STATUS,
        REFERENCE_NUMBER,
        LOAD_TIMESTAMP

    FROM {{ source('banking', 'BANK_TRANSACTIONS') }}

    {% if is_incremental() %}

        WHERE LOAD_TIMESTAMP >= (
            SELECT DATEADD(
                hour, -2, COALESCE(
                    MAX(LOAD_TIMESTAMP),
                    '1900-01-01'::TIMESTAMP_NTZ
                )
            )
            FROM {{ this }}

        )

    {% endif %}

),

deduplicated AS (

    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY TRANSACTION_ID
            ORDER BY LOAD_TIMESTAMP DESC
        ) AS RN

    FROM transaction_data

)

SELECT
    TRANSACTION_ID,
    ACCOUNT_ID,
    TRANSACTION_DATE,
    TRANSACTION_TYPE,
    TRANSACTION_CHANNEL,
    AMOUNT,
    CURRENCY_CODE,
    DEBIT_CREDIT,
    TRANSACTION_STATUS,
    REFERENCE_NUMBER,
    LOAD_TIMESTAMP

FROM deduplicated
WHERE RN = 1
