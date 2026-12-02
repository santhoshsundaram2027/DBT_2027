{{
    config(
             materialized = 'table'
          )
}}

select account_id,
       customer_id,
       branch_id,
       product_id,
       account_type,
       account_status,
       open_date,
       currency_code
from {{ source('banking','BANK_ACCOUNTS')}}