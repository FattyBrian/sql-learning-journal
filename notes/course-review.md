# SQL course review

Reviewed on 21 December 2026. The dashboard shows all 97 lessons completed. The table below maps the course's chapter titles and lesson counts to revision topics. Specific lesson topics were checked in the signed-in chapter menus; explanations below are original study notes. Historical submissions were not audited individually.

| Chapter | Lessons | Topics covered |
| --- | ---: | --- |
| 1. Introduction | 7 | Selecting columns, SQL databases, SQL versus NoSQL |
| 2. Tables | 10 | Table creation, alteration, migrations, data types |
| 3. Constraints | 7 | NULL, constraints, primary and foreign keys, schemas |
| 4. CRUD | 13 | INSERT, SELECT, UPDATE, DELETE, COUNT, WHERE, ORMs |
| 5. Basic Queries | 11 | Aliases, functions, BETWEEN, DISTINCT, AND, OR, IN, LIKE |
| 6. Structuring | 6 | LIMIT, ORDER BY, ordering before limiting |
| 7. Aggregations | 10 | SUM, MAX, MIN, GROUP BY, AVG, HAVING, ROUND |
| 8. Subqueries | 5 | Nested queries, invoice practice, queries without tables |
| 9. Normalization | 13 | Relationships, dependencies, 1NF, 2NF, 3NF, BCNF |
| 10. Joins | 10 | Namespacing, inner and outer joins, support ticket practice |
| 11. Performance | 5 | Indexes, multi-column indexes, denormalization, injection prevention |

## 1. Introduction — choosing data

SQL stands for Structured Query Language. A relational database organizes information into tables with rows and columns. SQL is the language; SQLite, PostgreSQL, and MySQL are database systems with differences in supported syntax and behavior.

```sql
SELECT name, username
FROM users;
```

`SELECT` chooses the result columns. `FROM` identifies their source. Commas separate columns; a semicolon ends the statement. `SELECT *` requests all columns, while explicit columns make a report's requirements clearer.

Relational databases support structured tables and relationships. NoSQL covers several other models, including document and key-value storage; the choice depends on the data and access requirements.

## 2. Tables — defining structure

```sql
CREATE TABLE countries (
  country_code TEXT PRIMARY KEY,
  name TEXT NOT NULL
);
```

Table definitions describe column names, types, and constraints. SQLite uses a flexible type system, so its types should not be assumed to behave exactly like another database's types.

`ALTER TABLE` changes an existing table. A migration records a schema change so it can be repeated. An up migration applies a change; a down migration attempts to reverse it. Reversing a schema change does not necessarily recover deleted data.

Review task: add a column to a practice table, then explain what happens to existing rows.

## 3. Constraints — protecting valid data

A primary key uniquely identifies a row. A foreign key declares a relationship to a key in another table. `NOT NULL` requires a value; other constraints can enforce uniqueness or valid ranges.

`NULL` represents a missing or unknown value. Test it with `IS NULL` or `IS NOT NULL`, rather than `= NULL`.

```sql
SELECT id, username
FROM users
WHERE age IS NULL;
```

A schema is the database's structural definition. Relationships describe how rows connect across tables. In SQLite, enable foreign-key enforcement on each connection with `PRAGMA foreign_keys = ON;` when relying on those constraints.

## 4. CRUD — changing and reading rows

CRUD means create, read, update, and delete. Creating a row uses `INSERT`, which is different from creating a table.

```sql
INSERT INTO countries (country_code, name)
VALUES ('NZ', 'New Zealand');

SELECT name FROM countries WHERE country_code = 'NZ';

UPDATE countries SET name = 'New Zealand'
WHERE country_code = 'NZ';

DELETE FROM countries WHERE country_code = 'NZ';
```

`WHERE` restricts the affected rows. An `UPDATE` or `DELETE` without a filter can affect the entire table. Before changing practice data, run a `SELECT` with the same condition to inspect the rows.

`COUNT(*)` counts rows; `COUNT(column)` counts rows whose specified value is not NULL. An ORM lets application code interact with database records through objects, but understanding the resulting SQL still matters.

## 5. Basic Queries — filtering and naming results

`AS` assigns a result alias; it does not rename the underlying column. `DISTINCT` removes duplicate combinations of the selected values.

```sql
SELECT DISTINCT country_code AS country
FROM users
WHERE age BETWEEN 18 AND 30
  AND country_code IN ('HK', 'GB');
```

`BETWEEN` includes both endpoints. `AND` requires both conditions; `OR` accepts either. Parentheses make mixed logic clear. `IN` checks membership in a list or subquery.

`LIKE 'Al%'` matches a pattern beginning with `Al`. `%` matches zero or more characters; `_` matches one character. Case sensitivity can vary by database and settings. Functions calculate or transform values; their names and behavior may differ by database.

## 6. Structuring — sorting and limiting

