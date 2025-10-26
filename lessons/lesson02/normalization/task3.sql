CREATE TABLE city (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL
);

CREATE TABLE regions (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    city_id bigint NOT NULL,
    CONSTRAINT fk_city FOREIGN KEY (city_id) REFERENCES city (id) ON DELETE RESTRICT
);

CREATE TABLE customers (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    region_id bigint NOT NULL,
    CONSTRAINT fk_regions FOREIGN KEY (region_id) REFERENCES regions (id) ON DELETE RESTRICT
);

