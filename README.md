# SQL Learning Journal

My notes, corrections, and practice projects while learning SQL through [Boot.dev's Learn SQL course](https://www.boot.dev/courses/learn-sql).

**Progress:** 97/97 lessons completed across 11 chapters, verified on the signed-in dashboard on 21 December 2026. This is the review date, not an inferred course completion date.

**Database:** SQLite. Course completion records exposure and practice; it does not establish independent mastery of every topic.

## Start here

- [What I learned across all 11 chapters](notes/course-review.md)
- [Mistakes and explanations from my SQL questions](notes/mistakes-and-lessons.md)
- [Runnable profile and support reporting project](projects/profile-and-support/README.md)
- [How to document future learning and publish on GitHub](GITHUB-GUIDE.md)
- [Reusable learning entry](templates/learning-entry.md)

## My progress beyond the completion counter

In my questions, I worked on joining users to countries, transactions, and support tickets; calculating sums and counts; and understanding how grouping changes the number of result rows. I also practised filtering successful transactions and retrieving a specific user's profile.

My most useful review areas are choosing the intended output row, explaining `WHERE` versus `HAVING`, preserving unmatched rows with `LEFT JOIN`, and understanding SQLite's permissive grouping behavior.

The subquery alternative was discussed, but my preferred practice solution uses `JOIN` and `GROUP BY`. These examples avoid `COALESCE`, which I have not learned yet.

## Run the practice project

From this folder, with SQLite installed:

```sh
sqlite3 :memory: < projects/profile-and-support/demo.sql
```

The script loads original, fictional data and runs the queries. See the project README for expected results and assumptions.

## Evidence and authorship

This journal was drafted with AI assistance from my visible Boot.dev progress, chapter and lesson menus, and questions in this conversation. The chapter notes are original explanations of the topics listed in the course; they are not a reconstruction of all my historical answers. The practice dataset is original and is not Boot.dev's dataset. I should add my own reflections and independently rewrite the queries as I review.

Sources: [signed-in dashboard](https://www.boot.dev/dashboard), [course syllabus](https://www.boot.dev/courses/learn-sql), and [the supplied SQL Injection lesson](https://www.boot.dev/lessons/4727827f-c2a1-4479-9bec-8f3fccfb5482). Personal progress links may require sign-in. SQL behavior reference: [SQLite SELECT documentation](https://www.sqlite.org/lang_select.html).
