
WITH RankedEmployees AS (
    SELECT 
        name AS Employee,
        salary AS Salary,
        departmentId,
        DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) AS rnk
    FROM Employee
)
SELECT 
    d.name AS Department,
    re.Employee,
    re.Salary
FROM RankedEmployees re
JOIN Department d ON re.departmentId = d.id
WHERE re.rnk = 1;