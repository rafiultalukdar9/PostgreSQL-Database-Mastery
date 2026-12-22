-- 1. Create a Database
CREATE DATABASE university_db;


-- 2. Create Another Database
CREATE DATABASE school_db;


-- 3. Database Creation with Basic Naming
CREATE DATABASE student_management_db;


-- 4. Delete a Database (Only if needed)
-- DROP DATABASE school_db;


-- 5. Display Current Database
SELECT current_database();


-- 6. Display Current User
SELECT current_user;


-- 7. Check PostgreSQL Version
SELECT version();


-- 1. Create Departments Table
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);


-- 2. Create Students Table
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT,
    department_id INT REFERENCES departments(department_id)
);


-- 3. Create Courses Table
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    credit INT
);


-- 4. Create Enrollments Table
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    enrollment_date DATE DEFAULT CURRENT_DATE
);


-- 5. Insert Data into Departments
INSERT INTO departments (department_name, location)
VALUES
    ('Computer Science', 'Building A'),
    ('Electrical Engineering', 'Building B'),
    ('Business Administration', 'Building C');


-- 6. Insert Data into Students
INSERT INTO students (student_name, email, age, department_id)
VALUES
    ('Rafiul Talukdar', 'rafiul@example.com', 25, 1),
    ('Rahim Ahmed', 'rahim@example.com', 22, 1),
    ('Karim Hasan', 'karim@example.com', 24, 2);


-- 7. Insert Data into Courses
INSERT INTO courses (course_name, course_code, credit)
VALUES
    ('Database Management', 'CSE101', 3),
    ('Programming Fundamentals', 'CSE102', 3),
    ('Computer Networks', 'CSE103', 4);


-- 8. Insert Data into Enrollments
INSERT INTO enrollments (student_id, course_id)
VALUES
    (1, 1),
    (1, 2),
    (2, 1),
    (3, 3);


-- 9. Display All Departments
SELECT * FROM departments;


-- 10. Display All Students
SELECT * FROM students;


-- 11. Display All Courses
SELECT * FROM courses;


-- 12. Display All Enrollments
SELECT * FROM enrollments;