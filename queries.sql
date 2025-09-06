
-- Total spend per customer
SELECT c.Name, SUM(p.Price * o.Qty) AS TotalSpent
FROM Orders o
JOIN Customers c ON c.CustomerID = o.CustomerID
JOIN Products p ON p.ProductID = o.ProductID
GROUP BY c.Name
ORDER BY TotalSpent DESC;

-- Top product by revenue
SELECT p.ProductName, SUM(p.Price * o.Qty) AS Revenue
FROM Orders o
JOIN Products p ON p.ProductID = o.ProductID
GROUP BY p.ProductName
ORDER BY Revenue DESC
LIMIT 1;

-- Orders on a given day
SELECT * FROM Orders WHERE OrderDate = '2025-08-13';
