-- Every boundry price must land in the expected band.
-- Tickets 106, 108 and 109 must not appear at all.
-- Any row returned here is a failure.
with expected as (
    select 101 as ticket_id, 'concession' as expected_band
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

left join {{ ref('fct_tickets') }} as fct
    on fct.ticket_id = expected.ticket_id

where fct.ticket_id is null
    or fct.price_band is null
    or expected.expected_band is null
    or lower(trim(cast(fct.price_band as varchar))) <> lower(trim(cast(expected.expected_band as varchar)))

union all 

select ticket_id, 'absent' as expected_band, price_band as actual_band
from {{ ref('fct_tickets') }}
where ticket_id in (106, 108, 109)

