SELECT 
    order_id, 
    user_id, 
    total_amount, 
    status, 
    note,
    IF(total_amount > 4000000, 'Nguy hiểm', 'Bình thường') AS Alert_Level
FROM 
    Orders
WHERE 
    (total_amount BETWEEN 2000000 AND 5000000)
    AND (status <> 'CANCELLED')
    AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY 
    total_amount DESC
LIMIT 20 OFFSET 40;