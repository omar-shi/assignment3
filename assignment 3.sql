USE Northwind;

-- Task 1 - Data Manipulation (DML)

-- Task 1.1
UPDATE Products
SET UnitPrice = UnitPrice * 1.10
WHERE CategoryID = 8;

-- Task 1.2
INSERT INTO Shippers (CompanyName, Phone)
VALUES ('FastTrack Delivery', '(503) 555-1234');

-- Task 1.3
DELETE FROM Shippers
WHERE CompanyName = 'FastTrack Delivery';

-- Task 2 - Scalar Functions & Filtering

-- Task 2.1
SELECT
    UPPER(ContactName) AS FullName,
    STUFF(Phone, 1, 4, '****') AS Phone
FROM Customers;

-- Task 2.2
SELECT
    DATEDIFF(DAY, OrderDate, ShippedDate) AS ProcessingDays
FROM Orders
WHERE ShipCountry = 'France';

-- Task 2.3
SELECT
    SUBSTRING(ContactName, 1, CHARINDEX(' ', ContactName) - 1) AS FirstName
FROM Customers;

-- Task 3 - Aggregations, GROUP BY, & HAVING

-- Task 3.1
SELECT
    ProductID,
    SUM(Quantity * UnitPrice * (1 - Discount)) AS TotalRevenue
FROM [Order Details]
GROUP BY ProductID;

-- Task 3.2
SELECT
    Categories.CategoryName,
    COUNT(Products.ProductID) AS ProductCount
FROM Categories
INNER JOIN Products
    ON Categories.CategoryID = Products.CategoryID
GROUP BY Categories.CategoryName;

-- Task 3.3
SELECT
    CustomerID
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) > 15;
