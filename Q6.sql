INSERT INTO Products VALUES
(1, 'Keyboard', 'Electronics', 1200),
(2, 'Mouse', 'Electronics', 800),
(3, 'Chair', 'Furniture', 2500),
(4, 'Desk', 'Furniture', 5500);

INSERT INTO Sales VALUES
(1, 1, 4, '2024-01-05'),
(2, 2, 10, '2024-01-06'),
(3, 3, 2, '2024-01-10'),
(4, 4, 1, '2024-01-11');

WITH ProductRevenue AS (
  SELECT 
    p.ProductID, 
    p.ProductName, 
    p.Price, 
    SUM(s.Quantity) AS TotalQuantity,
    (p.Price * SUM(s.Quantity)) AS Revenue
  FROM Products p
  JOIN Sales s ON p.ProductID = s.ProductID
  GROUP BY p.ProductID, p.ProductName, p.Price
)
SELECT * FROM ProductRevenue WHERE Revenue > 3000;