-- =========================================
-- Database Normalization, Anomalies & Postgres
-- Step 2: Database Normalization
-- =========================================


-- 1. UNF (Unnormalized Form)

CREATE TABLE students_unf (
    student_id INT,
    student_name VARCHAR(100),
    department_name VARCHAR(100),
    course_names VARCHAR(200)
);

INSERT INTO students_unf
VALUES
(1, 'Rahim', 'Computer Science', 'Database, Programming'),
(2, 'Karim', 'Computer Science', 'Database, Networking'),
(3, 'Nila', 'Electrical', 'Circuit, Electronics');

SELECT * FROM students_unf;


-- 2. 1NF (First Normal Form)

CREATE TABLE students_1nf (
    student_id INT,
    student_name VARCHAR(100),
    department_name VARCHAR(100),
    course_name VARCHAR(100)
);

INSERT INTO students_1nf
VALUES
(1, 'Rahim', 'Computer Science', 'Database'),
(1, 'Rahim', 'Computer Science', 'Programming'),
(2, 'Karim', 'Computer Science', 'Database'),
(2, 'Karim', 'Computer Science', 'Networking'),
(3, 'Nila', 'Electrical', 'Circuit'),
(3, 'Nila', 'Electrical', 'Electronics');

SELECT * FROM students_1nf;


-- 3. Database Anomalies

-- Insertion Anomaly
-- Update Anomaly
-- Deletion Anomaly

SELECT * FROM students_1nf;


-- 4. 2NF (Second Normal Form)

CREATE TABLE students_2nf (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    department_name VARCHAR(100)
);

CREATE TABLE courses_2nf (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE enrollments_2nf (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
    REFERENCES students_2nf(student_id),

    FOREIGN KEY (course_id)
    REFERENCES courses_2nf(course_id)
);

INSERT INTO students_2nf
VALUES
(1, 'Rahim', 'Computer Science'),
(2, 'Karim', 'Computer Science'),
(3, 'Nila', 'Electrical');

INSERT INTO courses_2nf
VALUES
(101, 'Database'),
(102, 'Programming'),
(103, 'Networking'),
(104, 'Circuit'),
(105, 'Electronics');

INSERT INTO enrollments_2nf
VALUES
(1, 101),
(1, 102),
(2, 101),
(2, 103),
(3, 104),
(3, 105);

SELECT * FROM students_2nf;
SELECT * FROM courses_2nf;
SELECT * FROM enrollments_2nf;

SELECT
    s.student_name,
    c.course_name
FROM enrollments_2nf e
JOIN students_2nf s
ON e.student_id = s.student_id
JOIN courses_2nf c
ON e.course_id = c.course_id;


-- 5. 3NF (Third Normal Form)

CREATE TABLE departments_3nf (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE students_3nf (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    department_id INT REFERENCES departments_3nf(department_id)
);

INSERT INTO departments_3nf
VALUES
(1, 'Computer Science'),
(2, 'Electrical'),
(3, 'Civil');

INSERT INTO students_3nf
VALUES
(1, 'Rahim', 1),
(2, 'Karim', 1),
(3, 'Nila', 2),
(4, 'Sadia', 3);

SELECT * FROM departments_3nf;
SELECT * FROM students_3nf;

SELECT
    s.student_id,
    s.student_name,
    d.department_name
FROM students_3nf s
JOIN departments_3nf d
ON s.department_id = d.department_id;


-- 6. Final Data Verification

SELECT COUNT(*) AS total_students
FROM students_3nf;

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM departments_3nf d
LEFT JOIN students_3nf s
ON d.department_id = s.department_id
GROUP BY d.department_name
ORDER BY d.department_name;

SELECT
    s.student_name,
    d.department_name
FROM students_3nf s
JOIN departments_3nf d
ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';