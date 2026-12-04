-- =========================================
-- BE08: SQL Queries, Joins and Operations
-- =========================================

-- Create database if it does not exist
CREATE DATABASE IF NOT EXISTS student_management;

-- Select database
USE student_management;

-- =========================================
-- 1. CREATE TABLES
-- =========================================

-- Students table
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Teachers table
CREATE TABLE IF NOT EXISTS teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Courses table
CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    FOREIGN KEY (teacher_id)
        REFERENCES teachers(teacher_id)
);

-- Enrollments table
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    attendance DECIMAL(5,2) DEFAULT 0.00,
    enrolled_at DATE DEFAULT (CURRENT_DATE),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id),

    UNIQUE (student_id, course_id)
);

-- =========================================
-- 2. INSERT 20 STUDENTS
-- =========================================

INSERT INTO students
(first_name, last_name, email, phone)
VALUES
('Ali', 'Khan', 'ali@gmail.com', '03001111111'),
('Ahmed', 'Malik', 'ahmed@gmail.com', '03002222222'),
('Hassan', 'Raza', 'hassan@gmail.com', '03003333333'),
('Usman', 'Shah', 'usman@gmail.com', '03004444444'),
('Bilal', 'Ahmed', 'bilal@gmail.com', '03005555555'),
('Hamza', 'Ali', 'hamza@gmail.com', '03006666666'),
('Zain', 'Akram', 'zain@gmail.com', '03007777777'),
('Saad', 'Hussain', 'saad@gmail.com', '03008888888'),
('Umar', 'Farooq', 'umar@gmail.com', '03009999999'),
('Ayesha', 'Khan', 'ayesha@gmail.com', '03101111111'),
('Fatima', 'Ahmed', 'fatima@gmail.com', '03102222222'),
('Sara', 'Malik', 'sara@gmail.com', '03103333333'),
('Hira', 'Raza', 'hira@gmail.com', '03104444444'),
('Zoya', 'Shah', 'zoya@gmail.com', '03105555555'),
('Noor', 'Ali', 'noor@gmail.com', '03106666666'),
('Daniyal', 'Khan', 'daniyal@gmail.com', '03107777777'),
('Talha', 'Ahmed', 'talha@gmail.com', '03108888888'),
('Abdullah', 'Malik', 'abdullah@gmail.com', '03109999999'),
('Kashif', 'Raza', 'kashif@gmail.com', '03201111111'),
('Fahad', 'Shah', 'fahad@gmail.com', '03202222222');

-- =========================================
-- 3. INSERT TEACHERS
-- =========================================

INSERT INTO teachers (teacher_name, email)
VALUES
('Muhammad Aslam', 'aslam@school.com'),
('Ahmad Hassan', 'hassan@school.com'),
('Sara Ahmed', 'sara@school.com'),
('Usman Tariq', 'usman@school.com');


-- =========================================
-- 4. INSERT COURSES
-- =========================================

INSERT INTO courses (course_name, teacher_id)
VALUES
('PHP Development', 1),
('Database Management', 2),
('Web Development', 3),
('Python Programming', 1),
('Computer Networks', 4),
('Software Engineering', 2);

-- =========================================
-- 5. INSERT ENROLLMENTS
-- =========================================

INSERT INTO enrollments
(student_id, course_id, attendance)
VALUES
(1, 1, 90),
(2, 1, 85),
(3, 1, 95),
(4, 1, 80),
(5, 1, 88),
(6, 1, 92),

(7, 2, 75),
(8, 2, 80),
(9, 2, 85),
(10, 2, 90),
(11, 2, 95),
(12, 2, 88),

(1, 3, 90),
(2, 3, 85),
(3, 3, 80),
(13, 3, 75),
(14, 3, 95),

(4, 4, 88),
(5, 4, 90),
(6, 5, 80),
(7, 6, 85);

SELECT * FROM students;

