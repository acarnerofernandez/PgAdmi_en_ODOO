
SELECT p.name, e.name, c.name->>'es_ES'
FROM res_partner p
JOIN res_partner e ON p.parent_id = e.id
JOIN res_country c ON e.country_id = c.id
WHERE p.is_company = false
ORDER BY e.name;
