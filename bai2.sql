USE  RikkeiClinicDB1;

DELIMITER //

CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN

UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;

-- Thao tắc 2: Gán giường mới
UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
END //

DELIMITER ;
/*KHI ĐANG THỰC HIỆN CÂU LỆNH ĐẦU TIÊN MÀ BỊ LỖI SẼ GÂY RA VIỆC BỆNH DÙ ĐẪ ĐƯỢC XÓA KHỎI
 GIƯỜNG CŨ NHƯNG LẠI KHÔNG CÓ GIƯỜNG MỚI VIỆC NÀY LÀ MỘT LỖI LOGIC NGHIÊM TRỌNG */
DROP PROCEDURE  IF EXISTS TransferBed ;

DELIMITER //
CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)


BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION 
ROLLBACK  ;
END ;
CREATE TRANSACTION 
UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id; 
UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = new_bed_id ;
COMMIT;
END //
DELIMITER ;