```sql
SELECT id, name, age
FROM users
ORDER BY age DESC, id ASC
LIMIT 3;
```

`ORDER BY` sorts rows; `ASC` means ascending and `DESC` descending. `LIMIT` caps the result count. Without an explicit order, a database does not promise which rows come first. A second sort key makes ties predictable.

Sorting does not create groups or calculate totals. Limiting a sorted result is useful for top-N reports.

## 7. Aggregations — moving from rows to summaries

`SUM`, `AVG`, `MIN`, `MAX`, and `COUNT` summarize values. `GROUP BY` defines which rows belong to each summary. `ROUND` controls numeric rounding, rather than guaranteeing a particular text display format.

```sql
SELECT user_id, SUM(amount) AS transaction_sum
FROM transactions
WHERE was_successful IS TRUE
GROUP BY user_id
HAVING SUM(amount) > 100
ORDER BY transaction_sum DESC;
```

Here, `WHERE` chooses successful transaction rows before aggregation. `GROUP BY` creates a group for each user. `HAVING` keeps groups whose total exceeds 100. `ORDER BY` sorts those summaries.

An aggregate query without `GROUP BY` normally summarizes the whole filtered input in one result row. `SUM` over no non-NULL inputs returns NULL; `COUNT` returns zero.

## 8. Subqueries — a query inside another query

```sql
SELECT id, name
FROM users
WHERE id IN (
  SELECT user_id
  FROM transactions
  WHERE was_successful IS TRUE
);
```

The inner query supplies user IDs to the outer filter. Subqueries can also supply a single calculated value. A correlated subquery refers to the current row of its outer query. A scalar subquery should be designed to produce one value.

SQL can calculate values without reading a table, for example `SELECT 2 + 3;`.

I have discussed a correlated balance subquery, but currently prefer practising its JOIN and GROUP BY alternative.

## 9. Normalization — designing relationships

One-to-many: one user can have many transactions. Many-to-many: users can belong to several groups and groups can contain several users; a linking table stores the memberships.

Normalization reduces duplication and the risk of inconsistent updates. A functional dependency means one set of values determines another: a user's primary key determines their username.

- **1NF:** avoid repeating column groups and store values appropriate to each column's domain.
- **2NF:** satisfy 1NF and avoid non-key attributes depending on only part of a candidate key. Composite keys make partial dependencies especially relevant.
- **3NF:** satisfy 2NF; for every nontrivial dependency X → A, X is a superkey or A belongs to a candidate key. In common designs this removes non-key facts that depend on other non-key facts.
- **BCNF:** every determinant in a nontrivial dependency must be a superkey. A superkey uniquely identifies a row; a candidate key is a minimal superkey.

For example, store a country's name in `countries` and reference its code from `users`, instead of repeating the country name in every user row.

Review task: explain an update anomaly in a duplicated country-name design, then sketch the normalized tables.

## 10. Joins — connecting tables

```sql
SELECT users.name, countries.name AS country_name
FROM users
INNER JOIN countries
  ON users.country_code = countries.country_code;
```

The joined table follows `JOIN`; the matching rule follows `ON`. Namespacing a column with its table avoids ambiguity.

- `INNER JOIN` returns matching row combinations.
- `LEFT JOIN` also preserves unmatched rows from the left, with NULLs for the right-side columns.
- `RIGHT JOIN` preserves the right side.
- `FULL OUTER JOIN` preserves unmatched rows from both sides.

Outer-join support depends on the database and version. The runnable project only needs inner and left joins.

One-to-many joins repeat a parent's columns for each matching child. Aggregate at the intended level. Joining two independent child tables at once can multiply matches and inflate counts or sums; the project reports transactions and tickets separately.

## 11. Performance and safe database use

An index provides a lookup structure that can reduce the work required for some searches, joins, and sorts. Indexes require storage and add work to writes. They do not guarantee that every query gets faster.

A multi-column index stores an ordered combination of columns; column order matters. Confirm whether a particular index helps using a query plan and measurements on representative data.

Denormalization deliberately duplicates or precomputes data to speed selected reads. It creates responsibility for keeping those copies consistent.

SQL injection prevention belongs in application code: use the database library's parameter binding for values, rather than constructing SQL strings with user input. Binding keeps values separate from SQL syntax; it is more precise than describing the defense only as “sanitizing input.”

## Suggested practice after completion

1. Rebuild the profile query without copying it, and explain each clause.
2. Predict results for a user with no transactions, only failed transactions, or no tickets.
3. Write a group filter such as “users with at least two tickets.”
4. Build a small original report with fictional data and document its expected rows.
5. Revisit normalization and indexes with concrete examples before claiming confidence in those topics.

Sources: [course syllabus](https://www.boot.dev/courses/learn-sql), signed-in lesson menus, [SQLite SELECT behavior](https://www.sqlite.org/lang_select.html), and [SQLite foreign keys](https://www.sqlite.org/foreignkeys.html).
