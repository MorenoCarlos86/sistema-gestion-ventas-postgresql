-- MODULO 3 - CHECKPOINT DQL
-- Proyecto: Sistema de Gestion de Ventas
-- Estudiante: Carlos Moreno
-- Base de datos: gestion_ventas

-- =====================================
-- CONSULTA 1: INNER JOIN
-- Objetivo: Mostrar las ventas con sus
-- clientes, productos e importes.
-- =====================================

SELECT
    v.id_venta,
    c.nombre AS cliente,
    c.apellido,
    p.nombre AS producto,
    v.cantidad,
    p.precio,
    v.cantidad * p.precio AS total_venta
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos p
    ON v.id_producto = p.id_producto
ORDER BY v.id_venta;
-- =====================================
-- CONSULTA 2: LEFT JOIN
-- Objetivo: Identificar productos
-- que nunca fueron vendidos.
-- =====================================

SELECT
    p.id_producto,
    p.nombre AS producto,
    p.precio,
    p.stock
FROM productos p
LEFT JOIN ventas v
    ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL
ORDER BY p.nombre;
-- =====================================
-- CONSULTA 3: GROUP BY + SUM
-- Objetivo: Calcular el total vendido
-- por cada producto.
-- =====================================

SELECT
    p.nombre AS producto,
    SUM(v.cantidad) AS unidades_vendidas,
    SUM(v.cantidad * p.precio) AS total_ventas
FROM ventas v
INNER JOIN productos p
    ON v.id_producto = p.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY total_ventas DESC;
-- =====================================
-- CONSULTA 4: CTE (WITH)
-- Objetivo: Calcular el total gastado
-- y la cantidad de compras por cliente.
-- =====================================

WITH resumen_clientes AS (
    SELECT
        v.id_cliente,
        COUNT(v.id_venta) AS cantidad_compras,
        SUM(v.cantidad * p.precio) AS total_gastado
    FROM ventas v
    INNER JOIN productos p
        ON v.id_producto = p.id_producto
    GROUP BY v.id_cliente
)

SELECT
    c.nombre,
    c.apellido,
    r.cantidad_compras,
    r.total_gastado
FROM resumen_clientes r
INNER JOIN clientes c
    ON r.id_cliente = c.id_cliente
ORDER BY r.total_gastado DESC;
-- =====================================
-- CONSULTA 5: TOP 3 PRODUCTOS
-- Objetivo: Identificar los tres
-- productos con mayores ingresos.
-- =====================================

SELECT
    p.nombre AS producto,
    SUM(v.cantidad) AS unidades_vendidas,
    SUM(v.cantidad * p.precio) AS ingresos_totales
FROM ventas v
INNER JOIN productos p
    ON v.id_producto = p.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY ingresos_totales DESC
LIMIT 3;