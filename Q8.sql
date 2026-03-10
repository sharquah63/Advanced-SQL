CREATE VIEW vw_ProductPrice AS
SELECT ProductID, ProductName, Price
FROM Products;

UPDATE vw_ProductPrice 
SET Price = 1300 
WHERE ProductID = 1;
