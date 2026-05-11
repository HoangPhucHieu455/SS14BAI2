-- Bước 1: Trừ tiền trong ví

--

DELIMITER //

CREATE PROCEDURE PayHospitalFee(IN p_patient_id INT, IN p_amount DECIMAL(18,2))
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION 
BEGIN 
ROLLBACK ;
END;
END //
CREATE TRANSACTION
--
UPDATE Wallets SET balance = balance - p_amount WHERE patient_id = p_patient_id;
UPDATE Patient_Invoices SET total_due = total_due - p_amount WHERE patient_id = p_patient_id;
COMMIT ;


DELIMITER ;

CALL PayHospitalFree;
-- lỗi logic khi việc sủ dụng báo lỗi nhưng không cộng tiền vào tài khoản vào tài khoản nhận và vẫn mất đi số tiền của nguòi gửi
DELIMITER //

CREATE TRANSACTION
--
UPDATE Wallets SET balance = balance - p_amount WHERE patient_id = p_patient_id;
UPDATE Patient_Invoices SET total_due = total_due - p_amount WHERE patient_id = p_patient_id;
COMMIT ;
ROLLBACK;

DELIMITER ;