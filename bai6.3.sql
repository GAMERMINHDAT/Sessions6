CREATE DATABASE customer_management_db;

CREATE SCHEMA customer_schema;

SET search_path TO customer_schema;

CREATE TABLE customer_schema.Customer (
                                          id SERIAL PRIMARY KEY,
                                          name VARCHAR(100) NOT NULL,
                                          email VARCHAR(100),
                                          phone VARCHAR(20),
                                          points INT DEFAULT 0
);
--Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO customer_schema.Customer (id,name, email, phone, points)
VALUES
    (1,'Nguyen Van A', 'a@gmail.com', '0901111111', 120),
    (2,'Tran Thi B', 'b@gmail.com', '0902222222', 80),
    (3,'Le Hoang C', NULL, '0903333333', 50),        -- không có email
    (4,'Pham D', 'd@gmail.com', '0904444444', 200),
    (5,'Vo Thi E', 'e@gmail.com', '0905555555', 150),
    (6,'Do F', 'f@gmail.com', '0906666666', 30),
    (7,'Hoang G', 'g@gmail.com', '0907777777', 90);
--Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
SELECT DISTINCT name
FROM customer_schema.Customer;
--Tìm các khách hàng chưa có email (IS NULL)
SELECT * FROM customer_schema.Customer
WHERE email IS NULL;
--Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (dùng OFFSET)
SELECT * FROM customer_schema.Customer
ORDER BY points DESC
OFFSET 1
LIMIT 3;
--Sắp xếp danh sách khách hàng theo tên giảm dần
SELECT * FROM customer_schema.Customer
ORDER BY name DESC;