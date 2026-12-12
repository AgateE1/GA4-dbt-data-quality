-- One row per day. The metric definitions live here so every report uses the same ones.
select
    order_date,
    count(*) as purchase_events,
    countif(transaction_id is not null) as identified_orders,
    countif(is_missing_transaction_id) as purchases_missing_id,
    sum(revenue_usd) as revenue_usd,
    safe_divide(sum(revenue_usd), countif(revenue_usd is not null)) as average_order_value_usd
from {{ ref('fct_purchases') }}
group by order_date