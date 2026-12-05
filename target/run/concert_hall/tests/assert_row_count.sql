
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- fct_tickets must hold exactly the staged tickets that have a price.
-- Returns one row (a failure) when the two counts disagree.
with staged as (
    select count(*) as n from "concert_hall"."main"."stg_tickets" where price_paid is not null
),

fact as (
    select count(*) as n from "concert_hall"."main"."fct_tickets"
)

select staged.n as staged_count, fact.n as fact_count 
from staged, fact
where staged.n <> fact.n
  
  
      
    ) dbt_internal_test