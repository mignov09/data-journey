-- Tabla temporal que simula datos "crudos" que llegan de otro sistema
CREATE TEMP TABLE staging_ventas (
    id_fecha     DATE,
    id_producto  INTEGER,
    id_cliente   INTEGER,
    id_tienda    INTEGER,
    qty          INTEGER,
    precio       NUMERIC(10,2),
    descuento    NUMERIC(4,2)
);

INSERT INTO staging_ventas VALUES
('2024-01-05', 500, 80, 10, 3, 23.35, 0.00),
('2024-01-08', 503, 84, 11, 1, 65.75, 5.00),
('2024-01-12', 507, 90, 13, 2, 60.15, 10.00),
('2024-02-01', 502, 86, 14, 4, 25.47, 0.00),
('2024-02-10', 509, 93, 15, 1, 67.60, 15.00);

-- Carga al fact resolviendo los surrogate_key vigentes en un solo paso
INSERT INTO fact_table_ventas
    (id_fecha, surrogate_key_producto, surrogate_key_cliente, surrogate_key_tienda, id_qty, id_precio, id_descuento)
SELECT
    s.id_fecha,
    p.surrogate_key,
    c.surrogate_key,
    t.surrogate_key,
    s.qty,
    s.precio,
    s.descuento
FROM staging_ventas s
JOIN dim_producto p ON s.id_producto = p.id_producto AND p.is_current = TRUE
JOIN dim_cliente  c ON s.id_cliente  = c.id_cliente  AND c.is_current = TRUE
JOIN dim_tienda   t ON s.id_tienda   = t.id_tienda   AND t.is_current = TRUE;


DELETE FROM fact_table_ventas WHERE id_venta between 1 and 4 ;
select * from dim_cliente;


select  dim_tienda.id_tienda,fact_table_ventas.surrogate_key_cliente, dim_cliente.nombre_cliente,
fact_table_ventas.id_qty,fact_table_ventas.id_precio,(fact_table_ventas.id_qty*fact_table_ventas.id_precio)as total_sell_by_article ,dim_producto.nombre_producto,
fact_table_ventas.id_fecha from fact_table_ventas
left JOIN dim_cliente ON fact_table_ventas.surrogate_key_cliente = dim_cliente.surrogate_key
left JOIN dim_tienda ON fact_table_ventas.surrogate_key_tienda = dim_tienda.surrogate_key
left JOIN dim_producto ON fact_table_ventas.surrogate_key_producto = dim_producto.surrogate_key
---,fact_table_ventas.surrogate_key_cliente,fact_table_ventas.id_qty

select * from fact_table_ventas;

select* from dim_cliente;
select * from dim_producto;

select  fact_table_ventas.surrogate_key_cliente,
dim_cliente.nombre_cliente,
fact_table_ventas.id_qty,fact_table_ventas.id_precio,
fact_table_ventas.id_fecha,
CASE 
 WHEN fact_table_ventas.surrogate_key_cliente  IS NULL THEN 'Data not found'
 WHEN fact_table_ventas.id_qty IS NULL THEN 'Data not found' 
 WHEN fact_table_ventas.id_precio  IS NULL THEN 'Data not found'
 WHEN fact_table_ventas.id_fecha IS NULL THEN 'Data not found'
 ELSE 
 'Data found'
 END AS STATUS_INFO
from fact_table_ventas
RIGHT join dim_cliente
on fact_table_ventas.surrogate_key_cliente = dim_cliente.surrogate_key


WITH DATA_STATUS_INFO AS (select  fact_table_ventas.surrogate_key_cliente,
dim_cliente.nombre_cliente,
fact_table_ventas.id_qty,fact_table_ventas.id_precio,
fact_table_ventas.id_fecha,
CASE 
 WHEN fact_table_ventas.surrogate_key_cliente  IS NULL THEN 'Data not found'
 WHEN fact_table_ventas.id_qty IS NULL THEN 'Data not found' 
 WHEN fact_table_ventas.id_precio  IS NULL THEN 'Data not found'
 WHEN fact_table_ventas.id_fecha IS NULL THEN 'Data not found'
 ELSE 
 'Data found'
 END AS STATUS_INFO
from fact_table_ventas
RIGHT join dim_cliente
on fact_table_ventas.surrogate_key_cliente = dim_cliente.surrogate_key)

select status_info,COUNT(status_info)as qty from DATA_STATUS_INFO
GROUP BY status_info;


