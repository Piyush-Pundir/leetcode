/* Write your T-SQL query statement below */
SELECT 
    w.id
FROM Weather w
WHERE w.temperature > (
    SELECT temperature FROM Weather we WHERE DATEDIFF(day, we.recordDate,w.recordDate)=1 AND we.recordDate < w.recordDate
)