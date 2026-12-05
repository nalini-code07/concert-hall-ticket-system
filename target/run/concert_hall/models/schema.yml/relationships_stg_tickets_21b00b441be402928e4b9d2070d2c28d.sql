
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select concert_id as from_field
    from "concert_hall"."main"."stg_tickets"
    where concert_id is not null
),

parent as (
    select concert_id as to_field
    from "concert_hall"."main"."raw_concerts"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test