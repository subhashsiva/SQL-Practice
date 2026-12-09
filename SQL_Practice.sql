-- ==========================================
-- SQL PRACTICE PROJECT
-- Database: Student Management System
-- ==========================================

-- 1. Create Database
CREATE DATABASE StudentManagement;

USE StudentManagement;

-- 2. Create Department Table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

-- 3. Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    department_id INT,
    marks INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

-- 4. Insert Department Records
INSERT INTO Departments VALUES
(1, 'Information Technology'),
(2, 'Computer Science'),
(3, 'Electronics');

-- 5. Insert Student Records
INSERT INTO Students VALUES
(101, 'Arun', 21, 1, 85),
(102, 'Priya', 22, 2, 92),
(103, 'Kumar', 20, 1, 78),
(104, 'Divya', 21, 3, 88),
(105, 'Rahul', 22, 2, 95);

-- 6. Display All Students
SELECT * FROM Students;

-- 7. WHERE Clause
SELECT * FROM Students
WHERE marks > 80;

-- 8. ORDER BY
SELECT * FROM Students
ORDER BY marks DESC;

-- 9. UPDATE
UPDATE Students
SET marks = 90
WHERE student_id = 101;

-- 10. DELETE
DELETE FROM Students
WHERE student_id = 103;

-- 11. Aggregate Functions
SELECT
    COUNT(*) AS total_students,
    AVG(marks) AS average_marks,
    MAX(marks) AS highest_marks,
    MIN(marks) AS lowest_marks
FROM Students;

-- 12. GROUP BY
SELECT department_id,
       AVG(marks) AS average_marks
FROM Students
GROUP BY department_id;

-- 13. HAVING
SELECT department_id,
       AVG(marks) AS average_marks
FROM Students
GROUP BY department_id
HAVING AVG(marks) > 85;

-- 14. INNER JOIN
SELECT
    Students.student_name,
    Departments.department_name,
    Students.marks
FROM Students
INNER JOIN Departments
ON Students.department_id = Departments.department_id;

-- 15. LEFT JOIN
SELECT
    Students.student_name,
    Departments.department_name
FROM Students
LEFT JOIN Departments
ON Students.department_id = Departments.department_id;

-- 16. Subquery
SELECT *
FROM Students
WHERE marks > (
    SELECT AVG(marks)
    FROM Students
);

-- 17. DISTINCT
SELECT DISTINCT department_id
FROM Students;
