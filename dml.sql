-- DML: Insert sample data

INSERT INTO instructors VALUES
(1, 'Ravi Kumar', 'ravi@ocms.com'),
(2, 'Priya Sharma', 'priya@ocms.com');

INSERT INTO courses VALUES
(101, 'Python for Beginners', 'Programming', 1, 1499.00),
(102, 'Web Development Bootcamp', 'Web', 2, 1999.00);

INSERT INTO students VALUES
(201, 'Pavan Kumar', 'pavan@gmail.com'),
(202, 'Akhil Reddy', 'akhil@gmail.com');

INSERT INTO enrollments VALUES
(301, 201, 101, '2025-01-15', 'Active'),
(302, 202, 102, '2025-01-20', 'Active');

INSERT INTO payments VALUES
(401, 201, 1499.00, '2025-01-15', 101),
(402, 202, 1999.00, '2025-01-20', 102);

INSERT INTO lessons VALUES
(501, 101, 'Introduction to Python', 20),
(502, 101, 'Data Types & Variables', 35),
(503, 102, 'HTML Basics', 40);
