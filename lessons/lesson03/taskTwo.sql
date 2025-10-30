CREATE TABLE students (
    student_id serial PRIMARY KEY,
    first_name varchar(50) NOT NULL,
    last_name varchar(50) NOT NULL,
    birth_date date NOT NULL,
    email varchar(100) UNIQUE,
    group_id int NOT NULL
);

-- fill the table
INSERT INTO students (first_name, last_name, birth_date, email, group_id)
    VALUES ('Ted', 'Mosby', '2024-01-01', 'tedmosby@gmail.com', 1),
    ('Jon', 'Snow', '1290-01-01', 'jonsnow@thewall.com', 2),
    ('Mike', 'Ross', '1989-03-29', 'rossmike@harvard.com', 2),
    ('Jon', 'Snow', '1200-02-03', 'jonsnowfake@gmail.com', 3),
    ('Mike', 'Ross', '2001-09-11', 'rossmikefake@gmail.com', 1);

-- find dupes
SELECT
    *
FROM
    students
WHERE (first_name, last_name) IN (
    SELECT
        first_name,
        last_name
    FROM
        students
    GROUP BY
        first_name,
        last_name
    HAVING
        COUNT(*) > 1);

-- remove dupes
DELETE FROM students
WHERE student_id NOT IN (
        SELECT
            MIN(student_id)
        FROM
            students
        GROUP BY
            first_name,
            last_name);

