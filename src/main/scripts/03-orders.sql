-- Задание 3. Оптимизация поиска заказов пользователя за 2023 год.
--
-- 1. Получите исходный план через EXPLAIN (ANALYZE, BUFFERS) на тестовой
--    базе с реалистичным объёмом данных. Зафиксируйте время и число
--    обращений к буферам.
--
-- EXPLAIN (ANALYZE, BUFFERS)
-- SELECT o.id, o.order_date, p.name AS product_name, p.price, u.username
-- FROM orders o
-- JOIN users u ON o.user_id = u.id
-- JOIN products p ON o.product_id = p.id
-- WHERE u.id = 123
--   AND o.order_date BETWEEN '2023-01-01' AND '2023-12-31';
--
-- 2. Задайте полуоткрытый интервал дат, чтобы включить весь день 31 декабря.
--    Исходный BETWEEN ограничивал выборку началом этого дня. Условие
--    o.user_id = 123 явно задаёт фильтр по таблице orders. PostgreSQL также
--    может вывести этот фильтр из исходного условия u.id = 123 и JOIN.
-- 3. Примените миграцию 002-orders-user-date-index. B-tree индекс
--    orders (user_id, order_date) поддерживает поиск по равенству user_id
--    и по диапазону order_date внутри найденных заказов пользователя.
--    Первичные ключи users.id и products.id поддерживают соединения.
--    Для ручного эксперимента на тестовой базе эквивалентная команда:
--
-- CREATE INDEX idx_orders_user_date ON orders (user_id, order_date);
--
-- 4. После загрузки данных обновите статистику. Сравните план исправленного запроса
--    на одинаковых данных до и после добавления индекса. Проверьте
--    Index Cond, время и обращения к буферам. На маленькой таблице
--    PostgreSQL может выбрать последовательное сканирование.
--
-- ANALYZE orders, users, products;
--
-- Раскомментируйте EXPLAIN ниже сначала до создания индекса, затем после.
-- EXPLAIN (ANALYZE, BUFFERS)
SELECT o.id, o.order_date, p.name AS product_name, p.price, u.username
FROM orders o
JOIN users u ON u.id = o.user_id
JOIN products p ON p.id = o.product_id
WHERE o.user_id = 123
  AND o.order_date >= TIMESTAMP '2023-01-01'
  AND o.order_date <  TIMESTAMP '2024-01-01';
