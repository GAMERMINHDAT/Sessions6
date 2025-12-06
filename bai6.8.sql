-- 1. Tạo database mới
CREATE DATABASE customer_orders_db;

CREATE SCHEMA business_schema;

SET search_path TO business_schema;
--
CREATE TABLE business_schema.Customer (
                                          id SERIAL PRIMARY KEY,
                                          name VARCHAR(100)
);

--
CREATE TABLE business_schema.Orders (
                                        id SERIAL PRIMARY KEY,
                                        customer_id INT,
                                        order_date DATE,
                                        total_amount NUMERIC(10,2)
);

INSERT INTO business_schema.Customer (id,name)
VALUES
    (1,'Nguyen Van A'),
    (2,'Tran Thi B'),
    (3,'Le Hoang C'),
    (4,'Pham Minh D'),
    (5,'Do Thi E'),
    (6,'Vu Thanh F');

INSERT INTO business_schema.Orders (id,customer_id, order_date, total_amount)
VALUES
    (1,19, '2024-01-10', 1500000),
    (2, 20,'2024-02-14', 3200000),
    (3, 21,'2024-03-05', 500000),
    (4, 22,'2024-03-20', 2200000),
    (5, 23,'2024-04-11', 7800000),
    (6, 24,'2024-05-19', 1000000),
    (7, 25,'2024-06-01', 2400000),
    (8, 26,'2024-07-07', 3500000);

--Hiển thị tên khách hàng và tổng tiền đã mua (ORDER BY DESC)
SELECT
    c.name,
    SUM(o.total_amount) AS total_spent
FROM business_schema.Customer c
         LEFT JOIN business_schema.Orders o
                   ON c.id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC NULLS LAST;

--Tìm khách hàng có tổng chi tiêu cao nhất

SELECT
    c.name,
    SUM(o.total_amount) AS total_spent
FROM business_schema.Customer c
         JOIN business_schema.Orders o
              ON c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total_amount) = (
    SELECT MAX(total_amount_sum)
    FROM (
             SELECT SUM(total_amount) AS total_amount_sum
             FROM business_schema.Orders
             GROUP BY customer_id
         ) AS temp
);

--Liệt kê khách hàng chưa từng mua hàng

SELECT
    c.id,
    c.name
FROM business_schema.Customer c
         LEFT JOIN business_schema.Orders o
                   ON c.id = o.customer_id
WHERE o.id IS NULL;

--Hiển thị khách hàng có tổng chi tiêu > trung bình toàn bộ khách hàng
SELECT
    c.name,
    SUM(o.total_amount) AS total_spent
FROM business_schema.Customer c
         JOIN business_schema.Orders o
              ON c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total_amount) > (
    SELECT AVG(total_sum)
    FROM (
             SELECT SUM(total_amount) AS total_sum
             FROM business_schema.Orders
             GROUP BY customer_id
         ) AS t
);