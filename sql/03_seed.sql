SET search_path = service_center, public;

-- 20 клиентов (другие ФИО и телефоны)
INSERT INTO clients (last_name, first_name, middle_name, phone, email) VALUES
('Жуков','Данила','Владимирович','+7 900 111-22-01','zhukov.dv@example.ru'),
('Соколова','Мария','Игоревна','+7 900 111-22-02','sokolova.mi@example.ru'),
('Петров','Артём','Сергеевич','+7 900 111-22-03','petrov.as@example.ru'),
('Кузнецова','Ольга','Павловна','+7 900 111-22-04','kuznetsova.op@example.ru'),
('Волков','Илья','Андреевич','+7 900 111-22-05','volkov.ia@example.ru'),
('Морозова','Анна','Дмитриевна','+7 900 111-22-06','morozova.ad@example.ru'),
('Лебедев','Максим','Олегович','+7 900 111-22-07','lebedev.mo@example.ru'),
('Новикова','Екатерина','Романовна','+7 900 111-22-08','novikova.er@example.ru'),
('Егоров','Никита','Владимирович','+7 900 111-22-09','egorov.nv@example.ru'),
('Павлова','Дарья','Алексеевна','+7 900 111-22-10','pavlova.da@example.ru'),
('Семёнов','Роман','Ильич','+7 900 111-22-11','semenov.ri@example.ru'),
('Григорьева','Алина','Сергеевна','+7 900 111-22-12','grigoreva.as@example.ru'),
('Титов','Кирилл','Максимович','+7 900 111-22-13','titov.km@example.ru'),
('Белова','Виктория','Андреевна','+7 900 111-22-14','belova.va@example.ru'),
('Орлов','Денис','Петрович','+7 900 111-22-15','orlov.dp@example.ru'),
('Фёдорова','Полина','Игоревна','+7 900 111-22-16','fedorova.pi@example.ru'),
('Комаров','Егор','Александрович','+7 900 111-22-17','komarov.ea@example.ru'),
('Михайлова','Ксения','Владимировна','+7 900 111-22-18','mihaylova.kv@example.ru'),
('Зайцев','Антон','Романович','+7 900 111-22-19','zaytsev.ar@example.ru'),
('Андреева','Софья','Денисовна','+7 900 111-22-20','andreeva.sd@example.ru');

-- 30 устройств
INSERT INTO devices (client_id, kind, brand, model, serial_no)
SELECT ((i-1) % 20) + 1,
       (ARRAY['ноутбук','смартфон','планшет','принтер','монитор'])[1 + (i % 5)],
       (ARRAY['HP','Lenovo','Samsung','Xiaomi','Canon','Dell','Apple','Asus','Acer','Huawei'])[1 + (i % 10)],
       'Model-' || lpad(i::text, 3, '0'),
       'SN-ZH-' || lpad(i::text, 5, '0')
FROM generate_series(1, 30) AS i;

-- 5 сотрудников (другие)
INSERT INTO employees (last_name, first_name, position, phone, hired_on) VALUES
('Жуков','Данила','мастер','+7 900 200-00-01','2024-03-01'),
('Смирнов','Олег','инженер','+7 900 200-00-02','2023-09-15'),
('Крылова','Елена','приёмщик','+7 900 200-00-03','2025-01-10'),
('Данилов','Пётр','мастер','+7 900 200-00-04','2022-06-20'),
('Ильин','Сергей','менеджер','+7 900 200-00-05','2021-11-05');

-- 10 услуг
INSERT INTO services (title, price, duration_min) VALUES
('Диагностика',              500.00,  30),
('Замена экрана смартфона', 4500.00, 120),
('Замена аккумулятора',     1800.00,  60),
('Чистка от пыли',           900.00,  45),
('Переустановка ОС',        1500.00,  90),
('Замена клавиатуры',       2200.00,  75),
('Восстановление данных',   3500.00, 180),
('Ремонт разъёма питания',  2500.00, 100),
('Замена термопасты',        700.00,  40),
('Настройка принтера',      1100.00,  50);

-- 50 заказов
INSERT INTO orders (device_id, employee_id, accepted_date, planned_date, completed_date, status, note)
SELECT ((i-1) % 30) + 1,
       ((i-1) % 5) + 1,
       DATE '2026-01-01' + ((i * 5) % 300),
       CASE WHEN i % 3 = 0 THEN DATE '2026-01-01' + ((i * 5) % 300) + 7 ELSE NULL END,
       CASE WHEN i % 4 = 0 THEN DATE '2026-01-01' + ((i * 5) % 300) + 10 ELSE NULL END,
       CASE
         WHEN i % 4 = 0 THEN 'завершён'
         WHEN i % 5 = 0 THEN 'отменён'
         WHEN i % 3 = 0 THEN 'выполняется'
         ELSE 'принят'
       END,
       'Заказ №' || i
FROM generate_series(1, 50) AS i;

-- 100 позиций
INSERT INTO order_items (order_id, service_id, quantity, price_fixed)
SELECT ((i-1) % 50) + 1,
       ((i-1) % 10) + 1,
       1 + (i % 3),
       s.price
FROM generate_series(1, 100) AS i
JOIN services s ON s.service_id = ((i-1) % 10) + 1;

-- Сброс последовательностей
SELECT setval('clients_client_id_seq',     (SELECT MAX(client_id)   FROM clients));
SELECT setval('devices_device_id_seq',     (SELECT MAX(device_id)   FROM devices));
SELECT setval('employees_employee_id_seq', (SELECT MAX(employee_id) FROM employees));
SELECT setval('services_service_id_seq',   (SELECT MAX(service_id)  FROM services));
SELECT setval('orders_order_id_seq',       (SELECT MAX(order_id)    FROM orders));
SELECT setval('order_items_item_id_seq',   (SELECT MAX(item_id)     FROM order_items));
