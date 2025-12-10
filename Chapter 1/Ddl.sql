show databases;
use practice;
show tables;
select * from persons;

-- ALL ALTERS COMMANDS 
-- add a new column 
ALTER TABLE persons add column email varchar(50);
desc persons;
-- Rename the table 
RENAME TABLE persons to people;
desc people;

Rename table people to persons;
desc persons;

-- To drop the primary key 
ALTER TABLE persons drop primary key;

-- To add a primary key 
alter table persons add primary key (id);

desc persons;

-- To add unique constriant 
ALTER TABLE persons add unique(email);

-- To drop unique constraint 
alter table persons drop constraint email;

desc persons


 
