use SalesDB


select * from Sales.Customers
select * from Sales.Orders

select CONCAT(c.FirstName,' ',c.LastName) as FullName,
o.orderID,
o.Sales,
CASE 
	WHEN o.Sales>50 THEN 'HIGH'
	WHEN o.Sales>20 THEN 'MEDIUM'
	ELSE 'LOW'
END AS Category
from Sales.Customers c 
full join Sales.Orders o
on c.customerID = o.CustomerID
order by COALESCE(Sales,0);


-- SQL TASK 
-- Generate the report showing the total sales for each category : 
   -- HIGH : If the sales higher than 50
   -- MEDIUM : If the sales between 20 and 50 
   -- LOW : If the sales equal or lower than 20 
-- sort the result from lowest to highest 
select
category,
SUM(Sales) as total_sales
from(
select 
Sales,
CASE 
	WHEN Sales>50 THEN 'HIGH'
	WHEN Sales>20 THEN 'MEDIUM'
	ELSE 'LOW'
END category
from Sales.Orders)t
group by category order by total_sales

-- USE CASE 
-- -> Transform the value from one form to other 
-- Retrive Employee details with gender displayed as full text 

SELECT 
EmployeeID,
FirstName,
LastName,
Gender,
CASE
	WHEN Gender ='M' THEN 'MALE'
	WHEN Gender ='F' THEN 'FEMALE'
	ELSE 'Not Available'
END GenderFullText
FROM Sales.Employees

-- QUICK FORM 

SELECT 
EmployeeID,
FirstName,
LastName,
Gender,
CASE Gender
	WHEN 'M' THEN 'MALE'
	WHEN 'F' THEN 'FEMALE'
	ELSE 'N/A'
END GenderFullText
FROM Sales.Employees


-- SQL TASK 
-- Find the average scores of customers and treat NULLs as 0 
-- AND Additional provide details such as CustoemerID and LastName

SELECT 
CustomerID,
LastName,
Score,
AVG(CASE 
	WHEN Score IS NULL THEN 0
	ELSE Score
END) OVER() ScoreClean
FROM Sales.Customers

select
CustomerID,
OrderID,
Sales
from Sales.Orders


SELECT 
CustomerID, 
COUNT(*) as total_order,
SUM(Sales) as total_sale
FROM Sales.Orders
GROUP BY CustomerID;

SELECT 
CustomerID,
Sales,
OrderID,
CASE 
	WHEN Sales>30 THEN 1 
	ELSE 0
END flag
FROM Sales.Orders
ORDER BY flag;

-- SQL TASK 
-- Count how many times each customer has made an order with sales greater than 30 

SELECT 
CustomerID,
SUM(CASE
		WHEN Sales>30 THEN 1
		ELSE 0
	END) AS TotalSale,
COUNT(*) TotalOrders,
SUM(CASE
		WHEN Sales>30 THEN Sales
		ELSE 0
END) AS Sales
FROM Sales.Orders
GROUP BY CustomerID;

