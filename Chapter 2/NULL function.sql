use SalesDB

-- NULL 
-- checking with ISNULL OR COALESCE
select * from Sales.Customers

-- 1	Jossef	Goldberg	Germany	  350
-- 2	Kevin	Brown	    USA	      900
-- 3	Mary	NULL	    USA	      750
-- 4	Mark	Schwarz	    Germany	  500
-- 5	Anna	Adams	    USA	      NULL

-- sql task 1
-- find avergae score of the customers 

select 
CustomerID,
FirstName,
LastName,
Score
from Sales.Customers

-- It will not handle the null 
select 
CustomerID,
FirstName,
LastName,
Score,
AVG(score) over() Avg_score 
from Sales.Customers

-- To handle null either use ISNULL or COALESCE

select 
CustomerID,
FirstName,
LastName,
Score,
AVG(COALESCE(score,0)) over() avg_score
from Sales.Customers


-- sql task 2 
-- Display the full name of customers in a single field,
-- by merging their first and last name,
-- and add 10 bonus to each customer's score 

-- Basic way but problem with null 

select 
CustomerID,
FirstName,
LastName,
Score,
FirstName+' '+LastName as FullName,
score = score+10
from Sales.Customers

-- 1	Jossef	Goldberg	350	 Jossef Goldberg	360
-- 2	Kevin	Brown	    900	 Kevin Brown	    910
-- 3	Mary	NULL	    750	 NULL	            760
-- 4	Mark	Schwarz	    500	 Mark Schwarz	    510
-- 5	Anna	Adams	    NULL Anna Adams	        NULL

-- Better way either with ISNULL or COALESCE

select 
CustomerID,
FirstName,
LastName,
Score,
FirstName+' '+COALESCE(LastName,'') as FullName,
COALESCE(score,0)+10 as new_score
from Sales.Customers

-- 1	Jossef	Goldberg	350	  Jossef Goldberg	360
-- 2	Kevin	Brown	    900	  Kevin Brown	    910
-- 3	Mary	NULL	    750	  Mary          	760
-- 4	Mark	Schwarz	    500	  Mark Schwarz	    510
-- 5	Anna	Adams	    NULL  Anna Adams	    10

-- Handle the NULL before sorting the data

select 
CustomerID,Score
from Sales.Customers order by score asc

-- very basic way to replace the NULL with any static value by yourself 
select 
CustomerID,
Score
From Sales.Customers order by COALESCE(Score,99999999)

-- better way to do that 
select 
CustomerID,
Score,
CASE WHEN Score IS NULL THEN 1 ELSE 0 END flag  -- Maintain a flag to see the null value 
from Sales.Customers


select 
CustomerID,
Score
from Sales.Customers
order by CASE WHEN Score IS NULL THEN 1 ELSE 0 END, score

-- NULLIF 
select 
orderID,Sales,Quantity,
Sales/NULLIF(Quantity,0) as price
from Sales.Orders

/* orderID Sales  Quantity  Price
		1	10		1		10
		2	15		1		15
		3	20		2		10
		4	60		2		30
		5	25		1		25
		6	50		2		25
		7	30		2		15
		8	90		3		30
		9	20		2		10
		10	60		0		NULL
*/
select * from Sales.Customers
select * from Sales.Orders
select 
c.*,
o.OrderID
from Sales.Customers c
left join Sales.Orders o
on c.CustomerID = o.CustomerID

-- sql task 
-- list the details for customers who have not placed any order 

select 
c.*,
o.orderID
from Sales.Customers c
left join Sales.Orders o
on c.CustomerID = o.CustomerID
where o.CustomerID IS NULL









