
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select price_band
from "concert_hall"."main"."fct_tickets"
where price_band is null



  
  
      
    ) dbt_internal_test