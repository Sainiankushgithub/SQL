SELECT 
	DATENAME(MONTH,orderDate) OrderMonth,
	COUNT(1) TotalOrders
INTO Sales.MonthlyOrders
FROM Sales.Orders
GROUP BY DATENAME(MONTH,orderDate)

SELECT * FROM Sales.MonthlyOrders

DROP TABLE Sales.MonthlyOrders