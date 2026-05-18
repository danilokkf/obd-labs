# Лабораторна робота №5
Тема: Нормалізація бази даних

Студент: Музиченко Данило Олександрович  
Група: ІО-43

## Мета роботи
Проаналізувати початкову структуру бази даних інтернет-магазину комп’ютерної техніки, перевірити її відповідність нормальним формам та підготувати нормалізовану схему з винесенням повторюваних довідникових значень у окремі таблиці.

## Початкова структура бази даних
Початкова схема з ЛР2 містить таблиці `customers`, `addresses`, `categories`, `products`, `orders`, `order_items`, `payments` і `deliveries`. У цій структурі вже розділені основні сутності: клієнти, адреси, категорії, товари, замовлення, позиції замовлень, оплати та доставки.

Більшість таблиць побудована охайно: для них визначені первинні ключі, зовнішні ключі та базові обмеження цілісності. Це означає, що початкова схема вже наближена до нормалізованого стану і не містить грубих порушень.

## Аналіз надлишковості та можливих аномалій
Основна потенційна надлишковість у початковій схемі пов’язана не з головними сутностями, а з повторюваними текстовими доменними значеннями. У таблиці `orders` статус замовлення зберігається як текст. Аналогічно в таблиці `payments` текстом зберігаються спосіб оплати та статус оплати, а в таблиці `deliveries` - спосіб доставки та статус доставки.

Такий підхід зручний для початкового етапу, але він може призводити до аномалій оновлення. Наприклад, однаковий статус може бути записаний у різних рядках по-різному, а зміна назви довідникового значення вимагатиме оновлення багатьох записів. Тому реалістичним покращенням є винесення цих значень у окремі довідникові таблиці.

## Функціональні залежності
Для основних таблиць можна виділити такі функціональні залежності:

`customers`:  
`customer_id -> first_name, last_name, email, phone, registered_at`

`addresses`:  
`address_id -> customer_id, country, city, street, building, apartment, postal_code`

`categories`:  
`category_id -> name, description`

`products`:  
`product_id -> category_id, name, description, price, stock_quantity, is_active`

`orders`:  
`order_id -> customer_id, status, order_date, total_amount`  
у нормалізованій схемі:  
`order_id -> customer_id, order_status_id, order_date, total_amount`

`order_items`:  
`order_item_id -> order_id, product_id, quantity, unit_price`

`payments`:  
`payment_id -> order_id, payment_method, payment_date, amount, status`  
у нормалізованій схемі:  
`payment_id -> order_id, payment_method_id, payment_status_id, payment_date, amount`

`deliveries`:  
`delivery_id -> order_id, address_id, delivery_method, shipped_at, delivered_at, status`  
у нормалізованій схемі:  
`delivery_id -> order_id, address_id, delivery_method_id, delivery_status_id, shipped_at, delivered_at`

## Перевірка першої нормальної форми
Початкова схема відповідає першій нормальній формі. У всіх таблицях атрибути атомарні, а повторюваних груп у межах одного рядка немає. Адреси, товари, оплати та доставки зберігаються окремими записами, а не списками в одному полі.

## Перевірка другої нормальної форми
Більшість таблиць має прості первинні ключі, тому проблема часткових залежностей для них не виникає. Таблиця `order_items` також не порушує 2НФ, оскільки використовує окремий сурогатний первинний ключ `order_item_id`. Через це неключові атрибути не залежать від частини складеного ключа.

## Перевірка третьої нормальної форми
Основні сутності загалом відповідають третій нормальній формі, оскільки в них немає явних транзитивних залежностей між неключовими атрибутами. Основне місце для покращення - повторювані доменні значення статусів і методів.

Статуси замовлень, статуси оплат, способи оплат, статуси доставок і способи доставок є окремими довідниковими сутностями. Їх винесення в таблиці `order_statuses`, `payment_statuses`, `payment_methods`, `delivery_statuses` і `delivery_methods` зменшує дублювання та спрощує подальшу підтримку схеми.

## Запропоновані зміни структури
Для нормалізації запропоновано такі зміни:

