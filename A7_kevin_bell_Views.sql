-- Query for Part 1
SELECT 
    p.ProductName,
    c.CategoryName,
    o.OrderDate
FROM 
    Products p
JOIN 
    [Order Details] od ON p.ProductID = od.ProductID
JOIN 
    Orders o ON od.OrderID = o.OrderID
JOIN 
    Categories c ON p.CategoryID = c.CategoryID
WHERE 
    p.Discontinued = 0
    AND o.OrderDate BETWEEN '1997-01-01' AND '1997-03-31'
ORDER BY 
    c.CategoryName;


-- Create View for Part 2
CREATE VIEW [Order Details Extended Above Average] AS
SELECT 
    od.OrderID,
    od.ProductID,
    p.ProductName,
    od.UnitPrice,
    od.Quantity,
    od.Discount,
    CONVERT(money, (od.UnitPrice * od.Quantity) * (1 - od.Discount) / 100) * 100 AS ExtendedPrice
FROM 
    [Order Details] od
JOIN 
    Products p ON od.ProductID = p.ProductID
WHERE 
    CONVERT(money, (od.UnitPrice * od.Quantity) * (1 - od.Discount) / 100) * 100 > 
    (SELECT AVG(CONVERT(money, (UnitPrice * Quantity) * (1 - Discount) / 100) * 100) FROM [Order Details]);


-- Query to demonstrate the view
SELECT * FROM [Order Details Extended Above Average];
