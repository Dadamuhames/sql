CREATE TABLE departments (
    id serial PRIMARY KEY,
    name varchar(50) NOT NULL,
    location varchar(50)
);

CREATE TABLE employees (
    id serial PRIMARY KEY,
    name varchar(50) NOT NULL,
    last_name varchar(50) NOT NULL,
    position varchar(50),
    salary numeric(10, 2),
    department_id integer REFERENCES departments (id) ON DELETE SET NULL,
    manager_id integer REFERENCES employees (id) ON DELETE SET NULL
);

CREATE TABLE customers (
    id serial PRIMARY KEY,
    name varchar(100) NOT NULL,
    city varchar(50)
);

CREATE TABLE orders (
    id serial PRIMARY KEY,
    order_date date NOT NULL,
    amount numeric(10, 2),
    employee_id integer REFERENCES employees (id) ON DELETE SET NULL,
    customer_id integer REFERENCES customers (id) ON DELETE SET NULL
);

CREATE TABLE products (
    id serial PRIMARY KEY,
    name varchar(100) NOT NULL,
    price numeric(10, 2)
);

CREATE TABLE order_items (
    id serial PRIMARY KEY,
    order_id integer REFERENCES orders (id) ON DELETE CASCADE,
    product_id integer REFERENCES products (id) ON DELETE SET NULL,
    quantity integer NOT NULL
);

