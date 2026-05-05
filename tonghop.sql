CREATE DATABASE ss05_cntt8;
USE ss05_cntt8;
-- Tạo 1 bảng products gồm 6 cột 
-- (id, ten, gia, so luong, mo ta, ngay nhap)
CREATE TABLE products(
	pro_id VARCHAR(10) PRIMARY KEY,
    pro_name VARCHAR(255) NOT NULL,
    pro_price DECIMAL(12,2) NOT NULL CHECK(pro_price >= 0), -- 1111111111,22
	pro_quantity INT NOT NULL CHECK(pro_quantity >= 0),
    pro_description TEXT,
    pro_date DATE NOT NULL DEFAULT (CURRENT_DATE)
);
INSERT INTO products
VALUES ('P001', 'Chuot', 100000000, 10, null, default),
('P002', 'Ban phim', 20000000, 20, null, default),
('P003', 'Ti vi', 15000000, 40, null, default),
('P004', 'Laptop', 200000000, 15, null, default),
('P005', 'Tai nghe', 300000000, 20, null, default);
-- Alias đặt tên mới cho cột hoặc bảng bằng từ khóa AS
SELECT pro_name as 'Ten san pham', pro_price as 'Gia san pham'
FROM products as p;

SELECT pro_name, pro_price,
	CASE
		WHEN pro_price > 200000000 THEN 'Cao cap'
        WHEN pro_price between 150000000 and 200000000 THEN 'Trung binh'
        ELSE 'Cui bap'
	END as price_level
FROM products;	

SELECT pro_name, pro_price,
	CASE pro_price
		WHEN 300000000 THEN 'Cao cap'
        ELSE 'Cui bap'
	END as price_level
FROM products;
-- Lay ra danh sach san pham co ten la Chuot
SELECT *
FROM products
WHERE pro_name = 'CHUOT';
-- Lay ra sanh sach san pham co gia lon hon 150000000
SELECT *
FROM products
WHERE pro_price > 150000000;
-- Lay ra danh sach san pham co ngay khac ngay '2026-05-05'
SELECT *
FROM products 
WHERE pro_date <> '2026-05-05';
-- Lay ra danh sach san pham co ngay '2026-05-05' va gia lon hon 150000000
SELECT *
FROM products 
WHERE pro_date = '2026-05-05' and pro_price > 150000000;
-- Lay ra san pham co mo ta khac null va gia tien khac 150000000
SELECT *
FROM products 
WHERE pro_description is not null and pro_price <> 150000000;
-- Lay ra san pham co ten co chua 'im'
SELECT *
FROM products 
WHERE pro_name LIKE '%im';
-- Lay ra danh sach san pham co gia tien trong khoang 150000000 den 300000000
-- Va sap xep theo gia giam dan
SELECT *
FROM products
WHERE pro_price between 150000000 and 300000000
ORDER BY pro_price DESC;
-- Lay ds san pham co gia tien bang 300000000 va so luong lon hon 15
-- Sap xep tang dan theo gia tien, neu gia tien bang thi tang dan theo so luong
SELECT *
FROM products
WHERE pro_price = 300000000 and pro_quantity > 15
ORDER BY pro_price ASC, pro_quantity DESC
LIMIT 1;
-- Trang thu 1
SELECT *
FROM products
LIMIT 4 OFFSET 0;
-- Trang thu 2
SELECT *
FROM products
LIMIT 4 OFFSET 4;
-- Trang thu 3
SELECT *
FROM products
LIMIT 4 OFFSET 8;
-- Ung dung de phan trang
-- current_page => trang hien tai, count_page => So luong san pham tren 1 trang
-- start => vi tri bat dau cua trang, end =>. vi tri ket thuc cua trang
-- total_page = 3  tong so trang
-- count_page = 3
-- current_page = 2
-- start = (current_page - 1)*count_page = (2 - 1)*3 = 3
-- end = start + count_page - 1 = 5
-- Dung ngon ngu SQL de mo ta phan trang

-- OFFSET = (current_page - 1)*LIMIT = (2 - 1)*3 = 3
-- end = start + count_page - 1 = 5
/*
	if(current_page < 0){
		current_page = 1
	}
    if(OFFSET < 0){
		OFFSET = 0
	}
*/



