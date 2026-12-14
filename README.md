# Task 7: MySQL IMDB database
Doc: https://docs.google.com/document/d/1290hXrs_eT0SqJD0CHk057GR-3rkys-c-XODS34a5HU/edit

Create a database called `IMDB` with tables, primary keys, foreign keys and sample data. The schema must support these relationships:
- A movie has many media items (video or image).
- A movie belongs to many genres (many-to-many).
- A movie has many reviews, and each review belongs to a user.
- An artist has many skills.
- An artist can play several roles in the same film.

Do the work in the MySQL shell in a terminal. Screenshot each command you run, and push the screenshots and SQL to GitHub. Submit the repo URL.

## Project structure
```
.gitignore
data.sql
queries.sql
schema.sql
verify_sqlite.py
```

## Setup & run
```bash
mysql -u root -p < schema.sql      # creates the IMDB database + tables
mysql -u root -p < data.sql        # sample rows
mysql -u root -p < queries.sql     # one query per relationship
python3 verify_sqlite.py           # optional offline check with SQLite
```

## Notes
- Run the three files from the **MySQL shell** and take a screenshot of each command + output into `screenshots/` (required by the task).
- `movie_artist_roles` uses the key (movie, artist, role), so one artist can hold several roles in the same film (e.g. Rishab Shetty: actor, director and writer of Kantara).
