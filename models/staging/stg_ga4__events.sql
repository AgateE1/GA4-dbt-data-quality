-- One row per GA4 event, with the nested fields we need pulled into columns.
select
    to_hex(md5(concat(user_pseudo_id, '-', cast(event_timestamp as string)))) as event_key,
    parse_date('%Y%m%d', event_date) as event_date,
    timestamp_micros(event_timestamp) as event_at,
    event_name,
    user_pseudo_id,
    (select value.int_value from unnest(event_params) where key = 'ga_session_id') as session_id,
    ecommerce.transaction_id as transaction_id,
    ecommerce.purchase_revenue_in_usd as revenue_usd,
    ecommerce.total_item_quantity as item_quantity,
    device.category as device_category,
    traffic_source.medium as traffic_medium,
    geo.country as country
from {{ source('ga4', 'events') }}
where _table_suffix between '{{ var("start_date") }}' and '{{ var("end_date") }}'
