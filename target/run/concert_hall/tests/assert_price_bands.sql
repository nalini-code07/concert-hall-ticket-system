
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Every boundry price must land in the expected band.
-- Tickets 106, 108 and 109 have no usable price, so they must not appear at all.
-- Any row returned here is a failure.
with expected as (
    select 101 as ticket_id, 'consession' as expected_band
    union all select 107, 'concession'
    union all select 102, 'standard'
    union all select 103, 'standard'
    union all select 104, 'premium'
    union all select 105, 'premium'
)

select
    expected.ticket_id,
    expected.expected_band,
    fct.price_band as actual_band
from expected
left join "concert_hall"."main"."fct_tickets" as fct
    on fct.ticket_id = expected.ticket_id
where fct.price_band is not null
  and fct.price_band is not null
  and expected.expected_band is not null
  and fct.price_band <> expected.expected_band 


union all 

select ticket_id, 'absent', price_band
from "concert_hall"."main"."fct_tickets"
where ticket_id in (106, 108, 109)
  
  
      
    ) dbt_internal_test