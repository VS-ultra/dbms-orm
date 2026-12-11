SELECT u.id, u.username, u.email, u.registered_at
FROM users u
WHERE u.registered_at < TIMESTAMP '2023-01-01'
  AND EXISTS (SELECT 1 FROM orders o WHERE o.user_id = u.id)
ORDER BY u.id;

SELECT COALESCE(SUM(p.price * o.quantity), 0.00) AS total_revenue
FROM orders o
JOIN products p ON p.id = o.product_id
WHERE o.order_date >= TIMESTAMP '2023-01-01'
  AND o.order_date <  TIMESTAMP '2024-01-01';

SELECT p.id, p.name, SUM(o.quantity) AS units_sold
FROM orders o
JOIN products p ON p.id = o.product_id
GROUP BY p.id, p.name
ORDER BY units_sold DESC, p.id
LIMIT 3;
