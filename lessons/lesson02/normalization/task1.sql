CREATE TABLE customers (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    email varchar(255) NOT NULL UNIQUE
);

CREATE TABLE products (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    price numeric(10, 2) NOT NULL CHECK (price > 0)
);

CREATE TABLE orders (
    id serial PRIMARY KEY,
    customer_id bigint NOT NULL,
    product_id bigint NOT NULL,
    total_price numeric(10, 2) NOT NULL CHECK (total_price > 0),
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers (id) ON DELETE RESTRICT,
    CONSTRAINT fk_products FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE RESTRICT
);

