/* Write your T-SQL query statement below */
WITH cte AS (
    SELECT 
        r1.requester_id id,
        COUNT(r1.accepter_id) num
    FROM RequestAccepted r1
    GROUP BY r1.requester_id
    UNION ALL
    SELECT 
        r2.accepter_id id,
        COUNT(r2.requester_id) num
    FROM RequestAccepted r2
    GROUP BY r2.accepter_id
)
SELECT TOP 1
    cte.id,
    SUM(cte.num) num
FROM cte
GROUP BY cte.id
ORDER BY SUM(cte.num) DESC