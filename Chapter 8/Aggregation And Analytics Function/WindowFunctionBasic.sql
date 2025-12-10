USE SalesDB

-- SQL Task 
-- Find the total sales for each product 
-- Additionally provide details such order ID , order date 

SELECT 
* 
FROM Sales.Orders

SELECT 
	ProductID,
	OrderID,
	OrderDate,
	Sales,
	SUM(Sales) OVER(PARTITION BY ProductID)
FROM Sales.Orders

-- SQL Tassk 
-- Find the total sales accross all orders 
-- Additionally provide details such order id and order date 

SELECT 
	OrderID,
	OrderDate,
	Sales,
	SUM(Sales) OVER() TotalSale
FROM Sales.Orders


-- SQL Task 
-- Find the total sales for each combination of product and order status,
-- Additionally provide detail such order id and order date

SELECT 
	OrderID,
	OrderDate,
	OrderStatus,
	ProductID,
	Sales,
	SUM(Sales) OVER(PARTITION BY ProductID , OrderStatus) TotalSales_Product_OrderStatus
FROM Sales.Orders

-- SQL TASK 
-- Rank each order based on their sales from highest to lowest 
-- Additionally provide details such order id and order date 

SELECT 
	OrderID,
	OrderDate,
	Sales,
    RANK() OVER(ORDER BY Sales DESC)
FROM Sales.Orders

-- SQL Task 

SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING)
FROM Sales.Orders

-- NOTE : 
-- ORDER BY ALWAYS USES A FRAME IN A WINDOW FUNCTION 
-- DEAFULT ORDER : ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW 

SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate)
FROM Sales.Orders

-- Above query is simillar to this one
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
FROM Sales.Orders



-- SQL Task 
-- Find the total Sales for each orderStatus , 
-- only for two products 101 and 102 

SELECT 
	OrderID,
	OrderStatus,
	ProductID,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus)
FROM Sales.Orders
WHERE ProductID = 101 OR ProductID= 102
-- WHERE ProductID IN (101,102);

-- SQL Task 
-- Rank() Customer based on their totalSales

SELECT 
	CustomerID,
	SUM(Sales) TotalSales,
	RANK() OVER(ORDER BY SUM(Sales) DESC)
FROM Sales.Orders
GROUP BY CustomerID


SELECT
	CustomerID,
	OrderId,
	OrderStatus,
	ProductID,
	Sales,
	SUM(Sales) OVER(PARTITION BY CustomerID) TotalSales
FROM Sales.Orders
ORDER BY TotalSales

