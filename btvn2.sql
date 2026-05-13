use RikkeiClinicDB;

DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //

DELIMITER ;

CALL AddInventory(10, -5);
-- DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
	IF p_quantity <=0 THEN 
		SELECT 'Invalid quantity' AS 'ERROR MESSAGE';
    ELSE
		UPDATE Inventory
		SET stock_quantity = stock_quantity + p_quantity
		WHERE item_id = p_item_id;
        SELECT 'Update completed' AS 'COMPLETED MESSAGE';
     END IF;   
END //

DELIMITER ;

CALL AddInventory(10, 5);
SELECT * FROM Inventory;