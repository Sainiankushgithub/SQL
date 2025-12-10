USE SalesDB

-- Rank the order based on their sales from highest to lowest 
SELECT 
	OrderID,
	ProductID,
	Sales,
	ROW_NUMBER() OVER(ORDER BY Sales DESC) SalesRank_Row,
	RANK()       OVER(ORDER BY Sales DESC) SalesRank_Rank,
	DENSE_RANK() OVER(ORDER BY Sales DESC) SalesRank_DenseRank
FROM Sales.Orders

-- Find the top highest Sale for each product 
SELECT
	*
FROM(
SELECT 
	OrderID,
	ProductID,
	Sales,
	ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC ) RankByProduct
FROM Sales.Orders
)t
WHERE RankByProduct = 1;

-- Find the 2 lowest Customers based on their total sales 
SELECT
	*
FROM(
SELECT 
	CustomerID,
	SUM(Sales) TotalSales,
	ROW_NUMBER() OVER(ORDER BY SUM(Sales))RankCustomer
FROM Sales.Orders
GROUP BY 
CustomerID
)t
WHERE RankCustomer <= 2;


-- NTILE()
-- SQL TASK
-- Segment all orders into 3 categories high , medium and low sales 
SELECT
*,
CASE WHEN Buckets =1 THEN 'High'
     WHEN Buckets =2 THEN 'Medium'
     WHEN Buckets =3 THEN 'Low'
END
FROM(
SELECT
	OrderID,
	Sales,
	NTILE(3) OVER(ORDER BY Sales DESC)Buckets
FROM Sales.Orders
)t

-- In order to export the data, divide the order into 2 groups 
SELECT 
	NTILE(2) OVER(ORDER BY OrderID)Buckets,
	*
FROM Sales.Orders


-- CUM_DIST() 
-- Find the products that falls within in highest 40% of the prices 
SELECT 
	*,
	CONCAT(CumePer * 100,'%') AS CumePercentage,
	CONCAT(PercentRank * 100 , '%') AS PercentageRank
FROM(
SELECT 
	*,
	CUME_DIST() OVER(ORDER BY Price) CumePer,
	PERCENT_RANK() OVER(ORDER BY Price) PercentRank
FROM Sales.Products
)t 
WHERE CumePer <=0.4;

