-- =========================================
-- PostgreSQL Essentials: Data, Keys, Joins
-- Step 1: Basic Data & Keys
-- =========================================

-- Create Database
CREATE DATABASE essentials_db;


-- Create Departments Table
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);


-- Create Students Table
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    department_id INT REFERENCES departments(department_id),
    admission_date DATE DEFAULT CURRENT_DATE
);


-- Create Courses Table
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    credits INT CHECK (credits > 0)
);


-- Create Enrollments Table
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    enrollment_date DATE DEFAULT CURRENT_DATE,
    UNIQUE (student_id, course_id)
);


-- Insert Departments
INSERT INTO departments (department_name)
VALUES
('Computer Science'),
('Electrical'),
('Civil'),
('Mechanical');


-- Insert Students
INSERT INTO students (
    student_name, email, age, department_id
)
VALUES
('Rahim', 'rahim@gmail.com', 22, 1),
('Karim', 'karim@gmail.com', 23, 1),
('Nila', 'nila@gmail.com', 21, 2),
('Sadia', 'sadia@gmail.com', 24, 3),
('Hasan', 'hasan@gmail.com', 22, 2);


-- Insert Courses
INSERT INTO courses (
    course_name, course_code, credits
)
VALUES
('Database Management', 'DB101', 3),
('Programming Fundamentals', 'CS102', 4),
('Computer Networks', 'CN103', 3),
('Electrical Circuits', 'EC104', 4),
('Data Structures', 'DS105', 3);


-- Insert Enrollments
INSERT INTO enrollments (student_id, course_id)
VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 4),
(3, 5),
(4, 2),
(5, 4);


-- View All Tables
SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;


-- Basic SELECT
SELECT student_name, email
FROM students;


-- WHERE
SELECT * FROM students
WHERE age > 22;


-- ORDER BY
SELECT * FROM students
ORDER BY student_name ASC;


-- UPDATE
UPDATE students
SET age = 23
WHERE student_id = 1;


-- DELETE
DELETE FROM enrollments
WHERE student_id = 5
AND course_id = 4;