# GA4 shop: can the purchase data be trusted?

A dbt and BigQuery project that finds and fixes repeated purchases in Google's public GA4 sample e-commerce data (November 2020 to January 2021).

## Result
Repeated purchase events overstated revenue by about **5.9%**.

| | Before | After |
|---|---|---|
| Purchases | 5,692 | 5,372 |
| Revenue (USD) | 362,165 | 340,647 |

## What I found
- Most repeated order IDs came from the same user with the same amount, which looks like one order recorded more than once. The data does not show why.
- 15 order IDs were shared by different users, so order ID alone is not a safe key.
- 906 purchases have no order ID.

## The fix
Keep the first purchase for each combination of order ID, user and amount. Purchases without an order ID are all kept. A dbt test now fails if a repeat gets through.

**Trade-off:** two genuine, identical orders under one ID would be counted once.

## Still open
- Item totals do not always match the order total (test warns).
- Repeats among purchases with no order ID cannot be detected by this rule.

## Models
| Model | One row per |
|---|---|
| stg_ga4__events | event |
| stg_ga4__purchase_items | item line in a purchase |
| fct_purchases | purchase, repeats removed |
| fct_daily_sales | day |

## Tools and AI use
dbt, BigQuery, GitHub. The SQL, tests, fix and README draft were written with an AI assistant. I set up the environment, ran the builds and queries and checked the results. One AI-written line failed in BigQuery (partitioning by a decimal) and had to be corrected.

The data is anonymised and obfuscated, so the figures show the method, not the real shop's performance.
