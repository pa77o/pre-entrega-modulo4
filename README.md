# Pre-entrega 4 - Consultas multicapa para análisis de negocio

Script SQL con 3 consultas que combinan múltiples tablas (`clientes`, `productos`, `ventas`, `categorias`) usando `JOIN`, `GROUP BY` y `HAVING` para resolver problemas de negocio concretos.

## Contenido

- **Preparación:** creación de la tabla `categorias` y su vínculo con `productos` (no existía en el módulo anterior).
- **Consulta 1:** rentabilidad por categoría (unidades vendidas e ingreso total, filtrado con `HAVING`).
- **Consulta 2:** clientes registrados que aún no realizaron ninguna compra (`LEFT JOIN` + `COALESCE`).
- **Consulta 3:** producto más comprado y fecha de última compra por cliente.

## Cómo ejecutarlo

1. Abrí DBeaver (o pgAdmin) conectado a la base `retail_project` (creada en el módulo anterior, con las tablas `clientes`, `productos` y `ventas` ya cargadas).
2. Abrí un nuevo editor SQL apuntando a esa base.
3. Pegá el contenido de `pre-entrega-modulo4.sql` y ejecutalo completo.
4. Revisá los resultados de cada una de las 3 consultas por separado (`Ctrl+Enter` sobre cada bloque).

## Orden de ejecución

1. Bloque de preparación (crea `categorias`, agrega `categoria_id` a `productos`, carga datos).
2. Consulta 1: Rentabilidad por categoría.
3. Consulta 2: Clientes sin compras.
4. Consulta 3: Top de compras por cliente.
