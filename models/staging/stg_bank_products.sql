{{ 
    config(
            materialized = 'table'
          )
}}

select product_id,
       product_name,
       product_category,
       minimum_balance
from {{ source('banking','BANK_PRODUCTS')}}