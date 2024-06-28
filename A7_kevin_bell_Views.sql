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
