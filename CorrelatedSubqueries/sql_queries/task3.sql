SELECT p.id, p.comment AS title, p.price
FROM product p
JOIN product_title pt ON p.product_title_id = pt.id
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM product p2
    WHERE p2.product_title_id IN (
        SELECT pt2.id
        FROM product_title pt2
        WHERE pt2.product_category_id = pt.product_category_id
    )
)
ORDER BY p.id ASC;
