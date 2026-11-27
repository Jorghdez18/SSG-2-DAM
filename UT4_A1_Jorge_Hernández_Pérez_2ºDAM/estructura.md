# Diferencia entre Tabla y Vista SQL en Odoo (PostgreSQL)

En el sistema gestor de bases de datos PostgreSQL que utiliza Odoo, la principal diferencia entre una **tabla** y una **vista** radica en el almacenamiento físico de los datos frente al almacenamiento de una definición de consulta.

## 1. Tabla SQL (`res_partner` y `product_template`)
* **Almacenamiento físico:** Una tabla es una estructura que guarda físicamente los registros en disco organizados en filas y columnas, con sus tipos de datos y restricciones (como las claves primarias `id` de tipo `integer`).
* **Ejemplo en la práctica:** 
  * `res_partner` almacena de forma persistente los datos de contactos, clientes, proveedores y usuarios del sistema (`name`, `email`, `phone`).
  * `product_template` almacena físicamente las plantillas de productos de *RetroByte Canarias*, incluyendo su precio (`list_price`) y su nombre multiidioma en formato `jsonb` (`name`).

## 2. Vista SQL (`vista_productos_retrobyte`)
* **Almacenamiento lógico (virtual):** Una vista no duplica ni almacena datos físicos propios. Únicamente guarda en el catálogo de la base de datos la definición de una sentencia `SELECT`.
* **Ejemplo en la práctica:** `vista_productos_retrobyte` no crea una copia de los productos. Cada vez que ejecutamos una consulta sobre ella, PostgreSQL ejecuta en tiempo real la consulta subyacente sobre `product_template`, extrayendo dinámicamente el texto legible del objeto JSON (`COALESCE(name ->> 'es_ES', name ->> 'en_US')`) y mostrando los precios actualizados al instante.
