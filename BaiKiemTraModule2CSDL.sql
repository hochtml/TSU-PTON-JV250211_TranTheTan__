CREATE SCHEMA module2CSDL_sql;
USE module2CSDL_sql;
-- Bảng Customer
CREATE TABLE customers (
customer_id VARCHAR(5) PRIMARY KEY,
customer_full_name VARCHAR(100),
customer_email VARCHAR (100) UNIQUE,
customer_phone VARCHAR (15),
customer_address VARCHAR (255)
);
-- Bảng Room
CREATE TABLE rooms (
    room_id VARCHAR(5) PRIMARY KEY,
    room_type VARCHAR(50),
    room_price DECIMAL(10 , 2 ),
    room_status VARCHAR(20),
    room_area INT
);
-- Bảng Booking
CREATE TABLE bookings (
booking_id INT PRIMARY KEY,
customer_id VARCHAR(5),
room_id VARCHAR(5),
check_in_date DATE,
check_out_date DATE,
total_amount DECIMAL(10, 2),
FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);
-- Bảng Payment
CREATE TABLE payments (
payment_id INT PRIMARY KEY AUTO_INCREMENT,
booking_id INT,
payment_method VARCHAR (50),
payment_date DATE,
payment_amount DECIMAL (10,2),
FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

INSERT INTO customers 
(customer_id, customer_full_name, customer_email, customer_phone, customer_address)
VALUES 
('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0912345678', 'Hanoi, Vietnam'),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0923456789', 'Ho Chi Minh, Vietnam'),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0934567890', 'Danang, Vietnam'),
('C004', 'Pham Hoang Nam', 'nam.pham@example.com', '0945678901', 'Hue, Vietnam'),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0956789012', 'Hai Phong, Vietnam'),
('C006', 'Nguyen Thi Lan', 'lan.nguyen@example.com', '0967890123', 'Quang Ninh, Vietnam'),
('C007', 'Bui Minh Tuan', 'tuan.bui@example.com', '0978901234', 'Bac Giang, Vietnam'),
('C008', 'Pham Quang Hieu', 'hieu.pham@example.com', '0989012345', 'Quang Nam, Vietnam'),
('C009', 'Le Thi Lan', 'lan.le@example.com', '0990123456', 'Da Lat, Vietnam'),
('C010', 'Nguyen Thi Mai', 'mai.nguyen@example.com', '0901234567', 'Can Tho, Vietnam');
INSERT INTO rooms (room_id, room_type, room_price, room_status, room_area)
VALUES 
('R001', 'Single', 100.0,'Available',25),
('R002', 'Double',150.0,'Booked',40),
('R003', 'Suite',250.0,'Available',60),
('R004', 'Single',120.0,'Booked',30),
('R005', 'Double',160.0,'Available',35);
INSERT INTO bookings 
(booking_id, customer_id, room_id, check_in_date, check_out_date, total_amount)
VALUES
(1, 'C001', 'R001', '2025-03-01', '2025-03-05', 400.0),
(2, 'C002', 'R002', '2025-03-02', '2025-03-06', 600.0),
(3, 'C003', 'R003', '2025-03-03', '2025-03-07', 1000.0),
(4, 'C004', 'R004', '2025-03-04', '2025-03-08', 480.0),
(5, 'C005', 'R005', '2025-03-05', '2025-03-09', 800.0),
(6, 'C006', 'R001', '2025-03-06', '2025-03-10', 400.0),
(7, 'C007', 'R002', '2025-03-07', '2025-03-11', 600.0),
(8, 'C008', 'R003', '2025-03-08', '2025-03-12', 1000.0),
(9, 'C009', 'R004', '2025-03-09', '2025-03-13', 480.0),
(10, 'C010', 'R005', '2025-03-10', '2025-03-14', 800.0);
INSERT INTO payments 
(payment_id, booking_id, payment_method, payment_date, payment_amount)
VALUES
(1, 1, 'Cash', '2025-03-05', 400.0),
(2, 2, 'Credit Card', '2025-03-06', 600.0),
(3, 3, 'Bank Transfer', '2025-03-07', 1000.0),
(4, 4, 'Cash', '2025-03-08', 480.0),
(5, 5, 'Credit Card', '2025-03-09', 800.0),
(6, 6, 'Bank Transfer', '2025-03-10', 400.0),
(7, 7, 'Cash', '2025-03-11', 600.0),
(8, 8, 'Credit Card', '2025-03-12', 1000.0),
(9, 9, 'Bank Transfer', '2025-03-13', 480.0),
(10, 10, 'Cash', '2025-03-14', 800.0);

