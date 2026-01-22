# Informe del Proyecto – Análisis de Ventas

## Introducción
Este proyecto tiene como objetivo analizar las ventas de una tienda a partir de datos de productos, ventas y stock, 
utilizando Excel, SQL y Power BI. El propósito principal es transformar datos crudos en información
útil que apoye la toma de decisiones, como el desempeño de ventas por producto, categoría y mes, así
como la identificación de productos con bajo stock.
El proyecto fue desarrollado como parte de mi portafolio profesional, demostrando habilidades en análisis
de datos, modelado básico, consultas SQL y visualización de información.

---

## Objetivo del proyecto

Analizar las ventas de una tienda para:
- Calcular ventas totales y métricas clave
- Identificar productos con mayor venta
- Detectar productos con bajo stock
- Analizar el comportamiento de las ventas por mes y categoría
- Presentar la información en un dashboard interactivo para la toma de decisiones

---

## Herramientas utilizadas

- **Excel**: cálculo de ventas y tablas dinámicas  
- **SQL**: consultas para análisis de ventas y control de inventario  
- **Power BI**: visualización de datos y creación de KPIs  

---

## Estructura de los datos

### Tabla `ventas`
- `venta_id`
- `fecha`
- `producto_id`
- `cantidad`
- `tienda`

### Tabla `productos`
- `producto_id`
- `producto`
- `categoria`
- `precio_unitario`
- `stock`

---

## Preparación y análisis de datos en Excel

### Creación de la columna de ventas
En Excel se creó una nueva columna llamada **Ventas**, cuyo objetivo es calcular el valor total de cada transacción. Para ello, se utilizó la siguiente fórmula:

```
=[@cantidad]*BUSCARV([@[producto_id]];Tabla_productos;5;FALSO)
``` 
**Explicación de la fórmula:**
- `[@cantidad]`: corresponde a la cantidad vendida de cada producto.
- `BUSCARV([@[producto_id]];Tabla_productos;5;FALSO)`: permite buscar el precio unitario del producto en la tabla de productos, utilizando el `producto_id` como clave.
- El resultado final es el valor total de la venta por registro (cantidad × precio unitario).

Esta columna fue fundamental para los análisis posteriores, ya que permitió trabajar directamente con valores monetarios de ventas.

### Tablas dinámicas
A partir de los datos preparados, se crearon varias **tablas dinámicas** en Excel para resumir y analizar la información:
- **Ventas por producto**: identifica los productos con mayor y menor nivel de ventas.
- **Ventas por categoría**: permite comparar el desempeño de las diferentes categorías (Abarrotes, Carnes, Lácteos, Frutas, etc.).
- **Ventas por mes**: muestra la evolución de las ventas en el tiempo y facilita la identificación de tendencias.

Estas tablas dinámicas sirvieron como base conceptual para replicar y profundizar el análisis en SQL y Power BI.

---

## Consultas realizadas en SQL

La base de datos utilizada se denomina `ventas_productos`. En SQL se realizaron consultas orientadas a validar y reforzar los análisis hechos en Excel.

### Ventas totales por producto

```sql
USE ventas_productos;
SELECT
    productos.producto,
    SUM(ventas.cantidad * productos.precio_unitario) AS ventas_totales
FROM ventas
JOIN productos
    ON ventas.producto_id = productos.producto_id
GROUP BY productos.producto
ORDER BY ventas_totales DESC;
```

**Objetivo:**
- Calcular las ventas totales por producto.
- Ordenar los resultados de mayor a menor para identificar los productos más vendidos.

Esta consulta permite confirmar los resultados obtenidos en Excel y asegura la consistencia del análisis a nivel de base de datos.

### dentificación de productos con stock bajo

```sql
SELECT producto, stock
FROM productos
WHERE stock < 30;
```

**Objetivo:**
- Detectar productos con niveles de inventario críticos.
- Apoyar la toma de decisiones relacionadas con reposición de stock.

Este análisis es clave para la gestión operativa y la prevención de quiebres de inventario.

---

## Visualización de datos en Power BI

Finalmente, los datos fueron integrados y visualizados en **Power BI**, donde se construyó un dashboard interactivo con los siguientes elementos:

### Indicadores (KPIs)
- **Ventas totales del mes**.
- **Unidades vendidas**.
- **Cantidad de productos**.
- **Productos con bajo stock**.
- **Ventas del mes anterior**.
- **Variación porcentual de ventas**.

Estos indicadores permiten una lectura rápida del desempeño general del negocio.

### Gráficos principales
- **Ventas totales por categoría** (gráfico de barras): comparación clara entre categorías.
- **Ventas totales por mes** (gráfico de área/línea): análisis de la tendencia temporal.
- **Ventas totales por producto** (gráfico de barras): identificación de productos líderes y rezagados.

### Filtros e interactividad
- Filtros por **categoría**, **tienda** y **rango de fechas**, que permiten al usuario explorar los datos de forma dinámica y personalizada.

---

## Conclusiones
Este proyecto demuestra un flujo completo de análisis de datos:
- Preparación y cálculo de métricas clave en **Excel**.
- Validación y análisis estructurado mediante **SQL**.
- Presentación clara e interactiva de resultados en **Power BI**.

El dashboard final facilita la identificación de patrones de venta, productos más rentables y posibles riesgos de inventario, aportando valor para la toma de decisiones estratégicas y operativas.

