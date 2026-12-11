
SELECT p.name, COUNT(f.id), SUM(f.amount_untaxed), SUM(f.amount_total), CURRENT_DATE - MAX(f.invoice_date)
FROM account_move f
JOIN res_partner p ON f.partner_id = p.id
WHERE f.move_type = 'out_invoice'
AND f.state = 'posted'
GROUP BY p.name
HAVING COUNT(f.id) > 2;
