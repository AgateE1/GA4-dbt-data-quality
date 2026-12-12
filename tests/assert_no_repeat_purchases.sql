-- Fails if the same order ID, user and amount appear more than once.
select
    transaction_id,
    user_pseudo_id,
    cast(revenue_usd as string) as revenue,
    count(*) as events
from {{ ref('fct_purchases') }}
where transaction_id is not null
group by transaction_id, user_pseudo_id, revenue
having count(*) > 1