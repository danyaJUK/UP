SET search_path = service_center, public;

-- Q01: активные заказы за январь 2026
SELECT o.order_id, o.accepted_date, o.status, d.brand, d.model, e.last_name
FROM orders o
JOIN devices d USING (device_id)
JOIN employees e USING (employee_id)
WHERE o.status IN ('принят','выполняется')
  AND o.accepted_date BETWEEN DATE '2026-01-01' AND DATE '2026-01-31'
ORDER BY o.accepted_date;

-- Q02: клиенты с числом устройств > 1
SELECT c.client_id, c.last_name, c.first_name, COUNT(d.device_id) AS devices
FROM clients c LEFT JOIN devices d USING (client_id)
GROUP BY c.client_id HAVING COUNT(d.device_id) > 1
ORDER BY devices DESC;

-- Q03: средняя стоимость позиций по услуге
SELECT s.title, ROUND(AVG(oi.price_fixed), 2) AS avg_price
FROM order_items oi JOIN services s USING (service_id)
GROUP BY s.title ORDER BY avg_price DESC;

-- Q04: суммарная выручка по статусам заказов
SELECT o.status, SUM(oi.quantity * oi.price_fixed) AS revenue
FROM orders o JOIN order_items oi USING (order_id)
GROUP BY o.status ORDER BY revenue DESC;

-- Q05: заказы с детализацией позиций
SELECT o.order_id, d.model, s.title, oi.quantity, oi.price_fixed
FROM orders o
JOIN devices d USING (device_id)
JOIN order_items oi USING (order_id)
JOIN services s USING (service_id)
ORDER BY o.order_id, oi.item_id;

-- Q06: мастера с числом заказов
SELECT e.last_name, e.position, COUNT(o.order_id) AS orders_cnt
FROM employees e LEFT JOIN orders o USING (employee_id)
GROUP BY e.employee_id ORDER BY orders_cnt DESC;

-- Q07: услуги, не входившие ни в один заказ
SELECT s.service_id, s.title
FROM services s LEFT JOIN order_items oi USING (service_id)
WHERE oi.item_id IS NULL;

-- Q08: просроченные заказы (плановая дата < сегодня, не завершён)
SELECT o.order_id, o.planned_date, o.status, d.model
FROM orders o JOIN devices d USING (device_id)
WHERE o.planned_date < CURRENT_DATE AND o.status <> 'завершён';

-- Q09: самый дорогой заказ
SELECT o.order_id, SUM(oi.quantity * oi.price_fixed) AS total
FROM orders o JOIN order_items oi USING (order_id)
GROUP BY o.order_id ORDER BY total DESC LIMIT 1;

-- Q10: заказы за декабрь 2025
SELECT o.order_id, o.accepted_date, e.last_name, d.brand
FROM orders o JOIN employees e USING (employee_id) JOIN devices d USING (device_id)
WHERE o.accepted_date BETWEEN DATE '2025-12-01' AND DATE '2025-12-31';
