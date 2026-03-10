DELIMITER //
CREATE PROCEDURE GetProductsByCategory(IN catName VARCHAR(50))
BEGIN
  SELECT ProductID, ProductName, Category, Price 
  FROM Products 
  WHERE Category = catName;
END //
DELIMITER ;
