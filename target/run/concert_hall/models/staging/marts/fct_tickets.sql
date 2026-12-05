
  
  create view "concert_hall"."main"."fct_tickets__dbt_tmp" as (
    select
    ticket_id,
    concert_id,
    buyer_name,
    price_paid,
    case
        when price_paid < 15 then 'concession'
        when price_paid < 30 then 'standard'
        else 'premium'
    end as price_band
from "concert_hall"."main"."stg_tickets"
where price_paid is not null
  and trim(cast(price_paid as varchar)) <> ''
  );
