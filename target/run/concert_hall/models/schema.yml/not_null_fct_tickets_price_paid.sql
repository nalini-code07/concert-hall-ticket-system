
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select price_paid
from "concert_hall"."main"."fct_tickets"
where price_paid is null



  
  
      
    ) dbt_internal_test