/* ============================================================
   Sample analytical queries for ShopDB
   ------------------------------------------------------------
   Not required by the WinForms app - included to demonstrate
   reporting-style SQL (joins, aggregation, a stored procedure)
   on top of the schema in schema.sql. Run schema.sql first.
   ============================================================ */

USE ShopDB;
GO

-- 1) Every order with the customer's name and how many items it has
SELECT
    o.OrderId,
    c.FirstName + N' ' + c.LastName AS Customer,
    o.OrderDate,
    o.Status,
    o.TotalAmount,
    COUNT(od.OrderDetailId) AS ItemCount
FROM Orders o
JOIN Customers c   ON c.CustomerId = o.CustomerId
LEFT JOIN OrderDetails od ON od.OrderId = o.OrderId
GROUP BY o.OrderId, c.FirstName, c.LastName, o.OrderDate, o.Status, o.TotalAmount
ORDER BY o.OrderDate DESC;
GO

-- 2) Revenue by product category
SELECT
    cat.CategoryName,
    SUM(od.Quantity * od.UnitPrice) AS Revenue,
    SUM(od.Quantity)                AS UnitsSold
FROM OrderDetails od
JOIN Products p    ON p.ProductId = od.ProductId
JOIN Categories cat ON cat.CategoryId = p.CategoryId
GROUP BY cat.CategoryName
ORDER BY Revenue DESC;
GO

-- 3) Best-selling products by quantity
SELECT TOP 5
    p.ProductName,
    SUM(od.Quantity) AS UnitsSold,
    SUM(od.Quantity * od.UnitPrice) AS Revenue
FROM OrderDetails od
JOIN Products p ON p.ProductId = od.ProductId
GROUP BY p.ProductName
ORDER BY UnitsSold DESC;
GO

-- 4) Customers who have never placed an order (anti-join)
SELECT c.CustomerId, c.FirstName, c.LastName
FROM Customers c
LEFT JOIN Orders o ON o.CustomerId = c.CustomerId
WHERE o.OrderId IS NULL;
GO

/* ---------------- Stored procedure ---------------- */

CREATE OR ALTER PROCEDURE usp_GetOrderTotal
    @OrderId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        @OrderId AS OrderId,
        SUM(Quantity * UnitPrice) AS ComputedTotal
    FROM OrderDetails
    WHERE OrderId = @OrderId;
END
GO

-- Example call:
-- EXEC usp_GetOrderTotal @OrderId = 1;
