
SELECT p.default_code, t.name->>'es_ES', t.list_price
FROM product_product p
JOIN product_template t ON p.product_tmpl_id = t.id
ORDER BY t.list_price DESC;
