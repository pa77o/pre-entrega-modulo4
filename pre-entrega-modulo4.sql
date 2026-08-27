-- =========================================================
-- Pre-entrega 4: Consultas multicapa para análisis de negocio
-- Base: retail_project (clientes, productos, ventas, categorias)
-- =========================================================

-- ---------------------------------------------------------
-- Preparación: agregar tabla categorias y vincularla a productos
-- (no existía en el módulo anterior, se suma para este ejercicio)
-- ---------------------------------------------------------

CREATE TABLE categorias (
    categoria_id SERIAL PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL UNIQUE
);

ALTER TABLE productos
ADD COLUMN categoria_id INT REFERENCES categorias(categoria_id);

INSERT INTO categorias (nombre_categoria) VALUES
('Periféricos'),
('Monitores'),
('Audio');

-- Asignar categorías a los productos ya cargados
UPDATE productos SET categoria_id = 1 WHERE nombre_producto IN ('Teclado Mecánico', 'Mouse Gaming', 'Alfombrilla XL');
UPDATE productos SET categoria_id = 2 WHERE nombre_producto = 'Monitor 24"';
UPDATE productos SET categoria_id = 3 WHERE nombre_producto = 'Auriculares Bluetooth';

-- =========================================================
-- 1. Rentabilidad por categoría
-- Problema de negocio: ¿qué categorías de productos generan más
-- ingresos y volumen de ventas? Sirve para decidir en qué categorías
-- invertir stock o marketing. Se filtran (HAVING) solo las categorías
-- que superan las 3 unidades vendidas en total, para descartar
-- categorías con ventas marginales.
-- =========================================================
SELECT
    cat.nombre_categoria,
    SUM(v.cantidad) AS unidades_vendidas,
    SUM(v.cantidad * p.precio) AS ingreso_total
FROM ventas v
JOIN productos p ON v.producto_id = p.producto_id
JOIN categorias cat ON p.categoria_id = cat.categoria_id
GROUP BY cat.nombre_categoria
HAVING SUM(v.cantidad) > 3;

-- =========================================================
-- 2. Clientes sin compras ("Clientes Escurridizos")
-- Problema de negocio: ¿qué clientes registrados nunca compraron?
-- Son candidatos para campañas de reactivación / primer incentivo
-- de compra. Se usa LEFT JOIN para conservar a los clientes aunque
-- no tengan ventas asociadas, y COALESCE para mostrar 0 en lugar
-- de NULL en el conteo de compras.
-- =========================================================
SELECT
    c.cliente_id,
    c.nombre,
    c.email,
    COALESCE(COUNT(v.venta_id), 0) AS cantidad_compras
FROM clientes c
LEFT JOIN ventas v ON c.cliente_id = v.cliente_id
GROUP BY c.cliente_id, c.nombre, c.email
HAVING COUNT(v.venta_id) = 0;

-- =========================================================
-- 3. Top de compras por cliente
-- Problema de negocio: para cada cliente, identificar qué producto
-- compra con más frecuencia y cuándo fue su última compra. Sirve
-- para personalizar recomendaciones y detectar clientes inactivos
-- hace tiempo.
-- =========================================================
SELECT
    c.nombre AS nombre_cliente,
    p.nombre_producto,
    COUNT(v.venta_id) AS veces_comprado,
    MAX(v.fecha_venta) AS ultima_compra
FROM clientes c
JOIN ventas v ON c.cliente_id = v.cliente_id
JOIN productos p ON v.producto_id = p.producto_id
GROUP BY c.nombre, p.nombre_producto
ORDER BY c.nombre, veces_comprado DESC;
