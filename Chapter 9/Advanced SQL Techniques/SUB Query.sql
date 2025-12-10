USE SalesDB;

-- Find the products that have a higher price than the average price of all products 
-- Main Query
SELECT
	*
FROM(
-- SUB Query
SELECT 
	* ,
	AVG(Price) OVER() Avg_price
FROM Sales.Products
)t
WHERE Price > Avg_price

-- Rank Customer based on their total amount of sales 
SELECT
	*,
	RANK() OVER(ORDER BY CustomerSales DESC) CustomerRank
FROM(
SELECT 
	CustomerID,
	SUM(Sales)CustomerSales
FROM Sales.Orders
GROUP BY CustomerID
)t

-- Show the product ID ,product names , prices and total number of orders 
-- SELECT SUB Query

SELECT 
	ProductID,
	Product,
	Price,
	(SELECT COUNT(*) FROM Sales.Products) AS TotalSales
FROM Sales.Products

-- show all customer's detials and find the total orders for each customers

SELECT 
	c.*,
	o.TotalOrderByCustomer
FROM Sales.Customers AS c
LEFT JOIN(
SELECT
	CustomerID,
	COUNT(1) AS TotalOrderByCustomer
FROM Sales.Orders GROUP BY CustomerID
)AS o
ON c.CustomerID = o.CustomerID;

-- WHERE Clause SubQuery
-- Find the products that have price higher than the average price of all products 

SELECT 
	*
FROM (
SELECT
	*,
	AVG(Price) OVER() Avg_price
FROM Sales.Products
)t
WHERE Price>Avg_price

-- USING WHERE CLAUSE Comparison operator

SELECT
	*
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products)

-- WHERE Clause using IN operator 
-- Show the details of orders made by the customers in Germany 

SELECT * FROM Sales.Orders
SELECT * FROM Sales.Customers

SELECT 
	* 
FROM Sales.Orders
WHERE CustomerID IN (SELECT CustomerID FROM Sales.Customers WHERE Country = 'Germany')

-- WHERE Clause using ANY operator 
-- Find the female employees whose salaries are greater than the salaries of any male employees 

SELECT * FROM Sales.Employees
WHERE Gender = 'F'
AND Salary >ANY (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')

-- Non Correlated Subquery
-- Show all Customers details and find the total orders of each Customer 

-- using left join very complicated 
SELECT 
	c.* ,
	o.Total_Order
FROM Sales.Customers AS c
LEFT JOIN(
SELECT 
	CustomerID,
	COUNT(1) AS Total_Order
FROM Sales.Orders
GROUP BY CustomerID
) AS O
ON c.CustomerID = O.CustomerID

-- better way to use correlated sub query 
SELECT 
	* ,
	(SELECT COUNT(1) FROM Sales.Orders AS o WHERE o.CustomerID = c.CustomerID) TotalOrder
FROM Sales.Customers AS c

-- Show the details of orders made by the customer in germany 
-- Using IN operator 
SELECT 
	*
FROM Sales.Orders
WHERE CustomerID IN (SELECT CustomerID FROM Sales.Customers WHERE Country = 'Germany')
-- Using Correlatd subquery
SELECT 
	*
FROM Sales.Orders AS o
WHERE EXISTS (SELECT 1
			  FROM Sales.Customers AS c
			  WHERE c.CustomerID = o.CustomerID
			  AND Country = 'Germany')

