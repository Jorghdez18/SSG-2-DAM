-- Parte B - Paso 7: Consultar nombres y correos de los contactos
SELECT
  name,
  email
FROM res_partner
ORDER BY name;

-- Parte B - Paso 8: Consultar productos ordenados por precio de venta descendente
SELECT
  COALESCE(name ->> 'es_ES', name ->> 'en_US') AS nombre,
  list_price AS precio_venta
FROM product_template
ORDER BY list_price DESC NULLS LAST;

-- Parte B - Paso 9: Consultar productos con precio superior a 50 €
SELECT
  COALESCE(name ->> 'es_ES', name ->> 'en_US') AS nombre,
  list_price AS precio_venta
FROM product_template
WHERE list_price > 50
ORDER BY list_price DESC;

-- Parte C - Paso 11: Crear la vista SQL de productos
CREATE VIEW vista_productos_retrobyte AS
SELECT
  COALESCE(name ->> 'es_ES', name ->> 'en_US') AS nombre,
  list_price AS precio_venta
FROM product_template;

-- Parte C - Paso 12: Verificar el contenido de la vista
SELECT *
FROM vista_productos_retrobyte
ORDER BY precio_venta DESC NULLS LAST;
