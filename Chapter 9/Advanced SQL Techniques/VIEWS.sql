USE SalesDB;

SELECT * FROM Sales.Orders;
-- find the running total of sales for each month
-- Using CTE 
WITH CTE_Monthly_Summary AS(
SELECT 
	DATETRUNC(MONTH,OrderDate) orderDate,
	SUM(Sales) TotalSale,
	COUNT(OrderID) TotalOrders,
	SUM(Quantity) TotalQuantity
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH,OrderDate)
)
SELECT 
	orderDate,
	TotalSale,
	SUM(TotalSale) OVER(ORDER BY orderDate) RunningTotal
FROM CTE_Monthly_Summary;

-- Create a View and we can use it anywhere 
CREATE VIEW V_Monthly_Summary AS(
SELECT 
	DATETRUNC(MONTH,OrderDate) orderDate,
	SUM(Sales) TotalSale,
	COUNT(OrderID) TotalOrders,
	SUM(Quantity) TotalQuantity
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH,OrderDate)
)

SELECT 
	*,
	RANK() OVER(ORDER BY TotalSale) rank_
FROM V_Monthly_Summary;


-- Hide Complexity 
CREATE VIEW Sales.V_Order_Details AS (
SELECT
o.OrderID,
o.OrderDate,
p.Product,
p.Category,
COALESCE(c.FirstName,'') +''+ COALESCE(c.LastName,'') CustomerName,
c.Country CustomerCountry,
COALESCE(e.FirstName,'') +''+ COALESCE(e.LastName,'') SalesName,
e.Department,
o.Sales,
o.Quantity
FROM Sales.Orders o
LEFT JOIN Sales. Products p
ON p.ProductID = o.ProductID
LEFT JOIN Sales. Customers c
ON c.CustomerID = o.CustomerID
LEFT JOIN Sales. Employees e
ON e. EmployeeID = o.SalesPersonID
)

-- Provide a view for the EU sales Team that combines details from all tables and exclude data related to USA 
CREATE VIEW Sales.V_Order_Details_EU AS(
SELECT
o.OrderID,
o.OrderDate,
p.Product,
p.Category,
COALESCE(c.FirstName,'') +''+ COALESCE(c.LastName,'') CustomerName,
c.Country CustomerCountry,
COALESCE(e.FirstName,'') +''+ COALESCE(e.LastName,'') SalesName,
e.Department,
o.Sales,
o.Quantity
FROM Sales.Orders o
LEFT JOIN Sales. Products p
ON p.ProductID = o. ProductID
LEFT JOIN Sales. Customers c
ON c.CustomerID = o.CustomerID
LEFT JOIN Sales. Employees e
ON e. EmployeeID = o.SalesPersonID
WHERE c.Country != 'USA'
)