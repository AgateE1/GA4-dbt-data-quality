# Investigation: repeated order IDs

## 1. What failed
`unique_fct_purchases_transaction_id` warned: 326 order IDs appeared more than once (335 extra rows).

## 2. What I looked at
Counted purchases, missing IDs and repeats, then listed the most repeated IDs with users, amounts and timestamps. Then grouped every repeated ID by pattern:

| Pattern | IDs | Extra rows | Revenue beyond first (USD) |
|---|---|---|---|
| Same user, same amount | 311 | 317 | 21,306 |
| Different users share an ID | 15 | 18 | 842 |

## 3. Cause
**What the data shows:** most repeats have the same user and amount. Some IDs are used by different users.

**What I am guessing:** the same-user repeats are one order recorded more than once, for example by a page reload. The data does not confirm why.

## 4. Options
| Option | Rows removed | Revenue removed (USD) | Risk |
|---|---|---|---|
| Keep everything | 0 | 0 | Revenue likely overstated |
| One row per order ID | 335 | about 22,148 | Deletes other users' orders |
| One row per ID, user and amount | 320 | 21,518 | Merges two identical genuine orders |

## 5. Fix
I chose one row per order ID, user and amount, keeping the earliest. Purchases with no ID are all kept. It removes 320 rows: the 317 above plus 3 same-user repeats inside shared IDs.

## 6. Proof it worked
`assert_no_repeat_purchases` passes. Build: 14 passed, 2 warnings, 0 errors.

| | Before | After |
|---|---|---|
| Purchases | 5,692 | 5,372 |
| Revenue (USD) | 362,165 | 340,647 |
