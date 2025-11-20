-- View for admin course summary

CREATE VIEW course_summary AS
SELECT c.title, COUNT(e.enrollment_id) AS students, SUM(p.amount) AS revenue
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
LEFT JOIN payments p ON c.course_id = p.course_id
GROUP BY c.title;
