SELECT *
FROM {{ ref('int_transactions_dedup') }}
WHERE AMOUNT <= 0