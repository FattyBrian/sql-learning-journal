-- Entirely fictional people and transactions. Amounts use whole demo units.
INSERT INTO countries (country_code, name) VALUES
  ('HK', 'Hong Kong'),
  ('GB', 'United Kingdom');

INSERT INTO users (id, name, age, username, country_code) VALUES
  (6, 'Alex', 26, 'alex_demo', 'HK'),
  (7, 'Sam', 30, 'sam_demo', 'GB'),
  (8, 'Jordan', 22, 'jordan_demo', 'HK'),
  (9, 'Taylor', 35, 'taylor_demo', 'GB');

INSERT INTO transactions (id, user_id, amount, was_successful) VALUES
  (1, 6, 100, 1),
  (2, 6, 50, 1),
  (3, 6, 999, 0),
  (4, 7, 25, 0),
  (5, 9, 200, 1);

INSERT INTO support_tickets (id, user_id) VALUES
  (1, 6),
  (2, 6),
  (3, 7);
