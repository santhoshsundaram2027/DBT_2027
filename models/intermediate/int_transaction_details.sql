
{{ config(materialized='table') }}

SELECT

    T.TRANSACTION_ID,
    C.CUSTOMER_ID,
    C.CUSTOMER_NAME,
    A.ACCOUNT_ID,
    A.ACCOUNT_TYPE,
    A.ACCOUNT_STATUS,
    B.BRANCH_ID,
    B.BRANCH_NAME,
    P.PRODUCT_ID,
    P.PRODUCT_NAME,
    T.TRANSACTION_DATE,
    T.TRANSACTION_TYPE,
    T.TRANSACTION_CHANNEL,
    T.AMOUNT,
    T.CURRENCY_CODE,
    T.DEBIT_CREDIT,
    T.TRANSACTION_STATUS

FROM {{ ref('int_transactions_dedup') }} T

INNER JOIN {{ ref('stg_bank_accounts') }} A
    ON T.ACCOUNT_ID = A.ACCOUNT_ID

INNER JOIN {{ ref('stg_bank_customers') }} C
    ON A.CUSTOMER_ID = C.CUSTOMER_ID

LEFT JOIN {{ ref('stg_bank_branches') }} B
    ON A.BRANCH_ID = B.BRANCH_ID

LEFT JOIN {{ ref('stg_bank_products') }} P
    ON A.PRODUCT_ID = P.PRODUCT_ID
