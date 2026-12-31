SELECT 
    t.Department,
    t.Employee,
    t.Salary
FROM
(
    SELECT 
        d.name AS Department,
        e.name AS Employee,
        e.salary AS Salary,
        DENSE_RANK() OVER (
            PARTITION BY e.departmentId
            ORDER BY e.salary DESC
        ) AS rn
    FROM Employee e
    JOIN Department d
    ON e.departmentId = d.id
) t
WHERE t.rn <= 3;