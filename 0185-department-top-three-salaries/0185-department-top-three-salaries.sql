SELECT 
    t.Department,
    t.name Employee,
    t.salary Salary
FROM (
    SELECT
        e.id,
        e.name,
        e.salary,
        e.departmentId,
        d.name Department,
        DENSE_RANK() OVER (
            PARTITION BY e.departmentId
            ORDER BY e.salary DESC
        ) AS rank
    FROM Employee e
    LEFT JOIN Department d
    ON e.departmentId = d.id
)t
WHERE t.rank<=3