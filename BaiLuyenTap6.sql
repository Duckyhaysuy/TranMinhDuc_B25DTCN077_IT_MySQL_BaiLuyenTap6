CREATE DATABASE EDU_MANAGER;
USE EDU_MANAGER;

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    price DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE students (
    student_id VARCHAR(20) PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    birth_year INT
);

CREATE TABLE enrollments (
    student_id VARCHAR(20),
    course_id INT,
    score DECIMAL(4,2),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO teachers (teacher_name) VALUES 
('Nguyễn Văn A'), 
('Lê Thị B'), 
('Trần Văn C');

INSERT INTO courses (course_name, teacher_id, price) VALUES 
('Lập trình Web', 1, 2000000), 
('Cơ sở dữ liệu', 1, 1500000), 
('Cấu trúc dữ liệu', 1, 1800000), 
('Kỹ năng mềm', 2, 1000000),
('Lập trình C', 3, 1200000);

INSERT INTO students (student_id, student_name, birth_year) VALUES 
('SV001', 'Nguyễn Huy Hoàng', 2005),
('SV002', 'Phan Thảo Vy', 2005),
('SV003', 'Lê Anh Tuấn', 2004),
('SV004', 'Trần Thị Thu', 2005);

INSERT INTO enrollments (student_id, course_id, score) VALUES 
-- SV001 học 3 môn
('SV001', 1, 8.5),
('SV001', 2, 7.0),
('SV001', 3, 9.0),

('SV002', 5, 4.0),
('SV003', 5, 3.5),
('SV004', 5, 4.5),

('SV002', 1, 8.0),
('SV003', 2, 6.5),
('SV004', 4, 9.5);

SELECT t.teacher_name AS 'Tên GV', COUNT(c.course_id) AS 'Số lượng khóa học'
FROM teachers t
LEFT JOIN courses c ON t.teacher_id = c.teacher_id
GROUP BY t.teacher_id, t.teacher_name;

SELECT c.course_name AS 'Tên Khóa Học', COUNT(e.student_id) * c.price AS 'Tổng doanh thu'
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

SELECT s.student_name AS 'Tên Sinh Viên', COUNT(e.course_id) AS 'Số lượng môn học'
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING COUNT(e.course_id) >= 3;

SELECT c.course_name AS 'Khóa học chất lượng kém', ROUND(AVG(e.score), 2) AS 'Điểm trung bình'
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.score) < 5.0;