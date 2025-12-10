use MyDatabase

select * from customers

select  first_name , country from customers

/*   WHERE CLAUSE  */
select score , country from customers

select country,score , first_name from customers where score>=700

/*	ORDER BY  */
select * from customers order by score 
select * from customers order by score DESC

/* NESTED ORDER BY */
select * from customers order by country ASC
select * from customers order by country ASC , score DESC

insert into customers (id,first_name,country,score) values (6,'Alex','Spain',600)
insert into customers (id,first_name,country,score) values (7,'Willam','Italy',260)

select * from customers

/* GROUP BY  */

select country, sum(score) from customers group by country

select country,count(*) from customers group by country

select country,min(score) from customers group by country

select first_name, count(*) as total_names from customers group by first_name

select country ,count(*) as total_country, avg(score) as avg_score from customers group by country order by avg_score asc

select country , avg(score) as avg_score from customers where score >0 group by country having avg(score) > 430

/* DISTINCT  */

select * from customers

select distinct country from customers


/* Top */

select * from customers
select TOP 2 * from customers order by score desc


-- GET THE TWO MOST RECENT ORDERS 
-- This is from the order database 

select * from orders

select * from orders order by order_date desc

select top 2 * from orders order by order_date desc

select top 2 * from orders where sales>=20  order by order_date desc 



