-- =========================================
-- PostgreSQL Essentials: Data, Keys, Joins
-- Step 2: Joins & Data Relationships
-- =========================================


-- 1. INNER JOIN
-- Students with their Departments

SELECT
    s.student_id,
    s.student_name,
    s.email,
    d.department_name
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id;


-- 2. LEFT JOIN
-- Show All Students with Department Information

SELECT
    s.student_name,
    d.department_name
FROM students s
LEFT JOIN departments d
ON s.department_id = d.department_id;


-- 3. RIGHT JOIN
-- Show All Departments with Student Information

SELECT
    s.student_name,
    d.department_name
FROM students s
RIGHT JOIN departments d
ON s.department_id = d.department_id;


-- 4. FULL OUTER JOIN
-- Show All Students and Departments

SELECT
    s.student_name,
    d.department_name
FROM students s
FULL OUTER JOIN departments d
ON s.department_id = d.department_id;


-- 5. INNER JOIN with Enrollments
-- Find Students and Their Enrolled Courses

SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.enrollment_date
FROM enrollments e
INNER JOIN students s
ON e.student_id = s.student_id
INNER JOIN courses c
ON e.course_id = c.course_id;


-- 6. Multiple Table JOIN
-- Show Complete Student Information

SELECT
    s.student_id,
    s.student_name,
    s.email,
    d.department_name,
    c.course_name,
    c.credits,
    e.enrollment_date
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN departments d
ON s.department_id = d.department_id
JOIN courses c
ON e.course_id = c.course_id;


-- 7. WHERE with JOIN
-- Find Students from Computer Science Department

SELECT
    s.student_name,
    d.department_name
FROM students s
JOIN departments d
ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';


-- 8. Find Students Enrolled in a Specific Course

SELECT
    s.student_name,
    c.course_name
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id
WHERE c.course_name = 'Database Management';


-- 9. ORDER BY with JOIN
-- Arrange Students Alphabetically

SELECT
    s.student_name,
    d.department_name
FROM students s
JOIN departments d
ON s.department_id = d.department_id
ORDER BY s.student_name ASC;


-- 10. DISTINCT with JOIN
-- Find Departments Having Students

SELECT DISTINCT
    d.department_name
FROM students s
JOIN departments d
ON s.department_id = d.department_id;


-- 11. COUNT
-- Count Total Students

SELECT
    COUNT(*) AS total_students
FROM students;


-- 12. GROUP BY
-- Count Students in Each Department

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM departments d
LEFT JOIN students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;


-- 13. HAVING
-- Find Departments with More Than One Student

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM departments d
JOIN students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(s.student_id) > 1;


-- 14. COUNT Students in Each Course

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC;


-- 15. Find Students Without Any Enrollment

SELECT
    s.student_id,
    s.student_name
FROM students s
LEFT JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;


-- 16. Find Courses Without Any Students

SELECT
    c.course_id,
    c.course_name
FROM courses c
LEFT JOIN enrollments e
ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;


-- 17. Find Students Enrolled in Multiple Courses

SELECT
    s.student_name,
    COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING COUNT(e.course_id) > 1;


-- 18. Calculate Total Credits for Each Student

SELECT
    s.student_name,
    SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON e.course_id = c.course_id
GROUP BY s.student_id, s.student_name
ORDER BY total_credits DESC;


-- 19. Find Average Course Credits

SELECT
    AVG(credits) AS average_credits
FROM courses;


-- 20. Find Highest and Lowest Course Credits

SELECT
    MAX(credits) AS highest_credits,
    MIN(credits) AS lowest_credits
FROM courses;


-- 21. Find Students by Department and Course

SELECT
    s.student_name,
    d.department_name,
    c.course_name
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN departments d
ON s.department_id = d.department_id
JOIN courses c
ON e.course_id = c.course_id
WHERE d.department_name = 'Electrical';


-- 22. Find Students Enrolled in More Than One Course

SELECT
    s.student_name,
    COUNT(c.course_id) AS total_courses,
    SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON e.course_id = c.course_id
GROUP BY s.student_id, s.student_name
HAVING COUNT(c.course_id) > 1
ORDER BY total_credits DESC;


-- 23. Find Department-wise Course Enrollment

SELECT
    d.department_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM departments d
JOIN students s
ON d.department_id = s.department_id
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY d.department_id, d.department_name
ORDER BY total_enrollments DESC;


-- 24. Find All Student Enrollment Details

SELECT
    s.student_id,
    s.student_name,
    s.email,
    c.course_name,
    c.course_code,
    c.credits,
    e.enrollment_date
FROM students s
LEFT JOIN enrollments e
ON s.student_id = e.student_id
LEFT JOIN courses c
ON e.course_id = c.course_id
ORDER BY s.student_id;


-- 25. Final Data Verification

SELECT * FROM departments;

SELECT * FROM students;

SELECT * FROM courses;

SELECT * FROM enrollments;