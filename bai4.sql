CREATE DATABASE COURSE_DISCOUNT_MANAGEMENT;
USE COURSE_DISCOUNT_MANAGEMENT;


CREATE TABLE Courses (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Enrollments (
    id INT PRIMARY KEY,
    course_id INT NULL
);

INSERT INTO Courses (id, name) VALUES
(1, 'SQL Basics'),
(2, 'Advanced SQL'),
(3, 'Python for Data'),
(4, 'Machine Learning'),
(5, 'Docker Essentials');

INSERT INTO Enrollments (id, course_id) VALUES
(1, 1),
(2, 2),
(3, NULL),   
(4, 2);

-- NOT IN + có NULL => điều kiện biến thành UNKNOWN => SQL loại hết => trả về rỗng.

SELECT c.name AS 'Tên khoá học'
FROM Courses c
WHERE NOT EXISTS (
	SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);