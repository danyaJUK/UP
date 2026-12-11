-- Запускается под каждой ролью
SELECT * FROM service_center.clients LIMIT 1;         -- разрешено
INSERT INTO service_center.services (title, price) VALUES ('x', 1);  -- запрещено observer/operator
UPDATE service_center.orders SET note = note WHERE order_id = 1;     -- разрешено operator
DELETE FROM service_center.orders WHERE order_id = 1;                -- запрещено
