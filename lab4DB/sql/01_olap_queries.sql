-- Агрегаційні запити

SELECT
    status,
    COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC, status;

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    SUM(o.total_amount) AS total_order_amount
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_order_amount DESC;

SELECT
    c.category_id,
    c.name AS category_name,
    AVG(p.price) AS avg_price,
    MIN(p.price) AS min_price,
    MAX(p.price) AS max_price
FROM categories AS c
JOIN products AS p ON p.category_id = c.category_id
GROUP BY c.category_id, c.name
ORDER BY c.category_id;

SELECT
    c.category_id,
    c.name AS category_name,
    COUNT(p.product_id) AS product_count,
    SUM(p.stock_quantity) AS total_stock
FROM categories AS c
JOIN products AS p ON p.category_id = c.category_id
GROUP BY c.category_id, c.name
HAVING SUM(p.stock_quantity) > 20
ORDER BY total_stock DESC;

-- Запити з JOIN

SELECT
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_date,
    o.status,
    o.total_amount
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_id,
    o.status,
    o.total_amount
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
ORDER BY c.customer_id, o.order_id;

SELECT
    p.product_id,
    p.name AS product_name,
    oi.order_item_id,
    oi.order_id,
    oi.quantity
FROM products AS p
FULL JOIN order_items AS oi ON oi.product_id = p.product_id
ORDER BY p.product_id, oi.order_item_id;

-- Запити з підзапитами

SELECT
    product_id,
    name,
    price,
    stock_quantity
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
)
ORDER BY price DESC;

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    (
        SELECT COUNT(*)
        FROM orders AS o
        WHERE o.customer_id = c.customer_id
    ) AS customer_order_count
FROM customers AS c
ORDER BY c.customer_id;

SELECT
    customer_orders.customer_id,
    customer_orders.customer_name,
    customer_orders.order_count
FROM (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_name,
        COUNT(o.order_id) AS order_count
    FROM customers AS c
    LEFT JOIN orders AS o ON o.customer_id = c.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
) AS customer_orders
WHERE customer_orders.order_count >= 1
ORDER BY customer_orders.order_count DESC, customer_orders.customer_id;

SELECT
    c.category_id,
    c.name AS category_name,
    AVG(p.price) AS avg_price
FROM categories AS c
JOIN products AS p ON p.category_id = c.category_id
GROUP BY c.category_id, c.name
HAVING AVG(p.price) > (
    SELECT AVG(price)
    FROM products
)
ORDER BY avg_price DESC;