-- 3. Cập nhật dữ liệu (8 điểm) Viết câu lệnh UPDATE để cập nhật lại total_amount 
-- trong bảng Booking theo công thức: total_amount = room_price * (số ngày lưu trú).
UPDATE bookings b
JOIN rooms r ON b.room_id = r.room_id
SET b.total_amount = r.room_price * 
                     DATEDIFF(b.check_out_date, b.check_in_date)
WHERE r.room_status = 'Booked'
AND b.check_in_date < CURDATE();

-- 4 Viết câu lệnh DELETE để xóa các thanh toán trong bảng Payment nếu:
  -- Phương thức thanh toán (payment_method) là "Cash".
  -- Và tổng tiền thanh toán (payment_amount) nhỏ hơn 500.
DELETE FROM payments
WHERE payment_method = 'Cash'
AND payment_amount < 500;

-- 5. Lấy thông tin khách hàng gồm mã khách hàng, họ tên, email, số điện thoại và địa chỉ được sắp xếp theo họ tên khách hàng tăng dần.
SELECT customer_id,
       customer_full_name,
       customer_email,
       customer_phone,
       customer_address
FROM customers
ORDER BY customer_full_name ASC;

-- 6 Lấy thông tin các phòng khách sạn gồm mã phòng, loại phòng, giá phòng và diện tích phòng, sắp xếp theo giá phòng giảm dần
SELECT room_id,
       room_type,
       room_price,
       room_area
FROM rooms
ORDER BY room_price DESC;

-- 7 Lấy thông tin khách hàng và phòng khách sạn đã đặt, gồm mã khách hàng, họ tên khách hàng, mã phòng, ngày nhận phòng và ngày trả phòng.
SELECT c.customer_id,
       c.customer_full_name,
       b.room_id,
       b.check_in_date,
       b.check_out_date
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id;
-- 8   Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng, gồm mã khách hàng, họ tên khách hàng, 
    -- phương thức thanh toán và số tiền thanh toán, sắp xếp theo số tiền thanh toán giảm dần.  
SELECT c.customer_id,
       c.customer_full_name,
       p.payment_method,
       p.payment_amount
FROM payments p
JOIN bookings b ON p.booking_id = b.booking_id
JOIN customers c ON b.customer_id = c.customer_id
ORDER BY p.payment_amount DESC;

-- 9 Lấy thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp theo tên khách hàng.
SELECT *
FROM customers
ORDER BY customer_full_name
LIMIT 1, 3;

-- 10 Lấy danh sách khách hàng đã đặt ít nhất 2 phòng và có tổng số tiền thanh toán trên 1000,
--    gồm mã khách hàng, họ tên khách hàng và số lượng phòng đã đặt.
SELECT c.customer_id,
       c.customer_full_name,
       COUNT(b.booking_id) AS total_rooms
FROM customers c
JOIN bookings b ON c.customer_id = b.customer_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY c.customer_id, c.customer_full_name
HAVING COUNT(b.booking_id) >= 2
AND SUM(p.payment_amount) > 1000;

-- 11 Lấy danh sách các phòng có tổng số tiền thanh toán dưới 1000 và có ít nhất 3 khách hàng đặt, 
--    gồm mã phòng, loại phòng, giá phòng và tổng số tiền thanh toán.
SELECT r.room_id,
       r.room_type,
       r.room_price,
       SUM(p.payment_amount) AS total_payment
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY r.room_id, r.room_type, r.room_price
HAVING SUM(p.payment_amount) < 1000
AND COUNT(DISTINCT b.customer_id) >= 3;

