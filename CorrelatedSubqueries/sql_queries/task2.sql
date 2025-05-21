SELECT pc.id, pc.name
FROM product_category pc
JOIN product_title pt ON pt.product_category_id = pc.id
JOIN product p ON p.product_title_id = pt.id
GROUP BY pc.id, pc.name
HAVING COUNT(DISTINCT p.id) = (
    SELECT COUNT(*) 
    FROM product p2
    JOIN product_title pt2 ON p2.product_title_id = pt2.id
    WHERE pt2.product_category_id = pc.id
)
AND COUNT(DISTINCT p.id) = (
    SELECT COUNT(DISTINCT od.product_id)
    FROM order_details od
    JOIN product p3 ON p3.id = od.product_id
    JOIN product_title pt3 ON p3.product_title_id = pt3.id
    WHERE pt3.product_category_id = pc.id
)
ORDER BY pc.id ASC;
