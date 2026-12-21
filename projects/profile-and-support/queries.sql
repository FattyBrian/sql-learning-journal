-- 1. User 6's profile and successful transaction total.
-- One result row per user. NULL balance means no successful transactions.
SELECT
  users.id,
  users.name,
  users.age,
  users.username,
  countries.name AS country_name,
  SUM(transactions.amount) AS balance
FROM users
INNER JOIN countries
  ON users.country_code = countries.country_code
LEFT JOIN transactions
  ON users.id = transactions.user_id
  AND transactions.was_successful IS TRUE
WHERE users.id = 6
GROUP BY users.id, users.name, users.age, users.username, countries.name;

-- 2. Ticket counts for every user, including users without tickets.
SELECT
  users.id,
  users.name,
  users.username,
  COUNT(support_tickets.id) AS support_ticket_count
FROM users
LEFT JOIN support_tickets
  ON users.id = support_tickets.user_id
GROUP BY users.id, users.name, users.username
ORDER BY users.id;

-- 3. Totals for all users, including no-success and no-transaction cases.
SELECT
  users.id,
  users.name,
  SUM(transactions.amount) AS transaction_sum,
  COUNT(transactions.id) AS successful_transaction_count
FROM users
LEFT JOIN transactions
  ON users.id = transactions.user_id
  AND transactions.was_successful IS TRUE
GROUP BY users.id, users.name
ORDER BY transaction_sum DESC, users.id;

-- 4. HAVING example: keep groups with at least two tickets.
SELECT
  users.id,
  users.name,
  COUNT(support_tickets.id) AS support_ticket_count
FROM users
INNER JOIN support_tickets
  ON users.id = support_tickets.user_id
GROUP BY users.id, users.name
HAVING COUNT(support_tickets.id) >= 2
ORDER BY users.id;
