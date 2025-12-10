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

-- DAY -2 of learning SQL 

use MyDatabase

select * , GETDATE() current_date_time from customers
select * , SYSDATETIME() date_time from customers
select * , CURRENT_TIMESTAMP date_time from customers

select id , first_name, 'New customer' as recent_customer from customers


-- DDL COMMANDS ---
-- DDL is used to work with the data inside the table
-- 1. CREATE COMMMAND : USED TO CREDATE A NEW OBJECT LIKE TABLES , SCHEMA ETC.
create table persons(
id int primary key,
name varchar(50) not null,
dob DATE,
phone int
);

select * from persons

-- shows the description of your table 
exec sp_help persons
exec sp_columns persons

-- 2. ALL ALTER COMMANDS : 
-- --> Add column 

Alter table persons
add email varchar(50)

select * from persons

-- --> Drop column 
alter table persons
drop column phone

exec sp_help persons

-- MODIFY COLUMN 
alter table persons alter column name varchar(40)
-- this works in mysql server
-- alter table persons modify name varchar(50)

-- RENAME THE COLUMN 
exec sp_rename 'persons.name','full_name','Column'
-- this works in mySQL 
-- alter table persons rename column name to full_name

-- RENAME THE TABLE 
exec sp_rename 'persons' , 'people'
exec sp_columns people

exec sp_rename 'people' , 'persons'
exec sp_columns persons

-- ADD Primary key 
alter table persons add PRIMARY KEY (id)
-- this works in mySQL 
-- alter table persons add primary key (id)

-- DROP PRIMARY KEY 
 ALTER TABLE persons
DROP CONSTRAINT PK__persons__3213E83F3241FA50
-- this works in mysql 
-- alter table persons drop primary key

-- This to used to constraint name so that we can drop the primary key in ms sql server 
 SELECT 
    tc.CONSTRAINT_NAME, 
    tc.CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS tc
WHERE tc.TABLE_NAME = 'persons'
-- PK__persons__3213E83F50E9B851

-- ADD unique key 
ALTER TABLE persons add unique(email)

