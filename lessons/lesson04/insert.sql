INSERT INTO departments (name, location)
    VALUES ('Отдел продаж', 'Москва'),
    ('IT-отдел', 'Санкт-Петербург'),
    ('Бухгалтерия', 'Казань'),
    ('HR', 'Москва');

INSERT INTO employees (name, last_name, position, salary, department_id, manager_id)
    VALUES ('Иван', 'Иванов', 'Директор по продажам', 250000.00, 1, NULL),
    ('Анна', 'Петрова', 'Технический директор', 300000.00, 2, NULL),
    ('Дмитрий', 'Сидоров', 'Главный бухгалтер', 200000.00, 3, NULL),
    ('Мария', 'Козлова', 'HR-менеджер', 180000.00, 4, NULL),
    ('Алексей', 'Смирнов', 'Менеджер по продажам', 120000.00, 1, 1),
    ('Ольга', 'Васильева', 'Ведущий разработчик', 220000.00, 2, 2),
    ('Сергей', 'Михайлов', 'Бухгалтер', 90000.00, 3, 3),
    ('Екатерина', 'Новикова', 'HR-специалист', 85000.00, 4, 4),
    ('Павел', 'Фёдоров', 'Менеджер по продажам', 115000.00, 1, 1),
    ('Дарья', 'Лебедева', 'Стажёр-разработчик', 60000.00, 2, 2);

INSERT INTO customers (name, city)
    VALUES ('ООО "Ромашка"', 'Москва'),
    ('ИП Петров', 'Санкт-Петербург'),
    ('ЗАО "Север"', 'Казань'),
    ('ООО "ТехноПлюс"', 'Новосибирск'),
    ('Частное лицо Иванов', 'Москва');

INSERT INTO products (name, price)
    VALUES ('Ноутбук Lenovo ThinkPad', 85000.00),
    ('Монитор 27" Dell', 25000.00),
    ('Клавиатура механическая', 7500.00),
    ('Мышь беспроводная Logitech', 3500.00),
    ('Внешний SSD 1TB', 12000.00),
    ('Программное обеспечение 1С', 45000.00);

INSERT INTO orders (order_date, amount, employee_id, customer_id)
    VALUES ('2025-01-15', 187000.00, 5, 1),
    ('2025-01-20', 28500.00, 9, 2),
    ('2025-02-03', 132000.00, 5, 3),
    ('2025-02-10', 49000.00, 9, 4),
    ('2025-02-18', 85000.00, 5, 5),
    ('2025-03-01', 57500.00, 9, 1);

INSERT INTO order_items (order_id, product_id, quantity)
    VALUES (1, 1, 1),
    (1, 2, 2),
    (1, 3, 1),
    (2, 4, 3),
    (2, 5, 1),
    (3, 1, 1),
    (3, 6, 2),
    (4, 2, 1),
    (4, 6, 1),
    (5, 1, 1),
    (6, 3, 2),
    (6, 4, 1),
    (6, 5, 1);

INSERT INTO departments (name, location)
    VALUES ('Отдел Java', 'Москва');

INSERT INTO orders (order_date, amount, employee_id, customer_id)
    VALUES ('2025-01-15', 187000.00, NULL, NULL);

INSERT INTO products (name, price)
    VALUES ('Ноутбук MacBook pro', 85000.00);

INSERT INTO customers (name, city)
    VALUES ('No orders', 'Москва');

INSERT INTO employees (name, last_name, position, salary, department_id, manager_id)
    VALUES ('Иван', 'Иванов', 'hight paid non manager', 500000.00, 1, 1);

