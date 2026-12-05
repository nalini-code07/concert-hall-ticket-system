
  
  create view "concert_hall"."main"."stg_tickets__dbt_tmp" as (
    -- Clean the raw booking export: trim stray spaces from names and
-- turn prices that are only spaces into reaal NULLs befor casting to a number.
select
    cast(ticket_id as integer) as ticket_id,
    cast(concert_id as integer) as concert_id,
    trim(buyer_name) as buyer_name,
    cast(nullif(trim(price_paid), '') as decimal(10, 2)) as price_paid
    from "concert_hall"."main"."raw_tickets"
  );
