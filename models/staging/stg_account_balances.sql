{{ 
    config(
            materialized = 'table'
          )
}}

select balance_id,
       account_id,
       balance_date,
       opening_balance,
       closing_balance,
       available_balance
from {{ source('banking','ACCOUNT_BALANCES')}}