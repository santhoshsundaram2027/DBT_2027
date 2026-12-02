{{
    config(materialized = 'view')
}}

with customer_source as (
                          select customer_id,
                                 customer_name,
                                 email,
                                 phone,
                                 city,
                                 state,
                                 customer_type,
                                 created_date
                          from {{source('banking','BANK_CUSTOMERS')}}
),
deduplicate as(
                select *, row_number() over(partition by customer_id order by created_date desc) as dup 
                from customer_source
)
select customer_id,
       TRIM(customer_name) as customer_name,
       TRIM(lower(email)) as email,
       phone,
       city,
       state,
       customer_type,
       created_date 
from deduplicate 
where dup=1