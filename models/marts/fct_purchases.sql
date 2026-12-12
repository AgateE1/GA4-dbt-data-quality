-- One row per purchase event, with flags for data quality problems.
with purchases as (

    select * from {{ ref('stg_ga4__events') }}
    where event_name = 'purchase'

),

items as (

    select
        event_key,
        sum(item_revenue_usd) as item_revenue_usd
    from {{ ref('stg_ga4__purchase_items') }}
    group by event_key

)

select
    purchases.event_key as purchase_key,
    purchases.event_date as order_date,
    purchases.event_at as ordered_at,
    purchases.user_pseudo_id,
    purchases.session_id,
    nullif(purchases.transaction_id, '(not set)') as transaction_id,
    purchases.revenue_usd,
    items.item_revenue_usd,
    purchases.item_quantity,
    purchases.device_category,
    purchases.traffic_medium,
    purchases.country,
    nullif(purchases.transaction_id, '(not set)') is null as is_missing_transaction_id,
    purchases.revenue_usd is null as is_missing_revenue
from purchases
left join items
    on purchases.event_key = items.event_key
