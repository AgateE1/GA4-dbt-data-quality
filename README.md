# GA4 shop: purchase data quality with dbt and BigQuery

## Question
Can the purchase data be trusted for reporting revenue and orders?

## Data
Google's public GA4 sample e-commerce data, November 2020 to January 2021.
It is anonymised and obfuscated, so findings show the method, not the real shop's performance.

## Models
| Model | One row per |
|---|---|
| stg_ga4__events | event |
| stg_ga4__purchase_items | item line in a purchase |
| fct_purchases | purchase event |
| fct_daily_sales | day |

## Findings
_Write after running `dbt build`. See docs/investigation.md._

## What I changed
_Write after your fix._

## AI use
The starter models and tests were drafted with an AI assistant.
_Add what you checked, changed and found wrong._
