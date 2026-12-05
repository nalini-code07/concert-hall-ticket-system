
    
    

with all_values as (

    select
        price_band as value_field,
        count(*) as n_records

    from "concert_hall"."main"."fct_tickets"
    group by price_band

)

select *
from all_values
where value_field not in (
    'concession','standard','premium'
)


