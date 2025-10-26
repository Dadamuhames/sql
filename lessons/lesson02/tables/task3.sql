CREATE TABLE categories (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL
);

CREATE TABLE products (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    price numeric(10, 2) NOT NULL CHECK (price > 0),
    category_id bigint NOT NULL,
    CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE RESTRICT
);

