-- ============================================================
-- Trigger: automatically reduce stock when an order item is
-- inserted, and block the insert if stock is insufficient.
-- ============================================================

DROP TRIGGER IF EXISTS trg_reduce_stock;

CREATE TRIGGER trg_reduce_stock
BEFORE INSERT ON OrderItems
FOR EACH ROW
WHEN (SELECT stock FROM Books WHERE book_id = NEW.book_id) < NEW.quantity
BEGIN
    SELECT RAISE(ABORT, 'Insufficient stock for this book');
END;

DROP TRIGGER IF EXISTS trg_after_order_item;

CREATE TRIGGER trg_after_order_item
AFTER INSERT ON OrderItems
FOR EACH ROW
BEGIN
    UPDATE Books
    SET stock = stock - NEW.quantity
    WHERE book_id = NEW.book_id;
END;

-- Demo: this should succeed (book_id 4 "Malgudi Days" has 20 - 2 already sold = 18 left)
-- INSERT INTO OrderItems (order_id, book_id, quantity, unit_price) VALUES (2, 4, 1, 299.00);

-- Demo: this should fail with "Insufficient stock for this book"
-- INSERT INTO OrderItems (order_id, book_id, quantity, unit_price) VALUES (2, 3, 999, 899.00);
