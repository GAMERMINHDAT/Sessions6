CREATE DATABASE company_db;

CREATE SCHEMA hr;

-- Đặt search_path
SET search_path TO hr;

-- Tạo bảng Employee
CREATE TABLE hr.Employee (
                             id SERIAL PRIMARY KEY,
                             full_name VARCHAR(100) NOT NULL,
                             department VARCHAR(50),
                             salary NUMERIC(10,2) CHECK (salary >= 0),
                             hire_date DATE
);
--Thêm 6 nhân viên mới
INSERT INTO hr.Employee (id,full_name, department, salary, hire_date)
VALUES
    (1,'Nguyen Van An', 'IT', 12000000, '2023-03-15'),
    (2,'Tran Thi Bich', 'HR', 8000000,  '2022-11-20'),
    (3,'Le Hoang Anh', 'IT', 15000000, '2023-07-10'),
    (4,'Pham Thanh Nam', 'Finance', 9000000, '2021-05-18'),
    (5,'Doan Hai An', 'Marketing', 7000000, '2023-02-05'),
    (6,'Hoang Minh Tuan', 'IT', 11000000, '2024-01-12');
--Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
UPDATE hr.Employee
SET salary = salary * 1.10
WHERE department = 'IT';
--Xóa nhân viên có mức lương dưới 6,000,000
DELETE FROM hr.Employee
WHERE salary < 6000000;
--Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
SELECT * FROM hr.Employee
WHERE LOWER(full_name) LIKE '%an%';
--Hiển thị nhân viên có ngày vào làm việc từ '2023-01-01' đến '2023-12-31'
SELECT * FROM hr.Employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';