CREATE DATABASE session06;

CREATE SCHEMA btvn09;

set search_path to btvn09;


CREATE TABLE Product
(
    id       SERIAL PRIMARY KEY,
    name     VARCHAR(100),
    category VARCHAR(50),
    price    NUMERIC(10, 2)
);

CREATE TABLE OrderDetail
(
    id         SERIAL PRIMARY KEY,
    order_id   INT,
    product_id INT,
    quantity   INT
);

INSERT INTO Product (name, category, price)
VALUES ('Laptop Dell XPS 15', 'Laptop', 45000000.00),
       ('Samsung Galaxy S24', 'Điện thoại', 25000000.00),
       ('Chuột Logitech MX', 'Phụ kiện', 2500000.00),
       ('Bàn phím cơ Keychron', 'Phụ kiện', 3000000.00),
       ('Màn hình LG 27 inch', 'Màn hình', 15000000.00),
       ('Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8000000.00);

INSERT INTO OrderDetail (order_id, product_id, quantity)
VALUES (1, 1, 1),
       (1, 3, 2),
       (2, 2, 2),
       (3, 1, 1),
       (4, 5, 1);


-- 1. Tính tổng doanh thu từng sản phẩm, hiển thị product_name, total_sales
SELECT p.name                     AS product_name,
       SUM(p.price * od.quantity) AS total_sales
FROM Product p
         JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.id, p.name;

-- 2. Tính doanh thu trung bình theo từng loại sản phẩm
SELECT p.category,
       AVG(p.price * od.quantity) AS avg_revenue
FROM Product p
         JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category;

-- 3. Chỉ hiển thị các loại sản phẩm có doanh thu trung bình > 20 triệu
SELECT p.category,
       AVG(p.price * od.quantity) AS avg_revenue
FROM Product p
         JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category
HAVING AVG(p.price * od.quantity) > 20000000;

-- 4. Hiển thị tên sản phẩm có doanh thu cao hơn doanh thu trung bình toàn bộ sản phẩm
SELECT p.name                     AS product_name,
       SUM(p.price * od.quantity) AS total_sales
FROM Product p
         JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.id, p.name
HAVING SUM(p.price * od.quantity) > (SELECT AVG(revenue)
                                     FROM (SELECT SUM(p2.price * od2.quantity) AS revenue
                                           FROM Product p2
                                                    JOIN OrderDetail od2 ON p2.id = od2.product_id
                                           GROUP BY p2.id) AS avg_subquery);

-- 5. Liệt kê toàn bộ sản phẩm và số lượng bán được (nếu có) – kể cả sản phẩm chưa có đơn hàng
SELECT p.name           AS product_name,
       SUM(od.quantity) AS total_quantity_sold
FROM Product p
         LEFT JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.id, p.name;