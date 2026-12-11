SET search_path = service_center, public;
EXPLAIN (ANALYZE, BUFFERS) SELECT o.order_id, o.status FROM orders o WHERE o.status='принят' AND o.accepted_date BETWEEN '2025-01-01' AND '2025-03-01';
EXPLAIN (ANALYZE, BUFFERS) SELECT oi.order_id, COUNT(*) FROM order_items oi WHERE oi.order_id BETWEEN 1 AND 100 GROUP BY oi.order_id;
