CREATE DATABASE IF NOT EXISTS shop_db;
USE shop_db;

DROP TABLE IF EXISTS Orders; 

CREATE TABLE Orders (
    order_id      INT           PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100)  NOT NULL,
    amount        DECIMAL(10,2),
    status        VARCHAR(50),
    fail_reason   VARCHAR(50), 
    created_at    DATETIME      DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Orders (customer_name, amount, status, fail_reason) VALUES
('Nguyen Van A',  250000, 'FAILED',  'KHACH_HUY'),
('Tran Thi B',    180000, 'FAILED',  'QUAN_DONG_CUA'),
('Le Van C',      320000, 'FAILED',  'KHONG_CO_TAI_XE'),
('Pham Thi D',    95000,  'FAILED',  'BOM_HANG'),
('Hoang Van E',   410000, 'SUCCESS',  NULL),
('Nguyen Thi F',  75000,  'FAILED',  'KHACH_HUY'),
('Do Van G',      500000, 'SUCCESS',  NULL),
('Bui Thi H',     130000, 'FAILED',  'BOM_HANG'),
('Vo Van I',      220000, 'FAILED',  'QUAN_DONG_CUA'),
('Dang Thi J',    310000, 'SUCCESS',  NULL);


-- Dùng OR liên tiếp
-- Nhược: lặp tên cột, thêm lý do mới phải thêm 1 dòng OR

SELECT order_id, customer_name, amount, fail_reason
FROM Orders
WHERE fail_reason = 'KHACH_HUY'
   OR fail_reason = 'QUAN_DONG_CUA'
   OR fail_reason = 'KHONG_CO_TAI_XE'
   OR fail_reason = 'BOM_HANG';

-- Dùng IN (...)
--  ngắn gọn, dễ mở rộng, MySQL tối ưu tốt hơn OR

SELECT order_id, customer_name, amount, fail_reason
FROM Orders
WHERE fail_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');


SELECT order_id, customer_name, amount, fail_reason, created_at
FROM Orders
WHERE fail_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
ORDER BY created_at DESC; 


-- Thêm index cho fail_reason → MySQL dùng index scan thay vì full table scan
CREATE INDEX idx_orders_fail_reason ON Orders (fail_reason);

-- Kiểm tra query plan sau khi có index (type nên là 'range' hoặc 'ref')
EXPLAIN SELECT order_id, customer_name, amount, fail_reason
FROM Orders
WHERE fail_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');