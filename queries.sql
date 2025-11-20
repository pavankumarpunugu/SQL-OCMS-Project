-- SQL Queries

-- 1. Students enrolled in each course
SELECT c.title, s.name, e.enrollment_date
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN students s ON e.student_id = s.student_id;

-- 2. Instructor revenue report
SELECT i.name, SUM(p.amount) AS total_revenue
FROM instructors i
JOIN courses c ON i.instructor_id = c.instructor_id
JOIN payments p ON c.course_id = p.course_id
GROUP BY i.name;

-- 3. Most popular courses
SELECT c.title, COUNT(e.enrollment_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.title
ORDER BY total_students DESC;

-- 4. Students without payments
SELECT s.name
FROM students s
LEFT JOIN payments p ON s.student_id = p.student_id
WHERE p.payment_id IS NULL;
