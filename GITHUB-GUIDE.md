# Documenting and sharing my SQL learning

## Recommended repository

Name: `sql-learning-journal`

Description: `My SQL learning notes, debugging lessons, and runnable SQLite reporting projects.`

Use Markdown for explanations and `.sql` files for queries. This folder is ready to become the contents of that repository:

```text
sql-learning-journal/
├── README.md
├── GITHUB-GUIDE.md
├── notes/
│   ├── course-review.md
│   └── mistakes-and-lessons.md
├── projects/
│   └── profile-and-support/
│       ├── README.md
│       ├── schema.sql
│       ├── seed.sql
│       ├── queries.sql
│       └── demo.sql
└── templates/
    └── learning-entry.md
```

## What to add after each study session

Copy the learning-entry template for a meaningful concept or mistake. Describe the problem in my own words, save my attempt, explain the correction, and include expected output. Label assisted work honestly. Try the query again later without help and update the entry when I can explain it independently.

Commit a small, meaningful change when there is something worth recording. Examples:

```text
Explain why GROUP BY changes the number of rows
Add profile query with successful transaction totals
Document zero-ticket users in a LEFT JOIN
```

There is no need to manufacture daily commits or backdate this review. Course completion can be recorded now; historical dates should only be added if known.

## Publish using GitHub's website

1. Read the files and personalize the reflections. Run the sample project and confirm that I can explain its results.
2. Create a GitHub repository named `sql-learning-journal`. Choose Public if I want to share it as a portfolio. Leave automatic README creation off because this folder already contains one.
3. On the empty repository page, use the option to upload existing files. Upload the **contents** of `sql-learning`, preserving the `notes`, `projects`, and `templates` folders. The main README should be at the repository root.
4. Commit with a message such as `Add SQL course review and reporting practice`.
5. Open the repository and verify the README, relative links, and SQL files display correctly. Follow the run command from a downloaded copy if desired.

GitHub's [repository quickstart](https://docs.github.com/en/repositories/creating-and-managing-repositories/quickstart-for-repositories) explains repository creation, visibility, and commits. The exact empty-repository upload controls can vary.

## Optional terminal workflow

Use this in a **separate folder outside an existing repository**. The current Personal Day to Day Stuffs workspace already has a `.git` directory, so do not initialize a nested repository there by accident.

After creating an empty repository on GitHub, copy these files to the separate folder, open a terminal there, and replace `YOUR-USERNAME` below:

```sh
git init -b main
git add README.md GITHUB-GUIDE.md notes projects templates
git commit -m "Add SQL course review and reporting practice"
git remote add origin https://github.com/YOUR-USERNAME/sql-learning-journal.git
git push -u origin main
```

Git must be installed and configured, and pushing requires GitHub authentication. If the remote repository already contains a README or other commits, clone it first and add these files there rather than force-pushing.

## Make it useful as a portfolio

Lead with the runnable project, expected results, and the reasoning behind the queries. Keep the course completion record as context. Later, add an original dataset and reporting questions I choose myself, such as fictional bookstore orders or inventory.

Summarize course concepts in my own words and link to the source. The supplied journal contains original notes and fictional practice data, rather than a copy of the full course or its private lesson content. Keep that approach as it grows.
