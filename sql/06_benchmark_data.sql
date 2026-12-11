SET search_path = service_center, public;

-- +2000 клиентов
INSERT INTO clients (last_name, first_name, phone, email)
SELECT 'Клиент' || i, 'Тест' || i,
       '+7 999 ' || lpad(i::text, 3, '0') || '-00-00',
       'client' || i || '@bench.local'
FROM generate_series(1, 2000) AS i;

-- +3000 устройств
INSERT INTO devices (client_id, kind, brand, model, serial_no)
SELECT 21 + (i % 2000),
       (ARRAY['ноутбук','смартфон','планшет','принтер','монитор'])[1 + (i % 5)],
       (ARRAY['HP','Lenovo','Samsung','Xiaomi','Canon','Dell','Apple','Asus','Acer','Huawei'])[1 + (i % 10)],
       'Bench-' || i, 'SN-BENCH-' || i
FROM generate_series(1, 3000) AS i;

-- +10000 заказов
INSERT INTO orders (device_id, employee_id, accepted_date, planned_date, completed_date, status)
SELECT 31 + (i % 3000),
       1 + (i % 5),
       DATE '2025-01-01' + (i % 700),
       CASE WHEN i % 3 = 0 THEN DATE '2025-01-01' + (i % 700) + 7 ELSE NULL END,
       CASE WHEN i % 4 = 0 THEN DATE '2025-01-01' + (i % 700) + 10 ELSE NULL END,
       CASE WHEN i % 4 = 0 THEN 'завершён'
            WHEN i % 5 = 0 THEN 'отменён'
            WHEN i % 3 = 0 THEN 'выполняется'
            ELSE 'принят' END
FROM generate_series(1, 10000) AS i;

-- +20000 позиций
INSERT INTO order_items (order_id, service_id, quantity, price_fixed)
SELECT 51 + (i % 10000),
       1 + (i % 10),
       1 + (i % 3),
       (SELECT price FROM services WHERE service_id = 1 + (i % 10))
FROM generate_series(1, 20000) AS i;

ANALYZE;
