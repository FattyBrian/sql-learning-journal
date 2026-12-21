-- Run from the sql-learning folder. These dot commands belong to sqlite3's CLI.
.bail on
.headers on
.mode column
.nullvalue NULL
.read projects/profile-and-support/schema.sql
.read projects/profile-and-support/seed.sql
.read projects/profile-and-support/queries.sql
