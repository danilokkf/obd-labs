SELECT
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    os.code AS order_status_code,
    os.name AS order_status_name,
    o.order_date,
    o.total_amount
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_statuses AS os ON os.order_status_id = o.order_status_id
ORDER BY o.order_id;

SELECT
    p.payment_id,
    p.order_id,
    pm.code AS payment_method_code,
    pm.name AS payment_method_name,
    ps.code AS payment_status_code,
    ps.name AS payment_status_name,
    p.amount,
    p.payment_date
FROM payments AS p
JOIN payment_methods AS pm ON pm.payment_method_id = p.payment_method_id
JOIN payment_statuses AS ps ON ps.payment_status_id = p.payment_status_id
ORDER BY p.payment_id;

SELECT
    d.delivery_id,
    d.order_id,
    dm.code AS delivery_method_code,
    dm.name AS delivery_method_name,
    ds.code AS delivery_status_code,
    ds.name AS delivery_status_name,
    d.shipped_at,
    d.delivered_at
FROM deliveries AS d
JOIN delivery_methods AS dm ON dm.delivery_method_id = d.delivery_method_id
JOIN delivery_statuses AS ds ON ds.delivery_status_id = d.delivery_status_id
ORDER BY d.delivery_id;

SELECT
    p.product_id,
    p.name AS product_name,
    c.name AS category_name,
    p.price,
    p.stock_quantity
FROM products AS p
JOIN categories AS c ON c.category_id = p.category_id
ORDER BY p.product_id;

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
UNION ALL
SELECT 'order_statuses' AS table_name, COUNT(*) AS row_count FROM order_statuses
UNION ALL
SELECT 'payment_statuses' AS table_name, COUNT(*) AS row_count FROM payment_statuses
UNION ALL
SELECT 'payment_methods' AS table_name, COUNT(*) AS row_count FROM payment_methods
UNION ALL
SELECT 'delivery_statuses' AS table_name, COUNT(*) AS row_count FROM delivery_statuses
UNION ALL
SELECT 'delivery_methods' AS table_name, COUNT(*) AS row_count FROM delivery_methods
ORDER BY table_name;
