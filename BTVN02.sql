create database ss10;
use ss10;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    age INT,
    address VARCHAR(255)
);

-- 1. Tạo script giả lập: Tạo bảng Patients và viết một 
-- Procedure để chèn 500.000 dòng dữ liệu mẫu.
-- (Đề cho)
DELIMITER //
CREATE PROCEDURE seed_patients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 5000 DO
        INSERT INTO patients (full_name, phone, age, address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL seed_patients();
SELECT COUNT(*) FROM patients;

SELECT * FROM patients;

-- 2. Đo lường tốc độ truy vấn: Thực hiện câu lệnh SELECT 
-- tìm kiếm theo Phone trước và sau khi đánh Index. 
-- Sử dụng EXPLAIN để phân tích cách Database vận hành.

-- Truoc khi phone co index
explain
select * from patients
where phone = '0904997';
-- quet toan bo bang vi type = all

-- Tao index cho phone
create index idx_phone_patients
on patients (phone);

-- Sau khi co index
explain
select * from patients
where phone = '0904997';
-- type = ref trả về dữ liệu kèm theo key idx_phone_patients
-- chỉ có 1 hàng đc tìm kiếm
-- nhưng lại phải truy ngược về bảng gốc để tìm dữ liệu tương ứng khác