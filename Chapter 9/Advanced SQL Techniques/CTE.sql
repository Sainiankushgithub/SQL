USE SalesDB

-- Step 1 :  Find the total sales per customer (Standalone CTE ) 
WITH CTE_Order AS 
(
SELECT 
	CustomerID,
	SUM(Sales) AS TotalSale
FROM Sales.Orders
GROUP BY CustomerID
)
-- Step 2 : Find the last order	date for each customer (standalone CTE )
,CTE_Last_Order AS 
(
SELECT 
	CustomerID,
	MAX(OrderDate) AS Last_Order
FROM Sales.Orders
GROUP BY CustomerID
)
-- Step 3 : Rank Customer based on total sales per customer (NESTED CTE)
,CTE_Customer_Rank AS
(
SELECT 
	CustomerID,
	TotalSale,
	RANK() OVER(ORDER BY TotalSale DESC) Rank_Customer
FROM CTE_Order
)
-- Step 4 : Segment Customer based on their total sales 
,CTE_Customer_segment AS 
(
SELECT 
CustomerID,
TotalSale,
CASE WHEN TotalSale > 100 THEN 'High'
	 WHEN TotalSale > 80 THEN  'Medium'
	 ELSE 'Low'
END CustomerSegment
FROM CTE_Order
)
-- Main query
SELECT 
	c.CustomerID,
	c.FirstName,
	c.LastName,
	cts.TotalSale,
	clo.Last_Order,
	ccr.Rank_Customer,
	ccs.CustomerSegment
FROM Sales.Customers AS c
LEFT JOIN CTE_Order cts
ON c.CustomerID = cts.CustomerID
LEFT JOIN CTE_Last_Order clo
ON c.CustomerID = clo.CustomerID
LEFT JOIN CTE_Customer_Rank ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_segment ccs
ON ccs.CustomerID = c.CustomerID
ORDER BY ccr.TotalSale DESC

-- Rank the Customer based on their total sale per customer 
-- Without CTE 
SELECT 
	c.CustomerID,
	c.FirstName,
	c.LastName,
	COALESCE(o.TotalSale,0) AS TotalSale,
	RANK() OVER(ORDER BY TotalSale DESC) RankCustomerTotalSale
FROM Sales.Customers AS c
LEFT JOIN (
SELECT 
	CustomerID,
	SUM(Sales) AS TotalSale
FROM Sales.Orders
GROUP BY CustomerID
) AS o
ON c.CustomerID = o.CustomerID

-- With CTE 
WITH Sale_Customer AS 
(
SELECT 
	CustomerID,
	SUM(Sales) AS TotalSale
FROM Sales.Orders
GROUP BY CustomerID
)
SELECT 
	c.CustomerID,
	c.FirstName,
	c.LastName,
	sc.TotalSale,
	RANK() OVER(ORDER BY sc.TotalSale DESC) Rank_Sale
FROM Sales.Customers AS c
LEFT JOIN Sale_Customer sc 
ON c.CustomerID = sc.CustomerID


	

