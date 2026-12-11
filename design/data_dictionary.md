# Словарь данных — сервисный центр (Жуков Д.В.)

## clients
| Поле | Тип | Огр. | Описание |
|---|---|---|---|
| client_id | SERIAL | PK | идентификатор |
| last_name | VARCHAR(60) | NOT NULL | фамилия |
| first_name | VARCHAR(60) | NOT NULL | имя |
| middle_name | VARCHAR(60) |  | отчество |
| phone | VARCHAR(20) | NOT NULL UNIQUE CHECK | телефон |
| email | VARCHAR(120) | UNIQUE | email |
| created_at | TIMESTAMPTZ | NOT NULL DEFAULT now() | дата регистрации |

## devices
| Поле | Тип | Огр. | Описание |
|---|---|---|---|
| device_id | SERIAL | PK | идентификатор |
| client_id | INT | FK→clients, NOT NULL, ON DELETE CASCADE | владелец |
| kind | VARCHAR(40) | NOT NULL CHECK | тип |
| brand | VARCHAR(60) | NOT NULL | производитель |
| model | VARCHAR(80) | NOT NULL | модель |
| serial_no | VARCHAR(60) | NOT NULL UNIQUE | серийный номер |

## employees
| Поле | Тип | Огр. | Описание |
|---|---|---|---|
| employee_id | SERIAL | PK | идентификатор |
| last_name | VARCHAR(60) | NOT NULL | фамилия |
| first_name | VARCHAR(60) | NOT NULL | имя |
| position | VARCHAR(60) | NOT NULL DEFAULT 'мастер' CHECK | должность |
| phone | VARCHAR(20) | UNIQUE | телефон |
| hired_on | DATE | NOT NULL DEFAULT CURRENT_DATE | дата приёма |

## services
| Поле | Тип | Огр. | Описание |
|---|---|---|---|
| service_id | SERIAL | PK | идентификатор |
| title | VARCHAR(120) | NOT NULL UNIQUE | название |
| price | NUMERIC(10,2) | NOT NULL CHECK >= 0 | цена |
| duration_min | INT | NOT NULL CHECK > 0 | длительность, мин |

## orders
| Поле | Тип | Огр. | Описание |
|---|---|---|---|
| order_id | SERIAL | PK | идентификатор |
| device_id | INT | FK→devices, NOT NULL, ON DELETE RESTRICT | устройство |
| employee_id | INT | FK→employees, NOT NULL, ON DELETE RESTRICT | ответственный |
| accepted_date | DATE | NOT NULL DEFAULT CURRENT_DATE | дата приёма |
| planned_date | DATE | CHECK >= accepted_date | плановая дата |
| completed_date | DATE | CHECK (status='завершён' ⇔ NOT NULL) | фактическая дата |
| status | VARCHAR(20) | NOT NULL DEFAULT 'принят' CHECK | статус |
| note | TEXT |  | примечание |

## order_items
| Поле | Тип | Огр. | Описание |
|---|---|---|---|
| item_id | SERIAL | PK | идентификатор |
| order_id | INT | FK→orders, NOT NULL, ON DELETE CASCADE | заказ |
| service_id | INT | FK→services, NOT NULL, ON DELETE RESTRICT | услуга |
| quantity | INT | NOT NULL DEFAULT 1 CHECK > 0 | количество |
| price_fixed | NUMERIC(10,2) | NOT NULL CHECK >= 0 | цена на момент оформления |
