-- SQL-01 | Завершённые заказы за 2 ноября по убыванию суммы
SELECT id, total_cents
FROM orders
WHERE status = 'completed'
  AND order_date >= '2026-11-02'
  AND order_date < '2026-11-03'
ORDER BY total_cents DESC, id;

-- SQL-02 | Позиции заказа с SKU и суммой строки
SELECT p.sku, oi.quantity, oi.quantity * oi.unit_price_cents AS line_cents
FROM order_items AS oi
JOIN products AS p ON p.id = oi.product_id
WHERE oi.order_id = 101
ORDER BY p.sku;

-- SQL-03 | Клиенты без заказов
SELECT c.id, c.name
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.id
WHERE o.id IS NULL
ORDER BY c.id;

-- SQL-04 | Количество заказов по статусам
SELECT status, COUNT(*) AS orders_count
FROM orders
GROUP BY status
ORDER BY status;

-- SQL-05 | Клиенты с двумя и более завершёнными заказами
SELECT c.name, COUNT(*) AS completed_count
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.id
WHERE o.status = 'completed'
GROUP BY c.id, c.name
HAVING COUNT(*) >= 2
ORDER BY c.id;

-- SQL-06 | Сумма по завершённым заказам за день
SELECT order_date, SUM(total_cents) AS booked_cents
FROM orders
WHERE status = 'completed'
GROUP BY order_date
ORDER BY order_date;

-- SQL-07 | Сверка заголовков заказов с суммой их строк
WITH line_totals AS (
  SELECT order_id, SUM(quantity * unit_price_cents) AS line_cents
  FROM order_items
  GROUP BY order_id
)
SELECT o.id, o.total_cents, COALESCE(lt.line_cents, 0) AS line_cents,
       o.total_cents - COALESCE(lt.line_cents, 0) AS delta_cents
FROM orders AS o
LEFT JOIN line_totals AS lt ON lt.order_id = o.id
WHERE o.total_cents <> COALESCE(lt.line_cents, 0)
ORDER BY o.id;

-- SQL-08 | Заказы без товарных строк
SELECT o.id, o.status
FROM orders AS o
WHERE NOT EXISTS (SELECT 1 FROM order_items AS oi WHERE oi.order_id = o.id)
ORDER BY o.id;

-- SQL-09 | Ранжирование SKU по количеству проданных единиц
WITH sold AS (
  SELECT p.sku,
         SUM(CASE WHEN o.status = 'completed' THEN oi.quantity ELSE 0 END) AS units_sold
  FROM products AS p
  LEFT JOIN order_items AS oi ON oi.product_id = p.id
  LEFT JOIN orders AS o ON o.id = oi.order_id
  GROUP BY p.id, p.sku
)
SELECT sku, units_sold, DENSE_RANK() OVER (ORDER BY units_sold DESC) AS sales_rank
FROM sold
ORDER BY sales_rank, sku;

-- SQL-10 | Последний заказ каждого клиента с разрешением равных дат
WITH ranked AS (
  SELECT customer_id, id, status,
         ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC, id DESC) AS row_num
  FROM orders
)
SELECT customer_id, id, status
FROM ranked
WHERE row_num = 1
ORDER BY customer_id;

-- SQL-11 | Клиенты, которые оформили заказы, но ни один не завершили
SELECT c.id, c.name
FROM customers AS c
WHERE EXISTS (SELECT 1 FROM orders AS o WHERE o.customer_id = c.id)
  AND NOT EXISTS (
    SELECT 1 FROM orders AS o
    WHERE o.customer_id = c.id AND o.status = 'completed'
  )
ORDER BY c.id;

-- SQL-12 | Общая сумма по заголовкам и строкам завершённых заказов
WITH completed AS (
  SELECT id, total_cents
  FROM orders
  WHERE status = 'completed'
)
SELECT (SELECT SUM(total_cents) FROM completed) AS booked_cents,
       (SELECT SUM(oi.quantity * oi.unit_price_cents)
        FROM order_items AS oi
        JOIN completed AS c ON c.id = oi.order_id) AS line_cents;