1. Створити таблицю `order_statuses` і зберігати в `orders` зовнішній ключ `order_status_id`.
2. Створити таблицю `payment_statuses` і зберігати в `payments` зовнішній ключ `payment_status_id`.
3. Створити таблицю `payment_methods` і зберігати в `payments` зовнішній ключ `payment_method_id`.
4. Створити таблицю `delivery_statuses` і зберігати в `deliveries` зовнішній ключ `delivery_status_id`.
5. Створити таблицю `delivery_methods` і зберігати в `deliveries` зовнішній ключ `delivery_method_id`.

Початковий дизайн змінених таблиць:

- `orders(order_id, customer_id, status, order_date, total_amount)`
- `payments(payment_id, order_id, payment_method, payment_date, amount, status)`
- `deliveries(delivery_id, order_id, address_id, delivery_method, shipped_at, delivered_at, status)`

Оновлений дизайн змінених таблиць:

- `orders(order_id, customer_id, order_status_id, order_date, total_amount)`
- `payments(payment_id, order_id, payment_method_id, payment_status_id, payment_date, amount)`
- `deliveries(delivery_id, order_id, address_id, delivery_method_id, delivery_status_id, shipped_at, delivered_at)`

Приклади `ALTER TABLE` для переходу до нової структури:

```sql
ALTER TABLE orders
    ADD COLUMN order_status_id BIGINT,
    ADD CONSTRAINT fk_orders_status
        FOREIGN KEY (order_status_id) REFERENCES order_statuses(order_status_id);

ALTER TABLE payments
    ADD COLUMN payment_method_id BIGINT,
    ADD COLUMN payment_status_id BIGINT,
    ADD CONSTRAINT fk_payments_method
        FOREIGN KEY (payment_method_id) REFERENCES payment_methods(payment_method_id),
    ADD CONSTRAINT fk_payments_status
        FOREIGN KEY (payment_status_id) REFERENCES payment_statuses(payment_status_id);

ALTER TABLE deliveries
    ADD COLUMN delivery_method_id BIGINT,
    ADD COLUMN delivery_status_id BIGINT,
    ADD CONSTRAINT fk_deliveries_method
        FOREIGN KEY (delivery_method_id) REFERENCES delivery_methods(delivery_method_id),
    ADD CONSTRAINT fk_deliveries_status
        FOREIGN KEY (delivery_status_id) REFERENCES delivery_statuses(delivery_status_id);
```

## Оновлена ER-діаграма
![Оновлена ER-діаграма нормалізованої схеми](erd/normalized_computer_store_orders.png)

Оновлена ER-діаграма відображає початкові основні таблиці та нові довідникові таблиці для статусів і методів. Це дає змогу наочно показати, що текстові доменні значення замінені зовнішніми ключами.

## SQL-скрипти нормалізованої схеми
Для нормалізованої структури підготовлені такі файли:

- [01_normalized_schema.sql](sql/01_normalized_schema.sql) - створення повної нормалізованої схеми.
- [02_normalized_seed.sql](sql/02_normalized_seed.sql) - заповнення довідникових і основних таблиць тестовими даними.
- [03_normalized_check.sql](sql/03_normalized_check.sql) - перевірка зв’язків і даних у нормалізованій схемі.

## Перевірка нормалізованої структури
Перевірка виконується за допомогою `SELECT`-запитів до замовлень, оплат, доставок, товарів і позицій замовлень. Окремо виконується підрахунок кількості записів у всіх таблицях, щоб переконатися в правильності завантаження довідників і основних сутностей.

## Скріншоти виконання
![Створення нормалізованої структури](screenshots/normalized_schema_execution.png)

![Заповнення нормалізованої структури](screenshots/normalized_seed_execution.png)

![Перевірка нормалізованої структури](screenshots/normalized_check_queries.png)

## Висновок
У роботі проаналізовано початкову схему бази даних та визначено, що більшість її таблиць уже відповідає 1НФ і 2НФ. Основні зміни для досягнення більш охайної 3НФ пов’язані з винесенням повторюваних довідникових значень статусів і методів у окремі таблиці. Підготовлена нормалізована схема зменшує дублювання даних і спрощує підтримку бази даних.
