{{ 
    config(
            materialized = 'table'
          )
}}

select branch_id,
       branch_name,
       city,
       state,
       ifsc_code
from {{ source('banking','BANK_BRANCHES')}}