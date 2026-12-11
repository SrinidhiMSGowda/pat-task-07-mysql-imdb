# Task 7: MySQL IMDB database
Doc: https://docs.google.com/document/d/1290hXrs_eT0SqJD0CHk057GR-3rkys-c-XODS34a5HU/edit

Create a database called `IMDB` with tables, primary keys, foreign keys and sample data. The schema must support these relationships:
- A movie has many media items (video or image).
- A movie belongs to many genres (many-to-many).
- A movie has many reviews, and each review belongs to a user.
- An artist has many skills.
- An artist can play several roles in the same film.

Do the work in the MySQL shell in a terminal. Screenshot each command you run, and push the screenshots and SQL to GitHub. Submit the repo URL.

## Run
```bash
mysql -u root -p < schema.sql
mysql -u root -p IMDB < data.sql
```

## Checklist
- [ ] Every relationship in the brief has tables + PK/FK
- [ ] Sample data inserted
- [ ] Screenshots of each command run in the MySQL shell in `screenshots/`
- [ ] Pushed to GitHub, URL submitted on Zen
