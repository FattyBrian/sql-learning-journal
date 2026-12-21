# Mistakes and lessons from my SQL questions

These entries document questions I actually raised in the conversation. Corrected explanations and examples were prepared with AI assistance and should be rewritten from memory during review.

## Why did removing GROUP BY leave one output row?

My query selected a user's name along with `SUM(transactions.amount)` and `COUNT(transactions.was_successful)`.

`GROUP BY users.id` creates a summary for each user. Without grouping, the aggregates summarize the whole joined input as one group. Removing `ORDER BY` only removes sorting; it does not change the number of groups.

SQLite permits a selected column that is neither grouped nor aggregated, often called a bare column. Its value can come from an arbitrary row in the group. A name beside an overall total therefore does not identify whose total it is. Other databases may reject the query.

**Rule to remember:** decide what one result row represents before writing the query.

## Why list several columns in GROUP BY?

If `users.id` is the primary key, it determines the user's name, age, and username. Some databases recognize this dependency and allow those fields to be selected while grouping only by the key. Recognition varies by database and does not automatically cover every field in another joined table.

SQLite is especially permissive: it allows bare columns even without proving that dependency. In this particular user report, grouping by the unique user ID is unambiguous for that user's own fields. It is not a general license to select unrelated columns from grouped rows.

Listing every selected nonaggregate column is a clear, broadly portable beginner approach. My earlier guidance was about compatibility, not a rule that SQLite always requires.

## Missing comma in a SELECT list

I wrote `countries.name AS country_name` immediately before `SUM(...) AS balance` without a separating comma.

```sql
SELECT
  countries.name AS country_name,
  SUM(transactions.amount) AS balance
```

Each selected expression needs a comma except the last one.

## WHERE versus HAVING

I tried `HAVING transactions.was_successful IS TRUE` when I wanted to sum only successful transactions.

`WHERE` filters individual rows before grouping. `HAVING` filters groups after aggregation, for example `HAVING SUM(amount) > 100`.

For a `LEFT JOIN` where the user must remain even without successful transactions, put the success condition in the join's `ON` clause:

```sql
LEFT JOIN transactions
  ON users.id = transactions.user_id
  AND transactions.was_successful IS TRUE
```

Moving that success condition into `WHERE` would remove the unmatched rows, since their transaction columns are NULL.

## Incomplete INNER JOIN syntax

I wrote:

```sql
INNER JOIN users.id = support_tickets.user_id
```

The joined table and `ON` were missing. Correct form:

```sql
INNER JOIN support_tickets
  ON users.id = support_tickets.user_id
```

## Counting tickets and successful transactions correctly

`COUNT(was_successful)` counts non-NULL values, including false values. It does not count only successful transactions. Filter successful rows first when that is the requirement.

With a left join, use `COUNT(support_tickets.id)` to get zero for a user with no tickets. `COUNT(*)` would count the preserved user row and report one.

## Retrieving exactly user 6

`WHERE users.id = 6` selects the requested user. `LIMIT 1` alone could select a different person. Grouping their joined transactions produces one summary row, assuming the user exists and the other required joins can match.

Without successful transactions, `SUM` returns NULL. I have deliberately left this behavior visible rather than introducing `COALESCE` before learning it.

Reference: [SQLite SELECT documentation, including bare columns and outer joins](https://www.sqlite.org/lang_select.html).
