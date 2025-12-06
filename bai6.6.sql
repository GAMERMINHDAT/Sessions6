CREATE DATABASE sales_management_db;

CREATE SCHEMA sales_schema;

SET search_path TO sales_schema;

CREATE TABLE sales_schema.Orders (
                                     id SERIAL PRIMARY KEY,
                                     customer_id INT,
                                     order_date DATE,
                                     total_amount NUMERIC(10,2)
);

--
INSERT INTO sales_schema.Orders (id,customer_id, order_date, total_amount)
VALUES
    (1,10, '2023-01-15', 1200000),
    (2, 20,'2023-03-10', 850000),
    (3, 30,'2023-07-22', 4500000),
    (4, 40,'2024-02-05', 7500000),
    (5, 50,'2024-10-12', 16000000),
    (6, 60,'2024-11-03', 9800000),
    (7, 70,'2024-12-25', 52000000),
    (8, 80,'2025-01-08', 3400000),
    (9, 90,'2025-03-14', 12800000),
    (10, 100,'2025-05-21', 2200000);
--Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn
SELECT
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders,
    AVG(total_amount) AS average_order_value
FROM sales_schema.Orders;
--Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS yearly_revenue
FROM sales_schema.Orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year;
--Chỉ hiển thị các năm có doanh thu trên 50 triệu (dùng HAVING)
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS yearly_revenue
FROM sales_schema.Orders
GROUP BY EXTRACT(YEAR FROM order_date)
HAVING SUM(total_amount) > 50000000
ORDER BY yearly_revenue DESC;
--Hiển thị 5 đơn hàng có giá trị cao nhất
SELECT *
FROM sales_schema.Orders
ORDER BY total_amount DESC
LIMIT 5;