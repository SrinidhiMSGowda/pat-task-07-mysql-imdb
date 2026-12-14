"""Quick offline check of the SQL using SQLite (the real target is MySQL 8).

Translates the few MySQL-only bits, loads schema + data, runs the queries.
Run:  python verify_sqlite.py
"""
import re
import sqlite3
from pathlib import Path

HERE = Path(__file__).parent


def to_sqlite(sql):
    """Strip / translate MySQL-specific syntax."""
    sql = re.sub(r"^\s*(DROP DATABASE|CREATE DATABASE|USE)\b[^;]*;", "", sql, flags=re.M | re.I)
    sql = sql.replace("INT AUTO_INCREMENT PRIMARY KEY", "INTEGER PRIMARY KEY AUTOINCREMENT")
    sql = re.sub(r"\)\s*ENGINE\s*=\s*InnoDB", ")", sql)
    sql = re.sub(r"GROUP_CONCAT\((.+?) ORDER BY [^)]*? SEPARATOR ', '\)", r"GROUP_CONCAT(\1, ', ')", sql)
    return sql


def main():
    """Load and query; print each result set."""
    con = sqlite3.connect(":memory:")
    con.execute("PRAGMA foreign_keys = ON")
    con.executescript(to_sqlite((HERE / "schema.sql").read_text()))
    con.executescript(to_sqlite((HERE / "data.sql").read_text()))
    queries = [q.strip() for q in to_sqlite((HERE / "queries.sql").read_text()).split(";")]
    for query in filter(None, (re.sub(r"^--.*$", "", q, flags=re.M).strip() for q in queries)):
        print("\n" + query.splitlines()[0])
        for row in con.execute(query):
            print("   ", row)
    for bad in ("INSERT INTO media (movie_id, media_type, url) VALUES (1, 'audio', 'x')",
                "INSERT INTO reviews (movie_id, user_id, rating, reviewed_on) VALUES (99, 1, 5, '2025-01-01')"):
        try:
            con.execute(bad)
            print("NOT REJECTED:", bad)
        except sqlite3.IntegrityError as error:
            print("rejected as expected:", error)


if __name__ == "__main__":
    main()
