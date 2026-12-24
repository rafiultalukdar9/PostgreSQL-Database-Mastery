-- =========================================
-- PostgreSQL Advanced Data Manipulation Techniques
-- =========================================


-- 1. Create Database

CREATE DATABASE manipulation_db;


-- 2. Create Employees Table

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    salary NUMERIC(10, 2),
    city VARCHAR(100),
    joining_date DATE
);


-- 3. Insert Data

INSERT INTO employees (
    employee_name,
    department,
    salary,
    city,
    joining_date
)
VALUES
('Rahim', 'IT', 45000, 'Dhaka', '2024-01-15'),
('Karim', 'HR', 35000, 'Chittagong', '2023-05-20'),
('Nila', 'IT', 55000, 'Dhaka', '2022-08-10'),
('Sadia', 'Finance', 40000, 'Sylhet', '2023-11-05'),
('Hasan', 'Marketing', 30000, 'Dhaka', '2024-03-12'),
('Mim', 'HR', 38000, 'Rajshahi', '2022-12-01');


-- 4. SELECT Data

SELECT * FROM employees;

SELECT employee_name, salary
FROM employees;


-- 5. WHERE Condition

SELECT * FROM employees
WHERE department = 'IT';


-- 6. Comparison Operators

SELECT * FROM employees
WHERE salary > 40000;


-- 7. AND Condition

SELECT * FROM employees
WHERE department = 'IT'
AND salary > 45000;


-- 8. OR Condition

SELECT * FROM employees
WHERE city = 'Dhaka'
OR city = 'Sylhet';


-- 9. ORDER BY

SELECT * FROM employees
ORDER BY salary DESC;


-- 10. LIMIT

SELECT * FROM employees
LIMIT 3;


-- 11. UPDATE Data

UPDATE employees
SET salary = 50000
WHERE employee_id = 1;


-- 12. DELETE Data

DELETE FROM employees
WHERE employee_id = 6;


-- 13. DISTINCT

SELECT DISTINCT department
FROM employees;


-- 14. LIKE

SELECT * FROM employees
WHERE employee_name LIKE 'R%';


-- 15. IN

SELECT * FROM employees
WHERE department IN ('IT', 'HR');


-- 16. BETWEEN

SELECT * FROM employees
WHERE salary BETWEEN 35000 AND 50000;


-- 17. Aggregate Functions

SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;


-- 18. GROUP BY

SELECT
    department,
    COUNT(*) AS total_employees,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department;


-- 19. HAVING

SELECT
    department,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(*) > 1;


-- 20. CASE

SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 50000 THEN 'High Salary'
        WHEN salary >= 35000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employees;


-- 21. COALESCE

SELECT
    employee_name,
    COALESCE(city, 'Unknown') AS employee_city
FROM employees;


-- 22. Create Department Bonuses Table

CREATE TABLE department_bonuses (
    department VARCHAR(100) PRIMARY KEY,
    bonus NUMERIC(10, 2)
);


-- 23. Insert Bonus Data

INSERT INTO department_bonuses
VALUES
('IT', 5000),
('HR', 3000),
('Finance', 4000),
('Marketing', 2000);


-- 24. UPDATE FROM

UPDATE employees AS e
SET salary = e.salary + d.bonus
FROM department_bonuses AS d
WHERE e.department = d.department;


-- 25. INSERT RETURNING

INSERT INTO employees (
    employee_name,
    department,
    salary,
    city,
    joining_date
)
VALUES (
    'Arif',
    'IT',
    42000,
    'Dhaka',
    '2025-01-10'
)
RETURNING *;


-- 26. DELETE USING

DELETE FROM employees AS e
USING department_bonuses AS d
WHERE e.department = d.department
AND d.department = 'Marketing';


-- 27. Final Data Verification

SELECT * FROM employees;

SELECT
    department,
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department
ORDER BY total_salary DESC;