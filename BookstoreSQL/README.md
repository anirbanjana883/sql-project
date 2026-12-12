# Online Bookstore Database (SQL)

A small relational database project for an online bookstore, built and
tested with SQLite (the SQL is standard enough to port to MySQL/PostgreSQL
with minor syntax tweaks for auto-increment and triggers).

## Concepts demonstrated
- Schema design with primary/foreign keys and `CHECK` constraints
- Indexing for common lookup columns
- Multi-table `JOIN`s across 4-5 tables
- Aggregation with `GROUP BY` / `HAVING`
- Subqueries, including a correlated subquery
- A reusable `VIEW`
- A window function (`RANK() OVER (...)`)
- Triggers that enforce business logic (auto-reduce stock, block
  orders that exceed available stock)

## Files
```
01_schema.sql       Table definitions, constraints, indexes
02_seed_data.sql     Sample customers, authors, books, orders
03_queries.sql       Reporting queries: joins, aggregates, subqueries, view, window fn
04_trigger.sql       Stock-management triggers + demo insert statements
```

## How to run (SQLite)

```bash
sqlite3 bookstore.db < 01_schema.sql
sqlite3 bookstore.db < 02_seed_data.sql
sqlite3 -header -column bookstore.db < 03_queries.sql
sqlite3 bookstore.db < 04_trigger.sql
```

Then try the trigger yourself:
```bash
# Succeeds - stock is reduced automatically
sqlite3 bookstore.db "INSERT INTO OrderItems (order_id, book_id, quantity, unit_price) VALUES (2, 4, 1, 299.00);"

# Fails - not enough stock, trigger raises an error and blocks the insert
sqlite3 bookstore.db "INSERT INTO OrderItems (order_id, book_id, quantity, unit_price) VALUES (2, 3, 999, 899.00);"
```

## Schema overview
- **Customers** — id, name, email, city, joined date
- **Authors** — id, name, country
- **Books** — id, title, author (FK), genre, price, stock
- **Orders** — id, customer (FK), date, status
- **OrderItems** — id, order (FK), book (FK), quantity, unit price

This was verified end-to-end: schema creates cleanly, seed data loads,
every query in `03_queries.sql` returns correct results, and the
trigger correctly updates stock on a valid order and rejects an order
that exceeds available stock.
