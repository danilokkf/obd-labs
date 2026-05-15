-- SELECT-запити

SELECT
    customer_id,
    first_name,
    last_name,
    email,
    phone
FROM customers
ORDER BY customer_id;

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
WHERE oi.order_id = 1
ORDER BY oi.order_item_id;

-- INSERT-запити

INSERT INTO customers (customer_id, first_name, last_name, email, phone, registered_at)
VALUES (1001, 'Тестовий', 'Користувач', 'test.customer1001@gmail.com', '+380990001001', '2026-05-19 10:00:00');

INSERT INTO addresses (address_id, customer_id, country, city, street, building, apartment, postal_code)
VALUES (1001, 1001, 'Україна', 'Київ', 'вул. Академіка Янгеля', '10', '25', '03056');

INSERT INTO orders (order_id, customer_id, order_date, status, total_amount)
VALUES (1001, 1001, '2026-05-19', 'new', 2499.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price)
VALUES (1001, 1001, 5, 1, 2499.00);

INSERT INTO payments (payment_id, order_id, payment_method, payment_date, amount, status)
VALUES (1001, 1001, 'card', '2026-05-19', 2499.00, 'pending');

INSERT INTO deliveries (delivery_id, order_id, address_id, delivery_method, shipped_at, delivered_at, status)
VALUES (1001, 1001, 1001, 'courier', NULL, NULL, 'created');

-- Перевірка після INSERT

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    a.city,
    a.street
FROM customers AS c
JOIN addresses AS a ON a.customer_id = c.customer_id
WHERE c.customer_id = 1001;

SELECT
    o.order_id,
    o.status,
    o.total_amount,
    p.payment_method,
    p.status AS payment_status,
    d.delivery_method,
    d.status AS delivery_status
FROM orders AS o
JOIN payments AS p ON p.order_id = o.order_id
JOIN deliveries AS d ON d.order_id = o.order_id
WHERE o.order_id = 1001;

SELECT
    oi.order_item_id,
    oi.order_id,
    pr.name AS product_name,
    oi.quantity,
    oi.unit_price
FROM order_items AS oi
JOIN products AS pr ON pr.product_id = oi.product_id
WHERE oi.order_id = 1001;

-- UPDATE-запити

UPDATE orders
SET status = 'confirmed'
WHERE order_id = 1001;

UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE product_id = 5;

UPDATE deliveries
SET status = 'packed',
    shipped_at = '2026-05-20'
WHERE delivery_id = 1001;

-- Перевірка після UPDATE

SELECT
    order_id,
    status,
    total_amount
FROM orders
WHERE order_id = 1001;

SELECT
    product_id,
    name,
    stock_quantity
FROM products
WHERE product_id = 5;

UPDATE products
SET stock_quantity = stock_quantity + 1
WHERE product_id = 5;

SELECT
    product_id,
    name,
    stock_quantity
FROM products
WHERE product_id = 5;

SELECT
    delivery_id,
    order_id,
    status,
    shipped_at
FROM deliveries
WHERE delivery_id = 1001;

-- DELETE-запити

DELETE FROM deliveries
WHERE delivery_id = 1001;

DELETE FROM payments
WHERE payment_id = 1001;

DELETE FROM order_items
WHERE order_item_id = 1001;

DELETE FROM orders
WHERE order_id = 1001;

DELETE FROM addresses
WHERE address_id = 1001;

DELETE FROM customers
WHERE customer_id = 1001;

-- Перевірка після DELETE

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE customer_id = 1001;

SELECT
    address_id,
    customer_id
FROM addresses
WHERE address_id = 1001;

SELECT
    order_id,
    customer_id
FROM orders
WHERE order_id = 1001;

SELECT
    order_item_id,
    order_id
FROM order_items
WHERE order_id = 1001;

SELECT
    payment_id,
    order_id
FROM payments
WHERE order_id = 1001;

SELECT
    delivery_id,
    order_id
FROM deliveries
WHERE order_id = 1001;
