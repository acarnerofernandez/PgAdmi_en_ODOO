
SELECT name
FROM res_partner p
WHERE is_company = true
AND NOT EXISTS (
    SELECT 1
    FROM account_move f
    WHERE f.partner_id = p.id
    AND f.move_type IN ('out_invoice', 'in_invoice')
);
