CREATE DATABASE order_management_db;

CREATE SCHEMA order_schema;

SET search_path TO order_schema;

CREATE TABLE order_schema.OrderInfo (
                                        id SERIAL PRIMARY KEY,
                                        customer_id INT,
                                        order_date DATE,
                                        total NUMERIC(10,2),
                                        status VARCHAR(20)
);

--Thêm 5 đơn hàng mẫu với tổng tiền khác nhau
INSERT INTO order_schema.OrderInfo (id,customer_id, order_date, total, status)
VALUES
    (1,1, '2024-09-25', 350000, 'Pending'),
    (2,2, '2024-10-05', 520000, 'Completed'),
    (3,3, '2024-10-18', 750000, 'Processing'),
    (4,4, '2024-11-02', 1200000, 'Shipped'),
    (5,5, '2024-10-22', 480000, 'Cancelled');
--Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
SELECT * FROM order_schema.OrderInfo
WHERE total > 500000;
--Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
SELECT * FROM order_schema.OrderInfo
WHERE order_date BETWEEN '2024-10-01' AND '2024-10-31';
--Liệt kê các đơn hàng có trạng thái khác “Completed”
SELECT * FROM order_schema.OrderInfo
WHERE status <> 'Completed';
--Lấy 2 đơn hàng mới nhất (dựa vào order_date giảm dần)
SELECT * FROM order_schema.OrderInfo
ORDER BY order_date DESC
LIMIT 2;