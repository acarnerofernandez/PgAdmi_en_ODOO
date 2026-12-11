SELECT 'res_partner' AS tabla, count(*) AS total FROM res_partner
UNION ALL
SELECT 'res_users', count(*) FROM res_users
UNION ALL
SELECT 'product_template', count(*) FROM product_template
UNION ALL
SELECT 'sale_order', count(*) FROM sale_order
UNION ALL
SELECT 'account_move', count(*) FROM account_move;
