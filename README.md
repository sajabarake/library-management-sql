# Library Management System (SQL Project)

A simple relational database for managing a small library, built with SQL (SQLite). The project demonstrates database design, sample data, and meaningful queries.

## Overview

This project models a library using three related tables and answers practical questions such as *who borrowed which book* and *how many books each member borrowed*.

## Database Structure

The database has three tables:

| Table | Description |
|-------|-------------|
| **Books** | Stores book information (id, title, author, availability) |
| **Members** | Stores library members (id, name, email) |
| **Loans** | Records borrowing activity, linking books to members |

The `Loans` table uses **foreign keys** to connect to both `Books` and `Members`, keeping the data consistent.

## Skills Demonstrated

- Designing relational tables with primary and foreign keys
- Inserting sample data
- Filtering results with `WHERE`
- Joining multiple tables with `JOIN`
- Aggregating data with `COUNT` and `GROUP BY`

## Example Queries

1. **Who borrowed which book** — joins all three tables to show member names and book titles.
2. **Available books** — filters the books that are currently available.
3. **Loans per member** — counts how many books each member has borrowed.

## How to Run

1. Open any SQLite environment (for example, [sqliteonline.com](https://sqliteonline.com) or DB Browser for SQLite).
2. Run the statements in `library.sql` from top to bottom.

## Author

**Saja Barake** — Artificial Intelligence Engineering student
