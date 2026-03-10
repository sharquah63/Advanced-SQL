CREATE VIEW vwCategorySummary AS
SELECT 
  Category,
  COUNT(*) AS TotalProducts,
  ROUND(AVG(Price), 2) AS AveragePrice
FROM Products
GROUP BY Category;