-- 12  Lấy danh sách các khách hàng có tổng số tiền thanh toán lớn hơn 1000,
--     gồm mã khách hàng, họ tên khách hàng, mã phòng, tổng số tiền thanh toán.
SELECT c.customer_id,
       c.customer_full_name,
       b.room_id,
       SUM(p.payment_amount) AS total_payment
FROM customers c
JOIN bookings b ON c.customer_id = b.customer_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY c.customer_id, c.customer_full_name, b.room_id
HAVING SUM(p.payment_amount) > 1000;

-- 13 Lấy danh sách các khách hàng Mmã KH, Họ tên, Email, SĐT) có họ tên chứa chữ "Minh" hoặc địa chỉ (address) ở "Hanoi". 
--    Sắp xếp kết quả theo họ tên tăng dần.
SELECT customer_id,
       customer_full_name,
       customer_email,
       customer_phone
FROM customers
WHERE customer_full_name LIKE '%Minh%'
OR customer_address LIKE '%Hanoi%'
ORDER BY customer_full_name ASC;

-- 14 Lấy danh sách tất cả các phòng (Mã phòng, Loại phòng, Giá), sắp xếp theo giá phòng giảm dần.
--  Hiển thị 5 phòng tiếp theo sau 5 phòng đầu tiên (tức là lấy kết quả của trang thứ 2, biết mỗi trang có 5 phòng).
SELECT room_id,
       room_type,
       room_price
FROM rooms
ORDER BY room_price DESC
LIMIT 5 OFFSET 5;

-- Phan 3
-- 15 	
CREATE VIEW view_room_customer_before_20250310 AS
SELECT r.room_id,
       r.room_type,
       c.customer_id,
       c.customer_full_name
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
JOIN customers c ON b.customer_id = c.customer_id
WHERE b.check_in_date < '2025-03-10';
		
-- 16 

-- PHẦN 4: Tạo Trigger
-- 17 tạo một trigger check_insert_booking 
 DELIMITER //

CREATE TRIGGER check_insert_booking
BEFORE INSERT ON bookings
FOR EACH ROW
BEGIN
    IF NEW.check_in_date > NEW.check_out_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ngay dat phong khong the sau ngay tra phong duoc !';
    END IF;
END //

DELIMITER ;
-- 18 trigger có tên là update_room_status_on_booking
DELIMITER //

CREATE TRIGGER update_room_status_on_booking
AFTER INSERT ON bookings
FOR EACH ROW
BEGIN
    UPDATE rooms
    SET room_status = 'Booked'
    WHERE room_id = NEW.room_id;
END //

DELIMITER ;

-- PHẦN 5: Tạo Store Procedure


-- 19  Viết store procedure có tên add_customer 
-- để thêm mới một khách hàng với đầy đủ các thông tin cần thiết.
DELIMITER //
CREATE PROCEDURE add_customer (
    IN p_customer_id VARCHAR(10),
    IN p_customer_full_name VARCHAR(100),
    IN p_customer_email VARCHAR(100),
    IN p_customer_phone VARCHAR(20),
    IN p_customer_address VARCHAR(200)
)
BEGIN
    INSERT INTO customers (
        customer_id,
        customer_full_name,
        customer_email,
        customer_phone,
        customer_address
    )
    VALUES (
        p_customer_id,
        p_customer_full_name,
        p_customer_email,
        p_customer_phone,
        p_customer_address
    );
END //
DELIMITER ;

-- 20 Hãy tạo một Stored Procedure  có tên là add_payment 
-- để thực hiện việc thêm một thanh toán mới cho một lần đặt phòng.
DELIMITER //
CREATE PROCEDURE add_payment (
    IN p_booking_id INT,
    IN p_payment_method VARCHAR(50),
    IN p_payment_amount DECIMAL(10,2),
    IN p_payment_date DATE
)
BEGIN
    INSERT INTO payments (
        booking_id,
        payment_method,
        payment_amount,
        payment_date
    )
    VALUES (
        p_booking_id,
        p_payment_method,
        p_payment_amount,
        p_payment_date
    );
END //
DELIMITER ;