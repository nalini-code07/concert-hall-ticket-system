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
from {{ ref('stg_tickets') }}
where price_paid is not null
and ticket_id not in (106, 108, 109)