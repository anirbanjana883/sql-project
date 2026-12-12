-- ============================================================
-- Sample data
-- ============================================================

INSERT INTO Customers (name, email, city, joined_date) VALUES
('Asha Rao',    'asha.rao@example.com',   'Kolkata',  '2024-01-15'),
('Rohit Sen',   'rohit.sen@example.com',  'Delhi',    '2024-03-02'),
('Meera Nair',  'meera.nair@example.com', 'Chennai',  '2024-05-20'),
('Vikram Shah', 'vikram.shah@example.com','Mumbai',   '2025-02-10');

INSERT INTO Authors (name, country) VALUES
('Robert C. Martin', 'USA'),
('Joshua Bloch',      'USA'),
('Brian Goetz',       'USA'),
('R.K. Narayan',      'India');

INSERT INTO Books (title, author_id, genre, price, stock) VALUES
('Clean Code',                    1, 'Technology', 699.00, 12),
('Effective Java',                2, 'Technology', 799.00, 8),
('Java Concurrency in Practice',  3, 'Technology', 899.00, 5),
('Malgudi Days',                  4, 'Fiction',    299.00, 20),
('The Guide',                     4, 'Fiction',    349.00, 15);

INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2025-06-01', 'SHIPPED'),
(1, '2025-07-12', 'PLACED'),
(2, '2025-06-20', 'SHIPPED'),
(3, '2025-08-05', 'CANCELLED'),
(4, '2025-09-01', 'SHIPPED');

INSERT INTO OrderItems (order_id, book_id, quantity, unit_price) VALUES
(1, 1, 1, 699.00),
(1, 4, 2, 299.00),
(2, 2, 1, 799.00),
(3, 3, 1, 899.00),
(3, 5, 1, 349.00),
(4, 2, 1, 799.00),
(5, 1, 1, 699.00),
(5, 2, 1, 799.00),
(5, 3, 1, 899.00);
