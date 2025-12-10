USE SalesDB
-- LEAD() 
-- LLAG()

-- Analyze the month over month performance by finding the percentage
-- change in sales between the current and previous months 
SELECT 
	*,
	CurrentMonthSales - PreviousMonthSales AS Mom_change,
	ROUND(CAST((CurrentMonthSales - PreviousMonthSales) AS FLOAT)/PreviousMonthSales * 100,1) AS Mom_Per
FROM(
SELECT
	MONTH(OrderDate) OrderMonth,
	SUM(Sales) CurrentMonthSales,
	LAG(SUM(Sales)) OVER(ORDER BY MONTH(OrderDate)) PreviousMonthSales
FROM Sales.Orders
GROUP BY 
	MONTH(OrderDate)
)t

-- SQL TASK 
-- In order to analyze customer loyatly ,
-- rank customer based on the average days between their orders 
SELECT
	CustomerID,
	AVG(COALESCE(DaysUntilNextOrder,0)) Avg_days,
	RANK() OVER(ORDER BY AVG(COALESCE(DaysUntilNextOrder,0))) avg_rank
FROM(
SELECT 
	OrderID,
	CustomerID,
	OrderDate,
	LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)NextOrder,
	DATEDIFF(DAY,OrderDate,LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)) DaysUntilNextOrder
FROM Sales.Orders
)t
GROUP BY 
	CustomerID

-- Find the highest and lowest sales for each product 

-- Window function
SELECT 
	OrderID,
	ProductID,
	Sales,
	MIN(Sales) OVER(PARTITION BY ProductID)LowestSale,
	MAX(Sales) OVER(PARTITION BY ProductID)HighestSale
FROM Sales.Orders

-- Group by 
SELECT
	ProductID,
	MIN(Sales)LowestSale,
	MAX(Sales)LowestSale
FROM Sales.Orders
GROUP BY ProductID

-- Using FIRST_VALUE & LAST_VALUE
SELECT
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) LowestSale,
	LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales 
						   ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) HighestSale,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC)HighestSaleUsingFirstValue
FROM Sales.Orders
		
