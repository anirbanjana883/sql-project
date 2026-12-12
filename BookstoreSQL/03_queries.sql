-- ============================================================
-- Queries demonstrating joins, aggregation, subqueries,
-- views and window functions
-- ============================================================

-- 1. Order detail report: join Orders -> Customers -> OrderItems -> Books
SELECT o.order_id,
       c.name                           AS customer,
       b.title                          AS book,
       oi.quantity,
       oi.unit_price,
       (oi.quantity * oi.unit_price)    AS line_total,
       o.status
FROM Orders o
JOIN Customers  c  ON c.customer_id = o.customer_id
JOIN OrderItems oi ON oi.order_id   = o.order_id
JOIN Books      b  ON b.book_id     = oi.book_id
ORDER BY o.order_id;

-- 2. Total revenue per customer, excluding cancelled orders
SELECT c.customer_id,
       c.name,
       SUM(oi.quantity * oi.unit_price) AS total_spent
FROM Customers c
JOIN Orders     o  ON o.customer_id = c.customer_id
JOIN OrderItems oi ON oi.order_id   = o.order_id
WHERE o.status <> 'CANCELLED'
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

-- 3. HAVING: customers who have spent more than 1000 (excluding cancelled orders)
SELECT c.name, SUM(oi.quantity * oi.unit_price) AS total_spent
FROM Customers c
JOIN Orders     o  ON o.customer_id = c.customer_id
JOIN OrderItems oi ON oi.order_id   = o.order_id
WHERE o.status <> 'CANCELLED'
GROUP BY c.customer_id, c.name
HAVING SUM(oi.quantity * oi.unit_price) > 1000;

-- 4. Subquery: books that have never appeared in any order
SELECT title, price
FROM Books
WHERE book_id NOT IN (SELECT DISTINCT book_id FROM OrderItems);

-- 5. View: a reusable order summary (one row per order with its total value)
DROP VIEW IF EXISTS OrderSummary;
CREATE VIEW OrderSummary AS
SELECT o.order_id,
       c.name  AS customer,
       o.order_date,
       o.status,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM Orders o
JOIN Customers  c  ON c.customer_id = o.customer_id
JOIN OrderItems oi ON oi.order_id   = o.order_id
GROUP BY o.order_id, c.name, o.order_date, o.status;

SELECT * FROM OrderSummary ORDER BY order_total DESC;

-- 6. Window function: rank books by total revenue generated
SELECT b.title,
       SUM(oi.quantity * oi.unit_price) AS revenue,
       RANK() OVER (ORDER BY SUM(oi.quantity * oi.unit_price) DESC) AS revenue_rank
FROM Books b
JOIN OrderItems oi ON oi.book_id = b.book_id
JOIN Orders     o  ON o.order_id = oi.order_id
WHERE o.status <> 'CANCELLED'
GROUP BY b.book_id, b.title;

-- 7. Correlated subquery: each author's best-selling book (by quantity sold)
SELECT a.name AS author,
       b.title,
       (SELECT SUM(oi.quantity) FROM OrderItems oi WHERE oi.book_id = b.book_id) AS qty_sold
FROM Books b
JOIN Authors a ON a.author_id = b.author_id
WHERE b.book_id = (
    SELECT b2.book_id
    FROM Books b2
    LEFT JOIN OrderItems oi2 ON oi2.book_id = b2.book_id
    WHERE b2.author_id = b.author_id
    GROUP BY b2.book_id
    ORDER BY COALESCE(SUM(oi2.quantity), 0) DESC
    LIMIT 1
);
