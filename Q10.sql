CREATE TABLE ProductArchive (
  ProductID INT,
  ProductName VARCHAR(100),
  Category VARCHAR(50),
  Price DECIMAL(10,2),
  DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER trg_ProductArchive
AFTER DELETE ON Products
FOR EACH ROW
INSERT INTO ProductArchive (ProductID, ProductName, Category, Price)
VALUES (OLD.ProductID, OLD.ProductName, OLD.Category, OLD.Price);