-- Ventas totales por producto
USE ventas_productos;
SELECT 
    productos.producto,
    SUM(ventas.cantidad * productos.precio_unitario) AS ventas_totales
FROM ventas
JOIN productos 
    ON ventas.producto_id = productos.producto_id
GROUP BY productos.producto
ORDER BY ventas_totales DESC;

-- Productos con stock bajo
SELECT producto, stock
FROM productos
WHERE stock < 30;
