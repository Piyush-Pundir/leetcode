SELECT DISTINCT 
    t.num ConsecutiveNums
FROM (
    SELECT
        l1.num
    FROM Logs l1
    WHERE (l1.id<=(SELECT MAX(id) FROM Logs)-2) AND (l1.num = ALL(SELECT l2.num FROM Logs l2 WHERE l2.id=l1.id+1 OR l2.id=l1.id+2))
)t