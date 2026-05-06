DELIMITER $$ 

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
END $$ 
-- Lỗi : ko kiểm tra dữ liệu quản lý --> cộng số âm thì sai 
-- Cách sửa :
drop procedure AddInventory
delimiter $$ 
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id and p_quantity > 0;
END $$ 
END $$ 