CREATE TABLE faculties (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL
);

CREATE TABLE groups_table (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    faculty_id bigint NOT NULL,
    CONSTRAINT fk_faculty FOREIGN KEY (faculty_id) REFERENCES faculties (id) ON DELETE RESTRICT
);

CREATE TABLE students (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    group_id bigint DEFAULT NULL,
    CONSTRAINT fk_group FOREIGN KEY (group_id) REFERENCES groups_table (id) ON DELETE SET NULL
);

CREATE TABLE teachers (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL
);

CREATE TABLE courses (
    id serial PRIMARY KEY,
    name varchar(255) NOT NULL,
    teacher_id bigint NOT NULL,
    CONSTRAINT fk_teacher FOREIGN KEY (teacher_id) REFERENCES teachers (id) ON DELETE RESTRICT
);

CREATE TABLE student_courses (
    student_id bigint NOT NULL,
    course_id bigint NOT NULL,
    grade integer CHECK (grade BETWEEN 1 AND 5),
    PRIMARY KEY (student_id, course_id),
    CONSTRAINT fk_student FOREIGN KEY (student_id) REFERENCES students (id) ON DELETE CASCADE,
    CONSTRAINT fk_course FOREIGN KEY (course_id) REFERENCES courses (id) ON DELETE CASCADE
);

