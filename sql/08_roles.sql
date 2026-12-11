-- Роли создаются ролью-владельцем с атрибутом CREATEROLE
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'zhukov_operator') THEN
    CREATE ROLE zhukov_operator LOGIN NOINHERIT;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'zhukov_observer') THEN
    CREATE ROLE zhukov_observer LOGIN NOINHERIT;
  END IF;
END$$;

REVOKE ALL ON DATABASE service_center_zhukov FROM PUBLIC;
REVOKE ALL ON SCHEMA service_center FROM PUBLIC;

GRANT CONNECT ON DATABASE service_center_zhukov TO zhukov_operator, zhukov_observer;
GRANT USAGE ON SCHEMA service_center TO zhukov_operator, zhukov_observer;

GRANT SELECT ON ALL TABLES IN SCHEMA service_center TO zhukov_observer;
GRANT SELECT ON ALL TABLES IN SCHEMA service_center TO zhukov_operator;
GRANT INSERT, UPDATE ON orders, order_items TO zhukov_operator;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq, order_items_item_id_seq TO zhukov_operator;
