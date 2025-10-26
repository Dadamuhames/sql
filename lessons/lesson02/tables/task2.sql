CREATE TABLE departments (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL
);

CREATE TABLE employees (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    job_title varchar(255) NOT NULL,
    department_id bigint UNIQUE,
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE SET NULL
);

