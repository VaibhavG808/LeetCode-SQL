/* Write your T-SQL query statement below */
SELECT 
    mgr.name as name
FROM Employee emp
INNER JOIN Employee mgr ON emp.managerId = mgr.id
GROUP BY mgr.id, mgr.name
HAVING COUNT(emp.id) >= 5;