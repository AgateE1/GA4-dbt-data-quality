-- Fails if the daily table loses or adds revenue compared with the raw events.
with source_total as (
    select round(sum(revenue_usd), 2) as revenue
    from {{ ref('stg_ga4__events') }}
    where event_name = 'purchase'
),

mart_total as (
    select round(sum(revenue_usd), 2) as revenue
    from {{ ref('fct_daily_sales') }}
)

select
    source_total.revenue as source_revenue,
    mart_total.revenue as mart_revenue
from source_total
cross join mart_total
where abs(coalesce(source_total.revenue, 0) - coalesce(mart_total.revenue, 0)) > 0.01
