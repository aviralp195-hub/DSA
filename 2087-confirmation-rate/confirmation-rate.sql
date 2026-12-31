SELECT 
    t.user_id,
    ROUND(
        IFNULL(
            SUM(CASE WHEN t.action = 'confirmed' THEN 1 ELSE 0 END)
            / COUNT(t.action),
            0
        ), 2
    ) AS confirmation_rate
FROM
(
    SELECT s.user_id, c.action
    FROM Signups s
    LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
) t
GROUP BY t.user_id;