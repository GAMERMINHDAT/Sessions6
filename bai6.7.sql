CREATE DATABASE company_management_db;

CREATE SCHEMA hr_schema;

SET search_path TO hr_schema;

CREATE TABLE hr_schema.Department (
                                      id SERIAL PRIMARY KEY,
                                      name VARCHAR(50)
);

CREATE TABLE hr_schema.Employee (
                                    id SERIAL PRIMARY KEY,
                                    full_name VARCHAR(100),
                                    department_id INT,
                                    salary NUMERIC(10,2)
);

INSERT INTO hr_schema.Department (id,name)
VALUES
    (1,'IT'),
    (2,'Kế Toán'),
    (3,'Nhân Sự'),
    (4,'Marketing'),
    (5,'Kinh Doanh');

INSERT INTO hr_schema.Employee (id,full_name, department_id, salary)
  VALUES
      (1,'Nguyen Van A', 1, 15000000),  -- IT
      (2,'Tran Thi B', 1, 18000000),    -- IT
      (3,'Le Hoang C', 2, 9000000),     -- Kế Toán
      (4,'Pham Minh D', 2, 11000000),   -- Kế Toán
      (5,'Do Thi E', 3, 8000000),       -- Nhân Sự
      (6,'Vo Tien F', 4, 7000000),      -- Marketing
      (7,'Phan Quoc G', 4, 9500000),    -- Marketing
      (8,'Hoang Lan H', 5, 20000000),   -- Kinh Doanh
      (9,'Bui Khang I', 5, 17000000),   -- Kinh Doanh
      (10,'Luong My J', 1, 13000000);
--Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
SELECT
    e.id AS employee_id,
    e.full_name,
    d.name AS department_name,
    e.salary
FROM hr_schema.Employee e
INNER JOIN hr_schema.Department d
ON e.department_id = d.id;
--Tính lương trung bình của từng phòng ban
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM hr_schema.Employee e
         INNER JOIN hr_schema.Department d
                    ON e.department_id = d.id
GROUP BY d.name;
--Hiển thị các phòng ban có lương trung bình > 10,000,000
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM hr_schema.Employee e
         INNER JOIN hr_schema.Department d
                    ON e.department_id = d.id
GROUP BY d.name
HAVING AVG(e.salary) > 10000000;
--Liệt kê phòng ban không có nhân viên nào
SELECT
    d.id,
    d.name AS department_name
FROM hr_schema.Department d
         LEFT JOIN hr_schema.Employee e
                   ON d.id = e.department_id
WHERE e.id IS NULL;
