CREATE TABLE groups_table (
    group_id int PRIMARY KEY,
    group_name varchar(50)
);

CREATE TABLE students (
    student_id int PRIMARY KEY,
    full_name varchar(100),
    age int,
    group_id int,
    FOREIGN KEY (group_id) REFERENCES groups_table (group_id)
);

CREATE TABLE subjects (
    subject_id int PRIMARY KEY,
    subject_name varchar(50)
);

CREATE TABLE grades (
    grade_id int PRIMARY KEY,
    student_id int NOT NULL,
    subject_id int NOT NULL,
    grade int NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students (student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects (subject_id)
);

-- fill tables
INSERT INTO groups_table (group_id, group_name)
    VALUES (1, 'Group 1'),
    (2, 'Group 2'),
    (3, 'Group 3');

INSERT INTO students (student_id, full_name, age, group_id)
    VALUES (1, 'Mark Normand', 20, 1),
    (2, 'Jon Snow', 19, 1),
    (3, 'Ted Mosby', 21, 2),
    (4, 'John Doe', 20, 2),
    (5, 'Luke Skywalker', 19, 3);

INSERT INTO subjects (subject_id, subject_name)
    VALUES (1, 'Java'),
    (2, 'SQL'),
    (3, 'Cyber Security'),
    (4, 'System design'),
    (5, 'NeoVim');

INSERT INTO grades (grade_id, student_id, subject_id, grade)
    VALUES (1, 1, 1, 5),
    (2, 1, 2, 4),
    (3, 1, 3, 5),
    (4, 2, 1, 4),
    (5, 2, 3, 5),
    (6, 2, 5, 5),
    (7, 3, 2, 3),
    (8, 3, 3, 4),
    (9, 3, 4, 5),
    (10, 4, 1, 5),
    (11, 4, 2, 5),
    (12, 4, 3, 4),
    (13, 5, 3, 5),
    (14, 5, 4, 4),
    (15, 5, 5, 5),
    (16, 1, 4, 5),
    (17, 1, 5, 5);

--
-- count students
SELECT
    COUNT(*)
FROM
    students;

--
-- student avg age
SELECT
    AVG(age)
FROM
    students;

--
-- min and max age
SELECT
    min(age) AS min_age,
    max(age) AS max_age
FROM
    students;

--
-- count grades
SELECT
    COUNT(*)
FROM
    grades;

--
-- count students by group
SELECT
    g.group_name,
    COUNT(s.student_id) AS student_count
FROM
    groups_table g
    LEFT JOIN students s ON g.group_id = s.group_id
GROUP BY
    g.group_id,
    g.group_name
ORDER BY
    g.group_name;

--
-- avg age by group
SELECT
    g.group_name,
    ROUND(AVG(age), 2) AS avg_age
FROM
    students s
    LEFT JOIN groups_table g ON g.group_id = s.group_id
GROUP BY
    g.group_name
HAVING
    COUNT(student_id) > 1;

--
-- avg grade by subject
SELECT
    s.student_id,
    s.full_name,
    sbj.subject_id,
    sbj.subject_name,
    ROUND(AVG(g.grade), 2) AS avg_grade
FROM
    grades g
    LEFT JOIN students s ON s.student_id = g.student_id
    LEFT JOIN subjects sbj ON sbj.subject_id = g.subject_id
GROUP BY
    s.student_id,
    s.full_name,
    sbj.subject_id,
    sbj.subject_name;

--
-- count students with grades for all subjects
SELECT
    COUNT(s.student_id)
FROM (
    SELECT
        s.student_id
    FROM
        students s
    LEFT JOIN grades g ON g.student_id = s.student_id
GROUP BY
    s.student_id,
    s.full_name
HAVING
    COUNT(g.subject_id) = (
        SELECT
            COUNT(*)
        FROM
            subjects)) s;

--
-- groups with more then 1 students
SELECT
    g.group_id,
    g.group_name,
    COUNT(s.student_id) AS student_count
FROM
    groups_table g
    LEFT JOIN students s ON s.group_id = g.group_id
GROUP BY
    g.group_id,
    g.group_name
HAVING
    COUNT(s.student_id) > 1
ORDER BY
    g.group_id;

--
-- subjects with avg grade > 8
SELECT
    s.subject_id,
    s.subject_name,
    ROUND(AVG(g.grade), 2) AS avg_grade
FROM
    subjects s
    LEFT JOIN grades g ON s.subject_id = g.subject_id
GROUP BY
    s.subject_id,
    s.subject_name
HAVING
    AVG(g.grade) > 8
ORDER BY
    s.subject_id;

--
-- students with avg grade > 8.5
SELECT
    s.student_id,
    s.full_name,
    ROUND(AVG(g.grade), 2) AS avg_grade
FROM
    students s
    LEFT JOIN grades g ON g.student_id = s.student_id
GROUP BY
    s.student_id,
    s.full_name
HAVING
    AVG(g.grade) > 8.5
ORDER BY
    s.student_id;

