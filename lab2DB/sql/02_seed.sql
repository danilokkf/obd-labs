INSERT INTO customers (customer_id, first_name, last_name, email, phone, registered_at) VALUES
    (1, 'Данило', 'Музиченко', 'danylo.muzychenko@gmail.com', '+380671112233', '2026-03-01 10:15:00'),
    (2, 'Олена', 'Кравченко', 'olena.kravchenko@gmail.com', '+380931234567', '2026-03-05 14:20:00'),
    (3, 'Андрій', 'Шевченко', 'andrii.shevchenko@gmail.com', '+380501234890', '2026-03-10 09:40:00'),
    (4, 'Ірина', 'Бондар', 'iryna.bondar@gmail.com', '+380661112244', '2026-03-15 18:05:00');

INSERT INTO addresses (address_id, customer_id, country, city, street, building, apartment, postal_code) VALUES
    (1, 1, 'Україна', 'Київ', 'вул. Борщагівська', '148', '34', '03056'),
    (2, 1, 'Україна', 'Київ', 'просп. Перемоги', '21', '12', '01135'),
    (3, 2, 'Україна', 'Львів', 'вул. Стрийська', '57', '8', '79026'),
    (4, 3, 'Україна', 'Одеса', 'вул. Канатна', '102', '19', '65012'),
    (5, 4, 'Україна', 'Дніпро', 'просп. Науки', '44', '27', '49005');

INSERT INTO categories (category_id, name, description) VALUES
    (1, 'Ноутбуки', 'Портативні комп’ютери для роботи та навчання'),
    (2, 'Монітори', 'Монітори для офісного та домашнього використання'),
    (3, 'Периферія', 'Клавіатури, миші та інші аксесуари'),
    (4, 'Мережеве обладнання', 'Роутери та інше обладнання для мережі');

INSERT INTO products (product_id, category_id, name, description, price, stock_quantity, is_active) VALUES
    (1, 1, 'Lenovo IdeaPad 5 15', 'Ноутбук з процесором Intel Core i5, 16 ГБ RAM, SSD 512 ГБ', 38999.00, 7, TRUE),
    (2, 2, 'Samsung Odyssey G3 24', 'Ігровий монітор 24 дюйми, Full HD, 144 Гц', 7499.00, 15, TRUE),
    (3, 3, 'Logitech K280e', 'Провідна клавіатура для офісної роботи', 1899.00, 30, TRUE),
    (4, 3, 'Logitech M185', 'Бездротова миша для щоденного використання', 1299.00, 40, TRUE),
    (5, 4, 'TP-Link Archer C64', 'Дводіапазонний Wi-Fi роутер стандарту AC1200', 2499.00, 18, TRUE);

INSERT INTO orders (order_id, customer_id, order_date, status, total_amount) VALUES
    (1, 1, '2026-04-02', 'completed', 40298.00),
    (2, 2, '2026-04-07', 'shipped', 14998.00),
    (3, 3, '2026-04-10', 'processing', 2499.00),
    (4, 4, '2026-04-14', 'confirmed', 3798.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 1, 1, 38999.00),
    (2, 1, 4, 1, 1299.00),
    (3, 2, 2, 2, 7499.00),
    (4, 3, 5, 1, 2499.00),
    (5, 4, 3, 2, 1899.00);

INSERT INTO payments (payment_id, order_id, payment_method, payment_date, amount, status) VALUES
    (1, 1, 'card', '2026-04-02', 40298.00, 'paid'),
    (2, 2, 'bank_transfer', '2026-04-07', 14998.00, 'paid'),
    (3, 3, 'cash_on_delivery', '2026-04-10', 2499.00, 'pending'),
    (4, 4, 'card', '2026-04-14', 3798.00, 'paid');

INSERT INTO deliveries (delivery_id, order_id, address_id, delivery_method, shipped_at, delivered_at, status) VALUES
    (1, 1, 1, 'courier', '2026-04-03', '2026-04-04', 'delivered'),
    (2, 2, 3, 'postal_service', '2026-04-08', NULL, 'in_transit'),
    (3, 3, 4, 'pickup_point', NULL, NULL, 'created'),
    (4, 4, 5, 'courier', '2026-04-15', NULL, 'packed');
