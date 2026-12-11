SET search_path = service_center, public;

-- D01: создание заказа с позициями в транзакции
BEGIN;
INSERT INTO orders (device_id, employee_id, accepted_date, status)
VALUES (1, 1, CURRENT_DATE, 'принят') RETURNING order_id;
-- предположим, вернулся order_id = 51
INSERT INTO order_items (order_id, service_id, quantity, price_fixed) VALUES
(51, 1, 1, 500.00),
(51, 4, 2, 900.00);
COMMIT;

-- D02: изменение (статус → выполняется)
BEGIN;
UPDATE orders SET status = 'выполняется' WHERE order_id = 51;
COMMIT;

-- D03: удаление тестовой записи
BEGIN;
DELETE FROM order_items WHERE order_id = 51;
DELETE FROM orders WHERE order_id = 51;
COMMIT;

-- D04: отмена изменения (ROLLBACK)
BEGIN;
UPDATE orders SET status = 'отменён' WHERE order_id = 2;
ROLLBACK;  -- изменение не сохранится
