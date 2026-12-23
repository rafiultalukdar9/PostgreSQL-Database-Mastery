-- =========================================
-- Database Normalization, Anomalies & Postgres
-- Step 1: Basic Database Operations
-- =========================================

-- Create Database
CREATE DATABASE normalization_db;

-- Check Current Database
SELECT current_database();

-- Create Students Table
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100),
    department VARCHAR(100),
    course_name VARCHAR(100)
);

-- Insert Sample Data
INSERT INTO students (student_name, department, course_name)
VALUES
('Rahim', 'Computer Science', 'Database'),
('Karim', 'Computer Science', 'Programming'),
('Nila', 'Electrical', 'Circuit'),
('Sadia', 'Electrical', 'Electronics');

-- View All Students
SELECT * FROM students;

-- View Specific Columns
SELECT student_name, department
FROM students;