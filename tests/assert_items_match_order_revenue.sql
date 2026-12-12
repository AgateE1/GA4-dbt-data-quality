-- Warns where the item lines do not add up to the order total.
{{ config(severity='warn') }}

select
    purchase_key,
    transaction_id,
    revenue_usd,
    item_revenue_usd
from {{ ref('fct_purchases') }}
where abs(coalesce(revenue_usd, 0) - coalesce(item_revenue_usd, 0)) > 0.01
