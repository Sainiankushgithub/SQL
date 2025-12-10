/*
Aggregation function 

*/

USE SalesDB

SELECT 
	COUNT(*) TotalSales
FROM Sales.Orders

-- SQL TASK
-- Find the total number of orders 
-- Find the total numbers of orders for each customer
-- Additionally provide the details such order id and order date 

SELECT 
	OrderID,
	OrderDate,
	CustomerID,
	COUNT(1) OVER() TotalOrders,
	COUNT(1) OVER(PARTITION BY CustomerID) TotalOrdersByCustomer
FROM Sales.Orders

-- Find the total number of Customers 
-- Additonally provide all customer's details 

SELECT 
	*,
	COUNT(1) OVER() TotatCustomers
FROM Sales.Customers


-- Find the total number of scores for the customers 
SELECT
	*,
	COUNT(Score) OVER() TotalNumberOfScore
FROM Sales.Customers

-- SUM 

-- SQL Task 
-- Find the total sales accross all orders and 
-- Find the total sales for each product 
-- Additionally provide detail such order ID and order date 

SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	SUM(Sales) OVER() TotalSales,
	SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesProduct
FROM Sales.orders

-- Find the percentage contribution of each product's sales to the total sales 

SELECT
	OrderID,
	ProductID,
	Sales,
	SUM(Sales) OVER() TotalSales,
	ROUND(CAST(Sales AS FLOAT) / SUM(Sales) OVER() * 100,2) PerSalePercentage
FROM Sales.Orders


-- AVERAGE 

-- Find the average sales across all the orders and 
-- Find the average sales across each product 

SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(Sales) OVER() Avg_Sale,
	AVG(Sales) OVER(PARTITION BY ProductID) AvgProductSales 
FROM Sales.Orders

-- Find the average score of customers 
-- Additionally, Provide detail such as CustomerID, and last name

SELECT 
	CustomerID,
	LastName,
	Score,
	AVG(COALESCE(Score,0)) OVER() Avg_score
FROM Sales.Customers

-- find all orders where sales are hihger than the average sale across all orders 
SELECT
	*
FROM(SELECT 
		OrderID,
		ProductID,
		Sales,
		AVG(Sales) OVER() Avg_sale
FROM Sales.Orders
)t 
WHERE Sales > Avg_sale

-- MIN / MAX

-- SQL Task 
-- Find the lowest and highest sale across all orders and 
-- Find the highest and lowest sales for each product

SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	MIN(Sales) OVER() MinSale,
	MAX(SaleS) OVER() MaxSale,
	MIN(Sales) OVER(PARTITION BY ProductID) MinSaleByProduct,
	MAX(Sales) OVER(PARTITION BY ProductID) MaxSaleByProduct
FROM Sales.Orders

-- show the employees with the highest salaries 
SELECT
	*
FROM(
SELECT 
	*,
	MAX(Salary) OVER() HighestSalary
FROM Sales.Employees
)t 
WHERE Salary = HighestSalary

-- Calculate the moving average of sales product over time 
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(Sales) OVER(PARTITION BY ProductID) AvgByProduct,
	AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate)MovingAvg
FROM Sales.Orders

-- Calculte moving average of sales for each product over time , including only the next order 
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate
					ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) MovingAvg
FROM Sales.Orders

