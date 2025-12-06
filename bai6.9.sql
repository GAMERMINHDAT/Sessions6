-- 1. Tạo database mới (nếu chưa có)
CREATE DATABASE my_database;

CREATE SCHEMA my_schema;

SET search_path TO my_schema;

CREATE TABLE my_schema.Product (
                                   id SERIAL PRIMARY KEY,
                                   name VARCHAR(100),
                                   category VARCHAR(50),
                                   price NUMERIC(10,2)
);

CREATE TABLE my_schema.OrderDetail (
                                       id SERIAL PRIMARY KEY,
                                       order_id INT,
                                       product_id INT,
                                       quantity INT
);

INSERT INTO my_schema.Product (id,name, category, price) VALUES
                                                          (1,'iPhone 15', 'Electronics', 25000000),
                                                          (2,'Samsung Galaxy S24', 'Electronics', 22000000),
                                                          (3,'MacBook Air M2', 'Laptop', 30000000),
                                                          (4,'Dell XPS 13', 'Laptop', 28000000),
                                                          (5,'Sony Headphones WH-1000XM5', 'Accessories', 8000000),
                                                          (6,'Logitech MX Master 3S', 'Accessories', 2500000),
                                                          (7,'USB 32GB', 'Accessories', 150000),
                                                          (8,'Gaming Chair Razer', 'Furniture', 7000000),
                                                          (9,'Office Desk', 'Furniture', 5000000),
                                                          (10,'Asus VivoBook', 'Laptop', 19000000);

INSERT INTO my_schema.OrderDetail (order_id, product_id, quantity) VALUES
                                                                       (101, 1, 3),    -- iPhone 15
                                                                       (102, 1, 1),
                                                                       (103, 2, 2),    -- Galaxy S24
                                                                       (104, 3, 1),    -- MacBook Air
                                                                       (105, 3, 2),
                                                                       (106, 4, 1),    -- Dell XPS 13
                                                                       (107, 5, 4),    -- Sony Headphones
                                                                       (108, 5, 1),
                                                                       (109, 6, 5),    -- Logitech MX Master 3S
                                                                       (110, 8, 2),    -- Gaming Chair
                                                                       (111, 9, 1),    -- Office Desk
                                                                       (112, 10, 0),   -- Asus VivoBook (bán = 0)
                                                                       (113, 7, 0);    -- USB 32GB (bán = 0)

--Tính tổng doanh thu từng sản phẩm
SELECT p.name AS product_name,
       SUM(p.price * od.quantity) AS total_sales
FROM my_schema.Product p
         JOIN my_schema.OrderDetail od ON p.id = od.product_id
GROUP BY p.name;

--Doanh thu trung bình theo từng loại sản phẩm (GROUP BY category)
SELECT p.category,
       AVG(p.price * od.quantity) AS avg_revenue
FROM my_schema.Product p
         JOIN my_schema.OrderDetail od ON p.id = od.product_id
GROUP BY p.category;

--Chỉ hiển thị loại sản phẩm có doanh thu trung bình > 20,000,000 (HAVING)

SELECT p.category,
       AVG(p.price * od.quantity) AS avg_revenue
FROM my_schema.Product p
         JOIN my_schema.OrderDetail od ON p.id = od.product_id
GROUP BY p.category
HAVING AVG(p.price * od.quantity) > 20000000;

--Hiển thị tên sản phẩm có doanh thu > doanh thu trung bình toàn bộ sản phẩm (Subquery)
SELECT p.name AS product_name,
       SUM(p.price * od.quantity) AS total_sales
FROM my_schema.Product p
         JOIN my_schema.OrderDetail od ON p.id = od.product_id
GROUP BY p.name
HAVING SUM(p.price * od.quantity) >
       (
           SELECT AVG(p2.price * od2.quantity)
           FROM my_schema.Product p2
                    JOIN my_schema.OrderDetail od2 ON p2.id = od2.product_id
       );
--Liệt kê toàn bộ sản phẩm và số lượng bán được (kể cả sản phẩm chưa bán) – LEFT JOIN
SELECT p.name AS product_name,
       COALESCE(SUM(od.quantity), 0) AS total_quantity_sold
FROM my_schema.Product p
         LEFT JOIN my_schema.OrderDetail od ON p.id = od.product_id
GROUP BY p.name;
