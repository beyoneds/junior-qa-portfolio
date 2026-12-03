PRAGMA foreign_keys = ON;

CREATE TABLE customers (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE products (
  id INTEGER PRIMARY KEY,
  sku TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  price_cents INTEGER NOT NULL CHECK (price_cents > 0)
);

CREATE TABLE orders (
  id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(id),
  order_date TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('completed', 'cancelled', 'pending')),
  total_cents INTEGER NOT NULL CHECK (total_cents >= 0)
);

CREATE TABLE order_items (
  order_id INTEGER NOT NULL REFERENCES orders(id),
  product_id INTEGER NOT NULL REFERENCES products(id),
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  unit_price_cents INTEGER NOT NULL CHECK (unit_price_cents > 0),
  PRIMARY KEY (order_id, product_id)
);

INSERT INTO customers (id, name) VALUES
  (1, 'Alex'), (2, 'Maya'), (3, 'Sam'), (4, 'Lee');

INSERT INTO products (id, sku, name, price_cents) VALUES
  (10, 'BACKPACK', 'Backpack', 2999),
  (11, 'BIKE-LIGHT', 'Bike Light', 999),
  (12, 'ONESIE', 'Onesie', 799),
  (13, 'JACKET', 'Jacket', 4999);

INSERT INTO orders (id, customer_id, order_date, status, total_cents) VALUES
  (101, 1, '2026-11-01', 'completed', 3998),
  (102, 1, '2026-11-02', 'cancelled', 1598),
  (103, 2, '2026-11-02', 'completed', 4597),
  (104, 2, '2026-11-02', 'completed', 1099),
  (105, 3, '2026-11-03', 'pending', 0),
  (106, 1, '2026-11-03', 'completed', 4999);

INSERT INTO order_items (order_id, product_id, quantity, unit_price_cents) VALUES
  (101, 10, 1, 2999), (101, 11, 1, 999),
  (102, 12, 2, 799),
  (103, 10, 1, 2999), (103, 12, 2, 799),
  (104, 11, 1, 999),
  (106, 13, 1, 4999);
