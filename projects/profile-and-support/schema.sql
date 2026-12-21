-- Original practice schema, inspired by the topics in my SQL questions.
PRAGMA foreign_keys = ON;

CREATE TABLE countries (
  country_code TEXT PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE users (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  age INTEGER,
  username TEXT NOT NULL UNIQUE,
  country_code TEXT NOT NULL REFERENCES countries(country_code)
);

CREATE TABLE transactions (
  id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  amount INTEGER NOT NULL,
  was_successful INTEGER NOT NULL CHECK (was_successful IN (0, 1))
);

CREATE TABLE support_tickets (
  id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id)
);
