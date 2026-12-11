-- A03/A04/A07: каждая команда должна завершиться ошибкой
SET search_path = service_center, public;

-- дубль телефона клиента
INSERT INTO clients (last_name, first_name, phone) VALUES ('Тест','Тест','+7 900 111-22-01');

-- неверный статус заказа
INSERT INTO orders (device_id, employee_id, status) VALUES (1, 1, 'неверный');

-- завершённый заказ без даты завершения
INSERT INTO orders (device_id, employee_id, status) VALUES (1, 1, 'завершён');

-- количество позиции <= 0
INSERT INTO order_items (order_id, service_id, quantity, price_fixed) VALUES (1, 1, 0, 100);
