USE MyDatabase;

CREATE TABLE Employee(
empId int primary key,
name VARCHAR(50) not null,
gender VARCHAR(10) not null,
salary int 
);

INSERT INTO Employee (empId, name, gender, salary) VALUES
(1001, 'Aman Sharma', 'Male', 50000),
(1002, 'Riya Verma', 'Female', 60000),
(1003, 'Vikram Singh', 'Male', 50000),   -- same salary
(1004, 'Neha Patel', 'Female', 55000),
(1005, 'Arjun Mehta', 'Male', 60000),    -- same salary
(1006, 'Sneha Kapoor', 'Female', 47000),
(1007, 'Karan Gupta', 'Male', 50000),    -- same salary
(1008, 'Priya Nair', 'Female', 52000),
(1009, 'Rohit Kulkarni', 'Male', 55000), -- same salary
(1010, 'Anjali Desai', 'Female', 47000), -- same salary
(1011, 'Manish Yadav', 'Male', 60000),
(1012, 'Divya Reddy', 'Female', 52000),  -- same salary
(1013, 'Harsh Jain', 'Male', 47000),     -- same salary
(1014, 'Kavya Soni', 'Female', 55000),   -- same salary
(1015, 'Sahil Arora', 'Male', 52000);    -- same salary

SELECT * FROM Employee;

CREATE TABLE Department(
id int primary key,
dept_name VARCHAR(20),
empId int not null,
FOREIGN KEY (empId) REFERENCES Employee(empId));

INSERT INTO Department (id, dept_name, empId) VALUES
(1, 'IT', 1001),
(2, 'HR', 1002),
(3, 'IT', 1003),
(4, 'Finance', 1004),
(5, 'IT', 1005),
(6, 'Marketing', 1006),
(7, 'Operations', 1007),
(8, 'IT', 1008),
(9, 'Finance', 1009),
(10, 'Marketing', 1010),
(11, 'HR', 1011),
(12, 'Operations', 1012),
(13, 'IT', 1013),
(14, 'HR', 1014),
(15, 'Finance', 1015);


