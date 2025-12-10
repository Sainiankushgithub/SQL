-- SQL JOINS 
use MyDatabase;

-- NO JOIN 
select * from customers;
select * from orders;

-- INNER JOIN
select * from customers as c 
INNER JOIN orders as o
ON c.id = o.customer_id;

-- LEFT JOIN 
select * from customers as c
LEFT JOIN orders as o
ON c.id = o.customer_id;

-- RIGHT JOIN 
select * from customers as c 
RIGHT JOIN orders as o
ON c.id = o.customer_id;

select c.id,
       c.first_name,
       o.order_id,
       o.sales
from customers as c 
RIGHT JOIN orders as o
ON c.id = o.customer_id;

delete from customers where id =6;
select * from customers;

-- FULL JOIN 
select 
      c.id,
      c.first_name,
      o.order_id,
      o.sales
from customers as c 
FULL JOIN orders as o
on c.id = o.customer_id order by c.id asc;

select * from orders;

-- LEFT ANTI JOIN (LEFT EXCLUSIVE)
select * from customers as c
LEFT JOIN orders as o
ON c.id = o.customer_id
where o.customer_id is null;


-- RIGHT ANTI JOIN (RIGHT EXCLUSIVE)
select * from customers as c 
RIGHT JOIN orders as o 
ON c.id = o.customer_id
where c.id is null;

select * from customers;
select * from orders;


-- FULL ANTI JOIN (FULL EXCLUSIVE)
select
      c.first_name,
      c.id,
      o.order_id,
      o.sales
from customers as c 
left join orders as o
on c.id = o.customer_id
where o.customer_id is null
union 
select 
     c.first_name,
     c.id,
     o.order_id,
     o.sales
from customers as c 
right join orders as o
on c.id= o.customer_id
where c.id is null;

-- Another way of writing it 
select 
      c.id,
      c.first_name,
      o.order_id,
      o.sales
from customers as c 
full join orders as o 
on c.id = o.customer_id
where c.id is null
or
o.customer_id is null;

-- TASK 
/*
    Get all the customers along with their orders , 
    but only for  customers who have placed an order
    (WITHOUT USING INNER JOIN)
*/
-- inner join 
select * from customers
inner join orders 
on id = customer_id;



