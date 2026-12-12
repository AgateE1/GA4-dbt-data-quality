# Setup (about 45 minutes)

## A. BigQuery
1. Go to console.cloud.google.com and create a new project (the free sandbox is enough).
2. Enable the BigQuery API if asked.
3. IAM & Admin > Service accounts > Create service account, name it `dbt-user`.
4. Give it the roles BigQuery Data Editor and BigQuery Job User.
5. Open it > Keys > Add key > JSON. A file downloads.
   Treat it like a password. Never upload it to GitHub.

## B. GitHub
1. Create a new repository, for example `ga4-dbt-data-quality`.
2. Add file > Upload files, and drag in everything from the unzipped folder.
   Keep the folders (models, tests, docs) as they are. Commit.

## C. dbt
1. Sign up for the free Developer plan at getdbt.com.
2. New project > BigQuery. Upload the JSON key.
3. Set Location to `US` (the public data lives there). Test the connection.
4. Connect your GitHub repository.
5. Open Studio (the browser editor). Create a branch.
6. In the command bar run: `dbt build`

## D. What to expect
- Models should build. Some tests may show warnings: that is what you investigate.
- An error (red) means something is broken. Copy the message and ask for help.
- The sandbox deletes tables after 60 days. Running `dbt build` again recreates them.
