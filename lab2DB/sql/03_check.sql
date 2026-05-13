SELECT
    customer_id,
    first_name,
    last_name,
    email,
    phone,
    registered_at
FROM customers
ORDER BY customer_id;

SELECT
    a.address_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    a.country,
    a.city,
    a.street,
    a.building,
    a.apartment,
    a.postal_code
FROM addresses AS a
JOIN customers AS c ON c.customer_id = a.customer_id
ORDER BY a.address_id;

SELECT
    p.product_id,
    p.name AS product_name,
    c.name AS category_name,
    p.price,
    p.stock_quantity,
    p.is_active
FROM products AS p
JOIN categories AS c ON c.category_id = p.category_id
ORDER BY p.product_id;

SELECT
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_date,
    o.status,
    o.total_amount
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

SELECT
    oi.order_item_id,
    oi.order_id,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS line_total
FROM order_items AS oi
JOIN products AS p ON p.product_id = oi.product_id
ORDER BY oi.order_id, oi.order_item_id;

SELECT
    p.payment_id,
    p.order_id,
    p.payment_method,
    p.payment_date,
    p.amount,
    p.status
FROM payments AS p
ORDER BY p.payment_id;

SELECT
    d.delivery_id,
    d.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    d.delivery_method,
    d.shipped_at,
    d.delivered_at,
    d.status,
    a.city,
    a.street,
    a.building
FROM deliveries AS d
JOIN orders AS o ON o.order_id = d.order_id
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN addresses AS a ON a.address_id = d.address_id
ORDER BY d.delivery_id;

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'addresses' AS table_name, COUNT(*) AS row_count FROM addresses
UNION ALL
SELECT 'categories' AS table_name, COUNT(*) AS row_count FROM categories
UNION ALL
SELECT 'products' AS table_name, COUNT(*) AS row_count FROM products
UNION ALL
SELECT 'orders' AS table_name, COUNT(*) AS row_count FROM orders
UNION ALL
SELECT 'order_items' AS table_name, COUNT(*) AS row_count FROM order_items
UNION ALL
SELECT 'payments' AS table_name, COUNT(*) AS row_count FROM payments
UNION ALL
SELECT 'deliveries' AS table_name, COUNT(*) AS row_count FROM deliveries
ORDER BY table_name;
