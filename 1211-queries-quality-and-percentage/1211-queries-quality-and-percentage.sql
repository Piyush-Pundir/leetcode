# Write your MySQL query statement below
SELECT 
    query_name,
    ROUND(AVG(ratio), 2) quality,
    ROUND(SUM(poor_rating)*100/COUNT(rating), 2) poor_query_percentage
FROM (SELECT 
    query_name,
    rating/position ratio,
    rating,
    CASE
        WHEN rating<3 THEN 1
        ELSE 0
    END AS poor_rating
FROM Queries) t
GROUP BY query_name