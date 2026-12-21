# Profile and support reporting

An original practice project for JOIN, GROUP BY, SUM, COUNT, WHERE, HAVING, and ORDER BY. It adapts the reporting questions from my learning conversation using fictional data and a small original schema.

## Run

From the repository's `sql-learning` root (the folder containing the main README):

```sh
sqlite3 :memory: < projects/profile-and-support/demo.sql
```

This uses a fresh database in memory, so repeated runs do not conflict. `schema.sql`, `seed.sql`, and `queries.sql` are SQL; `demo.sql` also uses SQLite CLI commands.

## Tables and relationships

One country has many users. One user has many transactions and many support tickets. `country_code` connects users to countries; `user_id` connects transactions and tickets to users. Keys and foreign-key constraints make those relationships explicit.

Transaction amounts are whole fictional units. For this exercise, `balance` means the sum of successful recorded amounts. This is not a full accounting ledger with currencies, transfers, fees, and refunds.

## Expected results

Query 1 returns exactly:

| id | name | age | username | country_name | balance |
| ---: | --- | ---: | --- | --- | ---: |
| 6 | Alex | 26 | alex_demo | Hong Kong | 150 |

The failed transaction for 999 is excluded. The foreign key and required country code ensure each sample user has a matching country.

Query 2 counts tickets:

| id | name | username | support_ticket_count |
| ---: | --- | --- | ---: |
| 6 | Alex | alex_demo | 2 |
| 7 | Sam | sam_demo | 1 |
| 8 | Jordan | jordan_demo | 0 |
| 9 | Taylor | taylor_demo | 0 |

Query 3 summarizes successful transactions:

| id | name | transaction_sum | successful_transaction_count |
| ---: | --- | ---: | ---: |
| 9 | Taylor | 200 | 1 |
| 6 | Alex | 150 | 2 |
| 7 | Sam | NULL | 0 |
| 8 | Jordan | NULL | 0 |

Sam has only a failed transaction. Jordan has no transactions. Both remain in the result because the success filter is in the left join's ON clause. `SUM` returns NULL in those cases. Sorting is demonstrated in SQLite, where NULLs appear last for this descending order; other databases can differ.

Query 4 returns Alex, ID 6, with two tickets. Its `HAVING` filters the grouped counts.

## Design decisions I should be able to explain

- A row in the profile report represents one user, rather than one transaction.
- The country join provides the name stored in the separate country table.
- The left joins keep users who lack matching child rows.
- Counting a ticket's ID avoids counting the unmatched row as one ticket.
- Transaction totals and ticket counts use separate queries to avoid multiplying child rows together.
- All selected nonaggregate columns appear in GROUP BY for clarity and portability.
- The examples intentionally use neither a subquery nor COALESCE.

## Practice without looking at the answers

1. Retrieve user 7's profile. Predict their balance first.
2. Return only users with tickets by changing the appropriate join.
3. Return users with successful totals above 100 using HAVING.
4. Add two users with the same display name. Explain why grouping only by name would merge them.
5. Explain the difference between counting all transactions and successful transactions.
