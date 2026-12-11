
CREATE OR REPLACE VIEW v_mejores_clientes AS
SELECT p.name, COUNT(f.id), SUM(f.amount_untaxed) AS sin_iva, SUM(f.amount_total) AS con_iva, CURRENT_DATE - MAX(f.invoice_date) AS dias
FROM account_move f
JOIN res_partner p ON f.partner_id = p.id
WHERE f.move_type = 'out_invoice'
AND f.state = 'posted'
GROUP BY p.name
HAVING COUNT(f.id) > 2;

SELECT * FROM v_mejores_clientes WHERE count >= 6;
