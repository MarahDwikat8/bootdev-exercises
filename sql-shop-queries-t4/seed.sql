-- Sample data for the shop schema.
-- A few rows are there on purpose to test edge cases:
--   * customer 7 (Khaled) has no orders            -> LEFT JOIN / NOT EXISTS
--   * customer 8 (Rana) has only a cancelled order -> filtering by status
--   * category 5 (Toys) has no products            -> LEFT JOIN with zero counts
--   * product 12 (Plant Pot) was never ordered     -> LEFT JOIN / NOT IN
--   * order 2 bought the keyboard at an old price  -> unit_price_cents vs price_cents

PRAGMA foreign_keys = ON;

INSERT INTO customers (id, name, email, city, country_code, created_at) VALUES
  (1, 'Ahmad Saleh',  'ahmad@example.com',  'Nablus',    'PS', '2026-01-05'),
  (2, 'Lina Haddad',  'lina@example.com',   'Ramallah',  'PS', '2026-01-18'),
  (3, 'Omar Khalil',  'omar@example.com',   'Jenin',     'PS', '2026-02-02'),
  (4, 'Sara Nasser',  'sara@example.com',   'Amman',     'JO', '2026-02-20'),
  (5, 'Yousef Odeh',  'yousef@example.com', 'Hebron',    'PS', '2026-03-11'),
  (6, 'Maya Aziz',    'maya@example.com',   'Dubai',     'AE', '2026-04-01'),
  (7, 'Khaled Musa',  'khaled@example.com', 'Bethlehem', 'PS', '2026-05-15'),
  (8, 'Rana Jaber',   'rana@example.com',   'Amman',     'JO', '2026-06-03');

INSERT INTO categories (id, name) VALUES
  (1, 'Electronics'),
  (2, 'Books'),
  (3, 'Clothing'),
  (4, 'Home'),
  (5, 'Toys');

INSERT INTO products (id, name, category_id, price_cents, stock) VALUES
  (1,  'Wireless Mouse',              1,  2500,  40),
  (2,  'Mechanical Keyboard',         1,  8900,  15),
  (3,  'USB-C Charger',               1,  3200,  60),
  (4,  'Noise-Cancelling Headphones', 1, 19900,   8),
  (5,  'Clean Code',                  2,  3500,  25),
  (6,  'The Pragmatic Programmer',    2,  4200,  20),
  (7,  'SQL Pocket Guide',            2,  1800,  30),
  (8,  'Cotton T-Shirt',              3,  1500, 100),
  (9,  'Hoodie',                      3,  4500,  35),
  (10, 'Coffee Mug',                  4,  1200,  80),
  (11, 'Desk Lamp',                   4,  5500,  12),
  (12, 'Plant Pot',                   4,   900,   0);

INSERT INTO orders (id, customer_id, status, created_at) VALUES
  (1,  1, 'shipped',   '2026-01-10'),
  (2,  2, 'shipped',   '2026-01-25'),
  (3,  1, 'shipped',   '2026-02-08'),
  (4,  3, 'paid',      '2026-02-14'),
  (5,  4, 'shipped',   '2026-03-01'),
  (6,  2, 'cancelled', '2026-03-05'),
  (7,  5, 'shipped',   '2026-03-20'),
  (8,  1, 'paid',      '2026-04-02'),
  (9,  6, 'shipped',   '2026-04-12'),
  (10, 4, 'shipped',   '2026-04-28'),
  (11, 3, 'pending',   '2026-05-06'),
  (12, 2, 'shipped',   '2026-05-19'),
  (13, 6, 'paid',      '2026-06-01'),
  (14, 8, 'cancelled', '2026-06-10'),
  (15, 5, 'pending',   '2026-06-22');

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price_cents) VALUES
  (1,  1,  1, 1,  2500),
  (2,  1,  5, 1,  3500),
  (3,  2,  2, 1,  9500), -- old keyboard price
  (4,  2, 10, 2,  1200),
  (5,  3,  4, 1, 19900),
  (6,  4,  8, 3,  1500),
  (7,  4,  9, 1,  4500),
  (8,  5,  6, 1,  4200),
  (9,  5,  7, 2,  1800),
  (10, 5, 10, 1,  1200),
  (11, 6, 11, 1,  5500),
  (12, 7,  3, 2,  3200),
  (13, 7,  1, 1,  2500),
  (14, 8,  2, 1,  8900),
  (15, 8,  7, 1,  1800),
  (16, 9,  4, 1, 19900),
  (17, 9,  3, 1,  3200),
  (18, 10, 5, 2,  3500),
  (19, 10, 8, 2,  1500),
  (20, 11, 11, 1, 5500),
  (21, 12, 9, 2,  4500),
  (22, 12, 10, 4, 1200),
  (23, 13, 1, 2,  2500),
  (24, 13, 6, 1,  4200),
  (25, 14, 4, 1, 19900),
  (26, 15, 8, 1,  1500);

INSERT INTO reviews (id, product_id, customer_id, rating, comment, created_at) VALUES
  (1,  1, 1, 5, 'Smooth and quiet',          '2026-01-20'),
  (2,  5, 1, 4, 'Changed how I name things', '2026-01-28'),
  (3,  2, 2, 5, 'Great typing feel',         '2026-02-03'),
  (4, 10, 2, 3, NULL,                        '2026-02-05'),
  (5,  4, 1, 5, 'Worth every cent',          '2026-02-20'),
  (6,  6, 4, 4, 'Classic',                   '2026-03-12'),
  (7,  7, 4, 2, 'Too short',                 '2026-03-14'),
  (8,  3, 5, 4, NULL,                        '2026-03-30'),
  (9,  4, 6, 4, 'Good, but pricey',          '2026-04-20'),
  (10, 9, 2, 5, 'Very warm',                 '2026-05-25'),
  (11, 8, 4, 3, NULL,                        '2026-05-02');