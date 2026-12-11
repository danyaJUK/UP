SET search_path = service_center, public;

CREATE INDEX IF NOT EXISTS idx_order_items_order_id
    ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_orders_accepted_date
    ON orders(accepted_date);
CREATE INDEX IF NOT EXISTS idx_orders_status_accepted_date
    ON orders(status, accepted_date);

ANALYZE;
