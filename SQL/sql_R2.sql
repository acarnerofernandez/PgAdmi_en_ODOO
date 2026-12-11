
-- 1. Búsqueda sin índice
EXPLAIN ANALYZE
SELECT * FROM prueba_ventas
WHERE cliente = 1234 AND fecha >= now() - interval '90 days';

-- 2. Creación del índice compuesto
CREATE INDEX idx_prueba_ventas_cliente_fecha ON prueba_ventas (cliente, fecha);

-- 3. Búsqueda con índice
EXPLAIN ANALYZE
SELECT * FROM prueba_ventas
WHERE cliente = 1234 AND fecha >= now() - interval '90 days';
