
-- 1. Creación de la tabla visitas_comerciales
CREATE TABLE visitas_comerciales (
    id SERIAL PRIMARY KEY,
    partner_id INTEGER NOT NULL REFERENCES res_partner(id),
    fecha_visita DATE NOT NULL,
    resumen TEXT,
    pedido_conseguido BOOLEAN DEFAULT FALSE
);

-- 2. Revisar IDs de empresas disponibles
SELECT id, name FROM res_partner WHERE is_company = true LIMIT 5;

-- 3. Insertar visitas comerciales
INSERT INTO visitas_comerciales (partner_id, fecha_visita, resumen)
VALUES (15, '2026-12-11', 'Primera visita comercial');

-- 4. Marcar una visita como pedido conseguido
UPDATE visitas_comerciales
SET pedido_conseguido = TRUE
WHERE id = 1;

-- 5. Comprobar registros
SELECT * FROM visitas_comerciales;

-- 6. Borrar visita con id = 2
DELETE FROM visitas_comerciales
WHERE id = 2;

-- 7. Prueba de error por violación de clave foránea (partner_id inexistente)
INSERT INTO visitas_comerciales (partner_id, fecha_visita, resumen)
VALUES (100000000, '2026-12-11', 'Visita a cliente');

-- 8. Localizar Azure Interior y sus contactos y actualizar el dominio de correo
SELECT id, name, parent_id, email
FROM res_partner
WHERE name ILIKE '%Azure Interior%'
   OR parent_id IN (SELECT id FROM res_partner WHERE name ILIKE '%Azure Interior%');

UPDATE res_partner
SET email = REPLACE(email, '@example.com', '@sincorreo')
WHERE id = 15 OR parent_id = 15;
