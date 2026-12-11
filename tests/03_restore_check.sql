SELECT 'clients'   AS t, COUNT(*) FROM service_center.clients
UNION ALL SELECT 'devices',    COUNT(*) FROM service_center.devices
UNION ALL SELECT 'employees',  COUNT(*) FROM service_center.employees
UNION ALL SELECT 'services',   COUNT(*) FROM service_center.services
UNION ALL SELECT 'orders',     COUNT(*) FROM service_center.orders
UNION ALL SELECT 'order_items',COUNT(*) FROM service_center.order_items;
