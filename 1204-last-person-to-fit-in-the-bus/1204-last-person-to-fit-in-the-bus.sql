SELECT TOP 1
    person_name
FROM (
    SELECT
        *,
        SUM(weight) OVER (ORDER BY turn) AS moving
    FROM Queue 
)t 
WHERE t.moving <= 1000
ORDER BY t.moving DESC