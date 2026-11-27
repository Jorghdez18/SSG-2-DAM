# Documentación de Operaciones, Dificultades y Soluciones (CE4i)

## 1. Resumen de operaciones realizadas
1. **Verificación del entorno Odoo 17:** Se comprobó el acceso web (`http://127.0.0`) y se activó el **Modo de desarrollador** (`debug=1`) desde *Ajustes > Opciones generales* para inspeccionar los modelos `res.partner` y `product.template` en modo solo lectura.
2. **Exploración en PostgreSQL:** Mediante `psql` con el usuario `odoo`, se accedió a la base de datos `postgree` y se consultaron los metadatos (`information_schema`) confirmando que ambas tablas tienen como clave primaria la columna `id` (`integer`).
3. **Extracción y filtrado de datos (Parte B):** Se ejecutaron las consultas SQL sobre contactos y productos.
4. **Creación y validación de vista (Parte C):** Tras verificar con `\dv` que no existía ningún objeto previo con ese nombre, se creó `vista_productos_retrobyte` y se validó su salida.

## 2. Dificultades encontradas y soluciones aplicadas

### Dificultad 1: Almacenamiento multiidioma en formato `jsonb`
* **Problema:** En Odoo 17, la columna `name` de `product_template` no es `varchar`, sino `jsonb` (ej. `{"en_US": "...", "es_ES": "..."}`). Una consulta `SELECT name` directa devuelve el objeto JSON completo con llaves y claves de idioma.
* **Solución:** Se inspeccionaron las claves disponibles con `jsonb_object_keys(name)` y se utilizó el operador `->>` combinado con `COALESCE(name ->> 'es_ES', name ->> 'en_US')` para extraer el texto plano priorizando el español.

### Dificultad 2: Resultado vacío (0 filas) en productos mayores de 50 €
* **Problema:** Al ejecutar la consulta del apartado B3 (`WHERE list_price > 50`), PostgreSQL devolvió `0 rows`.
* **Solución:** Se verificó mediante la consulta B2 que todos los productos cargados en la base de datos de pruebas (los tres registros *DUA Valoración IVA*) tienen un `list_price` de `1.00`. Por tanto, el resultado vacío es lógicamente correcto y demuestra que el filtro `WHERE` funciona según lo esperado.

### Dificultad 3: Aparición de registros técnicos en `res_partner`
* **Problema:** La consulta B1 devolvió 11 registros, incluyendo usuarios del sistema como *OdooBot* o *Administrator*.
* **Solución:** En la arquitectura de Odoo, todos los usuarios internos y empresas heredan del modelo base de contactos (`res.partner`). Al no solicitarse filtros adicionales en el enunciado, mantener la consulta sin cláusula `WHERE` refleja fielmente la estructura real de la tabla.

## 3. Medidas de seguridad aplicadas
* Todas las inspecciones en Odoo se realizaron sin guardar modificaciones en registros ni modelos.
* Todas las consultas de exploración y verificación en PostgreSQL emplearon exclusivamente sentencias `SELECT` y comandos de lectura (`\l`, `\dt`, `\dv`).
* Antes de ejecutar `CREATE VIEW`, se comprobó la inexistencia de `vista_productos_retrobyte` para evitar colisiones o sobrescrituras en el esquema `public`.

---
