CREATE DATABASE edu_pro;
USE edu_pro;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    salary DECIMAL(10,2)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    teacher_id INT,
    credits INT,
    tuition_fee DECIMAL(10,2),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    birth_year INT
);

CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    PRIMARY KEY (student_id, course_id, semester),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

CREATE TABLE grades (
    student_id INT,
    course_id INT,
    score FLOAT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A', 15000000),
('Tran Thi B', 18000000),
('Le Van C', 12000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('SQL Co Ban', 1, 3, 2000000),
('Lap Trinh Python', 1, 4, 3000000),
('Data Science', 2, 5, 4000000),
('AI Co Ban', NULL, 4, 3500000);

INSERT INTO students (full_name, birth_year) VALUES
('Pham Minh K', 2004),
('Le Thu H', 2003),
('Nguyen Duc M', 2004),
('Tran Bao N', 2002);

INSERT INTO enrollments VALUES
(1,1,'2025A'),
(1,2,'2025A'),
(1,3,'2025A'),
(2,1,'2025A'),
(2,3,'2025A'),
(3,2,'2025A'),
(3,3,'2025A'),
(3,4,'2025A'),
(4,1,'2025B');

INSERT INTO grades VALUES
(1,1,6.5),
(1,2,7.0),
(1,3,4.0),
(2,1,5.0),
(2,3,3.5),
(3,2,8.0),
(3,3,4.5),
(3,4,6.0),
(4,1,9.0);

SELECT 
    t.full_name AS teacher_name,
    COUNT(c.id) AS total_courses
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

SELECT 
    c.course_name,
    COUNT(e.student_id) AS total_students,
    c.tuition_fee,
    COUNT(e.student_id) * c.tuition_fee AS revenue
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;

SELECT 
    s.full_name AS student_name,
    e.semester,
    COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.full_name, e.semester
HAVING COUNT(e.course_id) >= 3;

SELECT 
    c.course_name,
    AVG(g.score) AS avg_score
FROM courses c
JOIN grades g ON c.id = g.course_id
GROUP BY c.id, c.course_name
HAVING AVG(g.score) < 5;

SELECT 
    c.course_name,
    AVG(g.score) AS avg_score,
    CASE 
        WHEN AVG(g.score) < 5 THEN 'Kem'
        WHEN AVG(g.score) < 7 THEN 'Trung Binh'
        ELSE 'Tot'
    END AS quality
FROM courses c
JOIN grades g ON c.id = g.course_id
GROUP BY c.id, c.course_name;