-- Search by first name
SELECT *
FROM students
WHERE first_name = 'Ali';

-- Search by email
SELECT *
FROM students
WHERE email = 'ali@gmail.com';

-- Search by name using LIKE
SELECT *
FROM students
WHERE first_name LIKE 'A%';

-- Search using AND
SELECT *
FROM students
WHERE first_name = 'Ali'
AND last_name = 'Khan';

-- Search using OR
SELECT *
FROM students
WHERE first_name = 'Ali'
OR first_name = 'Ahmed';

-- Search using IN
SELECT *
FROM students
WHERE first_name IN ('Ali', 'Ahmed', 'Hassan');

-- Search using BETWEEN
SELECT *
FROM students
WHERE student_id BETWEEN 1 AND 10;

-- Search using IS NULL
SELECT *
FROM students
WHERE phone IS NULL;

SELECT
    students.student_id,
    students.first_name,
    students.last_name,
    courses.course_name
FROM students
INNER JOIN enrollments
    ON students.student_id = enrollments.student_id
INNER JOIN courses
    ON enrollments.course_id = courses.course_id
WHERE courses.course_name = 'PHP Development';

SELECT
    students.student_id,
    students.first_name,
    students.last_name,
    courses.course_name
FROM students
INNER JOIN enrollments
    ON students.student_id = enrollments.student_id
INNER JOIN courses
    ON enrollments.course_id = courses.course_id
ORDER BY students.student_id;

SELECT
    courses.course_name,
    COUNT(enrollments.student_id) AS total_students
FROM courses
LEFT JOIN enrollments
    ON courses.course_id = enrollments.course_id
GROUP BY courses.course_id, courses.course_name;

SELECT
    courses.course_name,
    COUNT(enrollments.student_id) AS total_students
FROM courses
LEFT JOIN enrollments
    ON courses.course_id = enrollments.course_id
GROUP BY courses.course_id, courses.course_name
HAVING COUNT(enrollments.student_id) > 5;

SELECT
    AVG(attendance) AS average_attendance
FROM enrollments;

-- COUNT: Total number of students
SELECT COUNT(*) AS total_students
FROM students;

-- SUM: Total attendance percentages
SELECT SUM(attendance) AS total_attendance
FROM enrollments;

-- AVG: Average attendance
SELECT AVG(attendance) AS average_attendance
FROM enrollments;

-- MIN: Lowest attendance
SELECT MIN(attendance) AS minimum_attendance
FROM enrollments;

-- MAX: Highest attendance
SELECT MAX(attendance) AS maximum_attendance
FROM enrollments;

SELECT
    students.student_id,
    students.first_name,
    students.last_name
FROM students
LEFT JOIN enrollments
    ON students.student_id = enrollments.student_id
WHERE enrollments.student_id IS NULL;

SELECT
    students.first_name,
    courses.course_name
FROM enrollments
RIGHT JOIN courses
    ON enrollments.course_id = courses.course_id
LEFT JOIN students
    ON enrollments.student_id = students.student_id;

    UPDATE students
SET
    first_name = 'Haseeb',
    last_name = 'Rehman',
    phone = '03001234567'
WHERE student_id = 20;

SELECT *
FROM students
WHERE student_id = 20;

INSERT INTO students
(first_name, last_name, email, phone)
VALUES
('Test', 'Student', 'test@student.com', '03000000000');

SELECT *
FROM students
WHERE email = 'test@student.com';

DELETE FROM students
WHERE email = 'test@student.com';

-- Start transaction
START TRANSACTION;

-- Change student information
UPDATE students
SET first_name = 'TemporaryName'
WHERE student_id = 1;

-- Check temporary change
SELECT *
FROM students
WHERE student_id = 1;

-- Undo the change
ROLLBACK;

-- Check original information
SELECT *
FROM students
WHERE student_id = 1;

SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id = (
        SELECT course_id
        FROM courses
        WHERE course_name = 'PHP Development'
    )
);