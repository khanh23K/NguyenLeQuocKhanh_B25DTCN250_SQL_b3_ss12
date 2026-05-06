USE ss11;

DELIMITER $$

CREATE PROCEDURE CalculateDischargeFee(
    IN p_price DECIMAL(10, 2),        -- Thêm tiền tố p_ để phân biệt với tên cột nếu có
    IN p_patient_type VARCHAR(100),
    OUT v_final_price DECIMAL(10, 2), -- v_ đại diện cho value/variable đầu ra
    OUT v_status_message VARCHAR(100)
)
BEGIN
    -- 1. Kiểm tra chi phí đầu vào
    IF p_price < 0 THEN
        SET v_final_price = 0;
        SET v_status_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        -- 2. Phân loại diện bệnh nhân bằng CASE
        CASE p_patient_type
            WHEN 'BHYT' THEN 
                SET v_final_price = p_price * 0.2;
            WHEN 'VIP' THEN 
                SET v_final_price = p_price * 0.9;
            WHEN 'THUONG' THEN 
                SET v_final_price = p_price;
            ELSE 
                SET v_final_price = p_price; -- Mặc định nếu nhập sai loại BN
        END CASE;

        -- 3. Thông báo thành công
        SET v_status_message = 'Tính toán thành công';
    END IF;
END $$

DELIMITER ;