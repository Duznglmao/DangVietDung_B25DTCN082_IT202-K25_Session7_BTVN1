/*
BTVN1:
Phân tích vấn đề:
- Lỗi do:
    + Toán tử "=" chỉ so sánh với 1 giá trị
    + Nhưng subquery trả về nhiều dòng (nhiều mức giá)
Cách xử lý đúng:
- Đổi "=" thành IN để so sánh với tập hợp giá
*/

DROP DATABASE IF EXISTS BTVN1;
CREATE DATABASE BTVN1;
USE BTVN1;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    instructor_id INT
);

INSERT INTO Courses (course_id, title, price, instructor_id)
VALUES
    (1, 'SQL Cơ Bản', 1000000, 5),
    (2, 'SQL Nâng Cao', 2000000, 5),
    (3, 'Python Cơ Bản', 1500000, 2),
    (4, 'JavaScript', 2000000, 3),
    (5, 'Data Analysis', 1000000, 4),
    (6, 'Machine Learning', 3000000, 5),
    (7, 'Web Development', 1500000, 6);

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);