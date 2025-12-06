-- Tạo database
CREATE DATABASE store_management;

-- Tạo schema
CREATE SCHEMA inventory;

-- Đặt search_path
SET search_path TO inventory;

-- Tạo bảng Product
CREATE TABLE inventory.Product (
                                   id SERIAL PRIMARY KEY,
                                   name VARCHAR(100) NOT NULL,
                                   category VARCHAR(50),
                                   price NUMERIC(10,2),
                                   stock INT
);

-- Thêm 5 sản phẩm (không chèn id - để SERIAL tự động tạo)
INSERT INTO inventory.Product (id,name, category, price, stock)
VALUES
    (1,'Laptop Dell XPS 13', 'Điện tử', 28000000, 15),
    (2,'Tai nghe Sony WH-1000XM4', 'Điện tử', 6500000, 30),
    (3,'Bàn phím cơ Keychron K6', 'Phụ kiện', 1900000, 50),
    (4,'Ghế Gaming DXRacer', 'Nội thất', 7200000, 20),
    (5,'Điện thoại iPhone 15', 'Điện tử', 34000000, 10);
--Hiển thị danh sách toàn bộ sản phẩm
SELECT * FROM inventory.Product;
--Hiển thị 3 sản phẩm có giá cao nhất
SELECT * FROM inventory.Product
ORDER BY price DESC
LIMIT 3;
--Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000
SELECT * FROM inventory.Product
WHERE category = 'Điện tử'
  AND price < 10000000;
--Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
SELECT * FROM inventory.Product
ORDER BY stock ASC;