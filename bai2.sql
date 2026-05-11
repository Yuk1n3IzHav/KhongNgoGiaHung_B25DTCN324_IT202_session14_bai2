USE RikkeiClinicDB;
-- Phân tích: 
-- Việc bệnh nhân bị mất giường đã vi phạm tính chất Atomicity dẫn đến giao dịch phải được thực hiện toàn bộ hoặc không thực hiện gì cả
DELIMITER //

CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
    UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;

    UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
END //

DELIMITER ;
CALL TransferBed(1, 201);

-- Sửa chữa mã nguồn
DELIMITER //

CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;
    START TRANSACTION;

    UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;

    UPDATE Beds SET patient_id = p_patient_id  WHERE bed_id = p_new_bed_id;
    COMMIT;
END //

DELIMITER ;
CALL TransferBed(1, 201);

SELECT bed_id, patient_id FROM Beds;