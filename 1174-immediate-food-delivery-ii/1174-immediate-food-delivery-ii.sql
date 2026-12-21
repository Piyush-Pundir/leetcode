/* Write your T-SQL query statement below */
SELECT
    ROUND(COUNT(DISTINCT d.customer_id) * 100.0 /
        (SELECT COUNT(DISTINCT customer_id) FROM Delivery), 2)
    AS immediate_percentage
FROM Delivery d
WHERE d.order_date = d.customer_pref_delivery_date
AND d.order_date = (
    SELECT MIN(order_date)
    FROM Delivery
    WHERE customer_id = d.customer_id
);