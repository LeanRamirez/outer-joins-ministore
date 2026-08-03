-- ══════════════════════════════════════════
-- MiniStore — Soluciones con Outer JOINs
-- Autor: Leandro Maximiliano Ramirez
-- Fecha: 03/08/2026
-- ══════════════════════════════════════════

-- ── CONSULTA 1: LEFT JOIN ─────────────────
-- Pregunta de negocio: ¿Qué productos del catálogo nunca fueron vendidos?
-- Mostrá todos los productos y sus ventas asociadas.
-- Los productos sin ventas aparecerán con NULL en las columnas de ventas.

-- [Tu consulta aquí]

SELECT
    p.producto_id,
    p.nombre,
    p.precio,
    v.venta_id,
    v.cantidad,
    v.fecha_venta
    
FROM productos p
LEFT JOIN ventas v ON v.producto_id = p.producto_id
WHERE v.venta_id IS NULL

--Los productos del catálogo que nunca fueron vendidos son los productos con id = 108 con nombre Hub USB-C 7p y id = 109 con nombre Parlante Bluetooth.

    


-- ── CONSULTA 2: RIGHT JOIN ────────────────
-- Pregunta de negocio: ¿Existen ventas registradas con productos
-- que no figuran en nuestro catálogo? (posible error de carga de datos)
-- Los registros huérfanos aparecerán con NULL en las columnas de productos.

-- [Tu consulta aquí]

SELECT
    v.venta_id,
    v.producto_id,
    p.nombre,
    p.precio,
    v.cantidad,
    v.fecha_venta

FROM productos p
RIGHT JOIN ventas v on p.producto_id = v.producto_id
WHERE p.nombre IS NULL

-- Existe una venta registra en la fecha 2024-03-25 que es un posible error de carga, ya que no existe producto en el catalogo com id = 999 para esa venta


-- ── CONSULTA 3: FULL OUTER JOIN ───────────
-- Pregunta de negocio: Vista completa de auditoría que muestre
-- todos los productos y todas las ventas sin perder ninguna fila,
-- identificando tanto productos sin ventas como ventas sin producto.

-- [Tu consulta aquí]

SELECT 
    p.producto_id,
    p.nombre,
    p.categoria,
    p.precio,
    v.cantidad,
    v.fecha_venta
FROM productos p
FULL OUTER JOIN ventas v ON p.producto_id = v.producto_id