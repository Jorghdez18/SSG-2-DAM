
# Adaptación de la Vista del ERP-CRM en Odoo 17 (CE4b)

Para adaptar la vista de productos de **RetroByte Canarias** (`product.template`) respetando la arquitectura MVC de Odoo y sin modificar el código fuente original del núcleo, se utiliza una **vista heredada (`inherit_id`)** en formato XML.

## Código XML de la vista heredada

Este registro `ir.ui.view` extiende la vista de formulario estándar de productos (`product.product_template_only_form_view`) mediante una expresión `xpath` para incorporar y destacar los campos `default_code` (Referencia interna) y `barcode` (Código de barras) inspeccionados previamente en la Parte A:

```xml
<?xml version="1.0" encoding="utf-8"?>
<odoo>
    <data>
        <record id="view_product_template_form_retrobyte" model="ir.ui.view">
            <field name="name">product.template.form.retrobyte</field>
            <field name="model">product.template</field>
            <field name="inherit_id" ref="product.product_template_only_form_view"/>
            <field name="arch" type="xml">
                <xpath expr="//field[@name='list_price']" position="after">
                    <field name="default_code" string="Referencia RetroByte"/>
                    <field name="barcode" string="Código de barras"/>
                </xpath>
            </field>
        </record>
    </data>
</odoo>
```

## Justificación técnica y arquitectura MVC
* **Respeto a la integridad del núcleo:** Al emplear el atributo `inherit_id` apuntando a `product.product_template_only_form_view`, Odoo aplica la modificación de forma dinámica en tiempo de ejecución sobre la vista base sin sobrescribirla. Esto garantiza la compatibilidad ante futuras actualizaciones del ERP.
* **Coherencia con el modelo de datos (PostgreSQL):** Los atributos `name` de cada etiqueta `<field>` (`list_price`, `default_code`, `barcode`) corresponden directamente con los campos del modelo `product.template` y las columnas verificadas en la tabla homónima de PostgreSQL.
* **Inserción segura (`xpath`):** El posicionamiento `position="after"` sobre `//field[@name='list_price']` asegura que los nuevos campos se rendericen en el bloque principal del formulario sin romper la estructura XML existente.
