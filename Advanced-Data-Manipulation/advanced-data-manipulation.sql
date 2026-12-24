-- =========================================
-- PostgreSQL Advanced Data Manipulation Techniques
-- Step 1: Basic Data Manipulation
-- =========================================

-- Create Database
CREATE DATABASE manipulation_db;

-- Create Table
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    salary NUMERIC(10, 2),
    city VARCHAR(100),
    joining_date DATE
);

-- Insert Data
INSERT INTO employees (employee_name, department, salary, city, joining_date)
VALUES
('Rahim', 'IT', 45000, 'Dhaka', '2024-01-15'),
('Karim', 'HR', 35000, 'Chittagong', '2023-05-20'),
('Nila', 'IT', 55000, 'Dhaka', '2022-08-10'),
('Sadia', 'Finance', 40000, 'Sylhet', '2023-11-05'),
('Hasan', 'Marketing', 30000, 'Dhaka', '2024-03-12'),
('Mim', 'HR', 38000, 'Rajshahi', '2022-12-01');

-- View All Data
SELECT * FROM employees;

-- Select Specific Columns
SELECT employee_name, salary
FROM employees;

-- WHERE Condition
SELECT * FROM employees
WHERE department = 'IT';

-- Comparison Operators
SELECT * FROM employees
WHERE salary > 40000;

-- AND Condition
SELECT * FROM employees
WHERE department = 'IT' AND salary > 45000;

-- OR Condition
SELECT * FROM employees
WHERE city = 'Dhaka' OR city = 'Sylhet';

-- ORDER BY
SELECT * FROM employees
ORDER BY salary DESC;

-- LIMIT
SELECT * FROM employees
LIMIT 3;

-- UPDATE Data
UPDATE employees
SET salary = 50000
WHERE employee_id = 1;

-- DELETE Data
DELETE FROM employees
WHERE employee_id = 6;

-- Check Updated Data
SELECT * FROM employees;