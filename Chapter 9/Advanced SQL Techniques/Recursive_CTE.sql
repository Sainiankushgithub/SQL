-- Recursive CTE Query 
USE SalesDB;

-- Generate the sequence of numbers from 1 to 20
WITH Series AS (

-- Anchor query
SELECT 
1 AS MyNumber
UNION ALL

-- Recursive Query
SELECT 
MyNumber +1
FROM Series
WHERE MyNumber < 100
)
-- Main Query
SELECT 
* FROM Series
OPTION (MAXRECURSION 100)

-- Task : 
-- Show the employee hierarchy by displaying each empoyee's level within the organization
