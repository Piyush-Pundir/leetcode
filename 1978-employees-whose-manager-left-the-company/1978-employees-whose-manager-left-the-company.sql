SELECT
    employee_id
FROM Employees e
WHERE (e.salary<30000) AND e.manager_id NOT IN (SELECT E.employee_id FROM Employees E)
ORDER BY e.employee_id