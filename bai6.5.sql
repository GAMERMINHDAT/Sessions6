CREATE DATABASE course_management_db;

CREATE SCHEMA course_schema;

SET search_path TO course_schema;

-- 4. Tạo bảng Course theo đúng cấu trúc trong ảnh
CREATE TABLE course_schema.Course (
                                      id SERIAL PRIMARY KEY,
                                      title VARCHAR(100),
                                      instructor VARCHAR(50),
                                      price NUMERIC(10,2),
                                      duration INT  -- số giờ học
);
--Thêm ít nhất 6 khóa học vào bảng
INSERT INTO course_schema.Course (id,title, instructor, price, duration)
VALUES
    (1,'SQL Cơ Bản', 'Nguyen An', 800000, 25),
    (2,'Lập Trình Java Nâng Cao', 'Tran Binh', 2500000, 40),
    (3,'Python Cho Người Mới Bắt Đầu', 'Le Hoang', 1500000, 30),
    (4,'Khóa Demo Test Hệ Thống', 'Pham Minh', 500000, 10),
    (5,'SQL Optimization Mastery', 'Doan Khoa', 1800000, 35),
    (6,'Web Frontend ReactJS', 'Vo Tien', 2000000, 45);
--Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE course_schema.Course
SET price = price * 1.15
WHERE duration > 30;
--Xóa khóa học có tên chứa từ khóa “Demo”
DELETE FROM course_schema.Course
WHERE LOWER(title) LIKE '%demo%';
--Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
SELECT * FROM course_schema.Course
WHERE LOWER(title) LIKE '%sql%';
--Lấy 3 khóa học có giá từ 500,000 đến 2,000,000 và sắp xếp theo giá giảm dần
SELECT * FROM course_schema.Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;
