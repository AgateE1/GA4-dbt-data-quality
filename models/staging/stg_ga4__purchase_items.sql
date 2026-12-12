-- One row per item line inside a purchase event.
select
    to_hex(md5(concat(user_pseudo_id, '-', cast(event_timestamp as string)))) as event_key,
    item.item_id,
    item.item_name,
    item.quantity,
    item.price_in_usd as price_usd,
    item.item_revenue_in_usd as item_revenue_usd
from {{ source('ga4', 'events') }}
cross join unnest(items) as item
where _table_suffix between '{{ var("start_date") }}' and '{{ var("end_date") }}'
  and event_name = 'purchase'
