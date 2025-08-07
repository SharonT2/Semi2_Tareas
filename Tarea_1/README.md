# 201906173 Sharon Tagual
# Investigación

Según el caso de SG-FOOD, un modelo adecuado para los datos de ventas y compras podría ser un modelo estrella, ya que es más sencillo de implementar y más eficiente para las consultas, dado que sólo cuenta con una tabla de hechos central y varias tablas de dimensiones relacionadas.

Modelo Estrella:
Tabla de Hechos: Esta tabla contendría las métricas clave, como las ventas o las compras, incluyendo valores como la cantidad y el costo.

- Tablas de Dimensiones: Algunas dimensiones comunes podrían ser:
- Dimensión Tiempo: Año, Mes, Día.
- Dimensión Producto: Categoría de producto, Nombre del producto.
- Dimensión Sucursal: Localización geográfica de la sucursal.
- Dimensión Proveedor: Información del proveedor.

# Modelo Estrella
El modelo estrella consta de una tabla de hechos (que contiene las métricas de negocio) y tablas de dimensiones (que contienen los atributos descriptivos relacionados con las métricas). Aquí se identifican las métricas que se analizaron, como ventas y pago, y las dimensiones que las describen, como cliente, producto, vendedor, departamento, etc.

### Tabla de Hechos: venta
La tabla de hechos venta contiene las métricas clave de la empresa, como total de ventas, precio del paquete, total, y estado de la venta.

### Tablas de Dimensiones:
- Cliente (cliente): Describe a los clientes de la empresa. Incluye atributos como nombre, tipo de venta, nit, encargado de bodega, etc.
- Producto (producto): Describe los productos vendidos, incluyendo nombre, unidad de medida, y cantidad.
- Vendedor (vendedor): Contiene información sobre los vendedores, como nombres, apellidos, comisión y dirección.
- Departamento (departamento): Relacionado con la ubicación del cliente, con atributos como nombre y municipio.
- Pago (pago): Relacionado con los pagos efectuados por la venta, incluye fecha de pago, banco, monto abonado, etc.

![alt text](image.png)

# Justificacion
El diseño del modelo estrella se eligió para resolver los problemas planteados en la práctica 1 del curso Seminario de Sistemas 2, basado en la empresa SG-FOOD, que enfrenta retos en el manejo y análisis de sus datos provenientes de ventas y compras. Este modelo fue seleccionado por su simplicidad, eficiencia y facilidad de consulta, lo cual es fundamental en el proceso de integración de datos para análisis multidimensional.