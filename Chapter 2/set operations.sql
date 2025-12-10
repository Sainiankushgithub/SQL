use SalesDB

select
*
from Sales.Customers
UNION 
select
*
from Sales.Employees

--we will get an error because it fails the rule criteria  according to rule we should have same number of columns

select
firstName,
lastName
from Sales.Customers
UNION 
select
firstName,
lastName
from Sales.Employees;




