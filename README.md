
## Practica 14

### Backup y restaurar

![img.png](imagenes/img.png)

#### Comprobacion

#### Demo

![img_1.png](imagenes/img_1.png)


#### Demo_rest

![img_2.png](imagenes/img_2.png)

### COnsultas

#### C1


    SELECT p.name, e.name, c.name->>'es_ES'
    FROM res_partner p
    JOIN res_partner e ON p.parent_id = e.id
    JOIN res_country c ON e.country_id = c.id
    WHERE p.is_company = false
    ORDER BY e.name;


![img_3.png](imagenes/img_3.png)


#### C2

    SELECT p.name, COUNT(f.id), SUM(f.amount_untaxed), SUM(f.amount_total), CURRENT_DATE - MAX(f.invoice_date)
    FROM account_move f
    JOIN res_partner p ON f.partner_id = p.id
    WHERE f.move_type = 'out_invoice'
    AND f.state = 'posted'
    GROUP BY p.name
    HAVING COUNT(f.id) > 2;

![img_4.png](imagenes/img_4.png)

##### Comprobacion 

![img_7.png](imagenes/img_7.png)


###### Vista c2

    CREATE OR REPLACE VIEW v_mejores_clientes AS
    SELECT p.name, COUNT(f.id), SUM(f.amount_untaxed) AS sin_iva, SUM(f.amount_total) AS con_iva, CURRENT_DATE - MAX(f.invoice_date) AS dias
    FROM account_move f
    JOIN res_partner p ON f.partner_id = p.id
    WHERE f.move_type = 'out_invoice'
    AND f.state = 'posted'
    GROUP BY p.name
    HAVING COUNT(f.id) > 2;
    SELECT * FROM v_mejores_clientes WHERE count >= 6;

![img_8.png](imagenes/img_8.png)

#### C3

    SELECT name
    FROM res_partner p
    WHERE is_company = true
    AND NOT EXISTS (
    SELECT 1
    FROM account_move f
    WHERE f.partner_id = p.id
    AND f.move_type IN ('out_invoice', 'in_invoice')
    );

![img_5.png](imagenes/img_5.png)


#### C4

    SELECT p.default_code, t.name->>'es_ES', t.list_price
    FROM product_product p
    JOIN product_template t ON p.product_tmpl_id = t.id
    ORDER BY t.list_price DESC;

![img_6.png](imagenes/img_6.png)


### Referencias sql account_move

Unos ejemplos son res_partner, res_company y res_users.
Lo sabemos porque en la imagen aparecen como FOREIGN KEY apuntando (REFERENCES)
al id de cada tabla

![img_9.png](imagenes/img_9.png)


Y sabemos como se enlaza un persona con su empresa ya que en res_partner se señala al id padre que es
el de i de la empresa


### Edicion

#### Tabla vistas comerciales
    
![img_10.png](imagenes/img_10.png)

#### Revisar los ids

![img_12.png](imagenes/img_12.png)


#### Insertar 3 visitas

![img_11.png](imagenes/img_11.png)

#### marca un como pedido conseguido

![img_13.png](imagenes/img_13.png)

#### Comprobacion

![img_14.png](imagenes/img_14.png)

#### Borrar

![img_15.png](imagenes/img_15.png)

#### ERROR

![img_16.png](imagenes/img_16.png)

#### UPDATE

![img_17.png](imagenes/img_17.png)

#### Comprobacion

![img_18.png](imagenes/img_18.png)


### Rendimiento 

![img_19.png](imagenes/img_19.png)

Consulta retornó exitosamente en 7 secs 447 msec.

#### Medicion sin indice

![img_20.png](imagenes/img_20.png)


#### Crear el indice

![img_21.png](imagenes/img_21.png)


#### Medicion con indice

![img_22.png](imagenes/img_22.png)


#### Conclusion 

El contenedor de PostgreSQL fue el que consumió más CPU y memoria durante la carga de datos

Tener un índice aceleralas búsquedas, pero ocupa más espacio en disco y hace un poco más lentas las escrituras


## ERRORES 

| Fecha | Error / Incidencia | Causa y solución |
| :--- | :--- | :--- |
| 11/12/2026 | **Problemas con la comprobacion en odoo** | Al ira comprobar en odoo los registros, no tenia una concordancia ya que solo tenia seleccionada una empresa de las 3 por defecto que hay |
| 11/12/2026 | **Error en la seleccion del id para modificar** | Se ejecutó el `UPDATE` filtrando por el id (`14`) en lugar del (`15`) debido a que pulse por errorel 4 en vez del 5 |


## Declaracion de ia

Se uso gemini para la resolucion de errores y ayuda en el codigo cuando me daba error y no sabia solucionarlo.