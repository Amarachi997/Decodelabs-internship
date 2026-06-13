USE [Decolabs_Week 3];
GO

SELECT *
FROM dbo.DecoLabs_Orders;

-- TOTAL ORDER
SELECT COUNT(*) AS TotalOrders
FROM dbo.DecoLabs_Orders;

--TOTAL REVENUE
SELECT ROUND(SUM(TotalPrice), 2) AS TotalRevenue
FROM dbo.DecoLabs_Orders;

--AVERAGE ORDER VALUE
SELECT ROUND(AVG(TotalPrice), 2) AS AverageOrderValue
FROM dbo.DecoLabs_Orders;

--REVENUE BY PRODUCT (GROUP BY + ORDER BY)
SELECT Product,
	   ROUND(SUM(TotalPrice), 2) AS TotalRevenue
FROM dbo.DecoLabs_Orders
GROUP BY Product
ORDER BY TotalRevenue DESC;

--REVENUE BY PAYMENT METHOD
SELECT PaymentMethod,
	   ROUND(SUM(TotalPrice), 2) AS TotalRevenue
FROM dbo.DecoLabs_Orders
GROUP BY PaymentMethod
ORDER BY TotalRevenue DESC;

--ORDER STATUS ANALYSIS
SELECT OrderStatus,
	   COUNT(OrderID) AS TotalOrders
FROM dbo.DecoLabs_Orders
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;

--REVENUE BY YEAR
SELECT YEAR([Date]) AS SalesYear,
       ROUND(SUM(TotalPrice), 2) AS TotalRevenue
FROM dbo.DecoLabs_Orders
GROUP BY YEAR([Date])
ORDER BY TotalRevenue DESC;

--SHIPPED ORDERS BY PRODUCT
SELECT Product,
	   ROUND(SUM(Quantity * UnitPrice), 2) AS TotalRevenue,
	   SUM(Quantity) AS TotalUnitsSold,
	   COUNT(OrderID) AS TotalOrders
FROM dbo.DecoLabs_Orders
WHERE OrderStatus = 'Shipped'
GROUP BY Product
ORDER BY TotalRevenue DESC;
