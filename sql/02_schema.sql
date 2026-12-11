CREATE SCHEMA IF NOT EXISTS service_center;
SET search_path = service_center, public;

CREATE TABLE clients (
    client_id     SERIAL PRIMARY KEY,
    last_name     VARCHAR(60)  NOT NULL,
    first_name    VARCHAR(60)  NOT NULL,
    middle_name   VARCHAR(60),
    phone         VARCHAR(20)  NOT NULL UNIQUE,
    email         VARCHAR(120) UNIQUE,
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT chk_clients_phone CHECK (phone ~ '^\+?[0-9 ()\-]{10,20}$')
);

CREATE TABLE devices (
    device_id     SERIAL PRIMARY KEY,
    client_id     INT NOT NULL REFERENCES clients(client_id) ON DELETE CASCADE,
    kind          VARCHAR(40) NOT NULL,
    brand         VARCHAR(60) NOT NULL,
    model         VARCHAR(80) NOT NULL,
    serial_no     VARCHAR(60) NOT NULL UNIQUE,
    CONSTRAINT chk_devices_kind CHECK (kind IN ('ноутбук','смартфон','планшет','принтер','монитор'))
);

CREATE TABLE employees (
    employee_id   SERIAL PRIMARY KEY,
    last_name     VARCHAR(60) NOT NULL,
    first_name    VARCHAR(60) NOT NULL,
    position      VARCHAR(60) NOT NULL DEFAULT 'мастер',
    phone         VARCHAR(20) UNIQUE,
    hired_on      DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT chk_emp_position CHECK (position IN ('мастер','инженер','приёмщик','менеджер'))
);

CREATE TABLE services (
    service_id    SERIAL PRIMARY KEY,
    title         VARCHAR(120) NOT NULL UNIQUE,
    price         NUMERIC(10,2) NOT NULL,
    duration_min  INT NOT NULL DEFAULT 60,
    CONSTRAINT chk_services_price CHECK (price >= 0),
    CONSTRAINT chk_services_dur   CHECK (duration_min > 0)
);

CREATE TABLE orders (
    order_id       SERIAL PRIMARY KEY,
    device_id      INT NOT NULL REFERENCES devices(device_id) ON DELETE RESTRICT,
    employee_id    INT NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    accepted_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    planned_date   DATE,
    completed_date DATE,
    status         VARCHAR(20) NOT NULL DEFAULT 'принят',
    note           TEXT,
    CONSTRAINT chk_orders_status CHECK (status IN ('принят','выполняется','завершён','отменён')),
    CONSTRAINT chk_orders_completed CHECK (
        (status = 'завершён' AND completed_date IS NOT NULL)
        OR (status <> 'завершён' AND completed_date IS NULL)
    ),
    CONSTRAINT chk_orders_dates CHECK (
        planned_date IS NULL OR planned_date >= accepted_date
    )
);

CREATE TABLE order_items (
    item_id     SERIAL PRIMARY KEY,
    order_id    INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    service_id  INT NOT NULL REFERENCES services(service_id) ON DELETE RESTRICT,
    quantity    INT NOT NULL DEFAULT 1,
    price_fixed NUMERIC(10,2) NOT NULL,
    CONSTRAINT chk_items_qty   CHECK (quantity > 0),
    CONSTRAINT chk_items_price CHECK (price_fixed >= 0),
    CONSTRAINT uq_items_order_service UNIQUE (order_id, service_id)
);

CREATE INDEX idx_devices_client ON devices(client_id);
CREATE INDEX idx_orders_device  ON orders(device_id);
