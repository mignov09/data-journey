  table ventas postgres · SQL
-- ========================================
-- FACT TABLE: fact_table_ventas (PostgreSQL)
-- grano = una linea de producto por venta
-- ========================================
 
DROP TABLE IF EXISTS fact_table_ventas;
 
-- IMPORTANTE: correr primero dimension_tables_postgres.sql,
-- ya que esta tabla depende de esas 4 tablas via FOREIGN KEY.
 
CREATE TABLE fact_table_ventas (
    id_venta     SERIAL PRIMARY KEY,
    id_fecha     DATE NOT NULL REFERENCES dim_fecha(id_fecha),
    id_producto  INTEGER NOT NULL REFERENCES dim_producto(id_producto),
    id_cliente   INTEGER NOT NULL REFERENCES dim_cliente(id_cliente),
    id_tienda    INTEGER NOT NULL REFERENCES dim_tienda(id_tienda),
    id_qty       INTEGER NOT NULL,
    id_precio    NUMERIC(10,2) NOT NULL,
    id_descuento NUMERIC(4,2) NOT NULL DEFAULT 0
);
 
INSERT INTO fact_table_ventas (id_fecha, id_producto, id_cliente, id_tienda, id_qty, id_precio, id_descuento) VALUES
('2024-02-10', 501, 80, 15, 5, 32.04, 0),
('2024-02-17', 501, 82, 14, 7, 12.86, 0),
('2024-01-14', 503, 80, 14, 4, 74.44, 0.15),
('2024-02-04', 506, 87, 13, 10, 35.04, 0),
('2024-02-18', 502, 93, 12, 5, 23.99, 0),
('2024-01-07', 501, 92, 10, 6, 86.27, 0.1),
('2024-01-17', 500, 94, 14, 2, 97.58, 0.05),
('2024-01-06', 508, 89, 15, 10, 89.69, 0),
('2024-02-06', 503, 82, 10, 4, 79.58, 0),
('2024-02-24', 503, 83, 13, 5, 50.81, 0),
('2024-01-11', 505, 91, 11, 5, 73.16, 0.15),
('2024-02-11', 501, 85, 14, 4, 24.71, 0.05),
('2024-01-18', 508, 87, 15, 6, 85.86, 0),
('2024-01-15', 500, 90, 13, 5, 15.96, 0.1),
('2024-02-26', 505, 86, 15, 8, 45.61, 0.15),
('2024-01-30', 502, 88, 11, 4, 77.05, 0.1),
('2024-01-17', 509, 93, 14, 7, 42.58, 0),
('2024-02-02', 507, 82, 10, 2, 23.76, 0),
('2024-02-20', 506, 82, 13, 7, 63.63, 0.05),
('2024-02-03', 504, 80, 15, 2, 71.35, 0.1),
('2024-02-18', 504, 90, 10, 5, 49.13, 0.05),
('2024-01-01', 504, 85, 14, 2, 88.35, 0),
('2024-02-23', 508, 86, 11, 6, 78.63, 0.1),
('2024-02-19', 508, 80, 14, 6, 53.97, 0),
('2024-02-29', 505, 89, 11, 1, 31.68, 0.1),
('2024-01-06', 501, 95, 10, 9, 78.93, 0),
('2024-02-12', 507, 85, 12, 9, 88.52, 0.05),
('2024-01-14', 508, 86, 15, 5, 45.91, 0.15),
('2024-02-11', 505, 94, 14, 8, 20.89, 0),
('2024-01-05', 505, 80, 14, 9, 30.71, 0);
 
-- Indices recomendados para llaves foraneas (mejor performance en joins)
CREATE INDEX idx_fact_ventas_fecha ON fact_table_ventas(id_fecha);
CREATE INDEX idx_fact_ventas_producto ON fact_table_ventas(id_producto);
CREATE INDEX idx_fact_ventas_cliente ON fact_table_ventas(id_cliente);
CREATE INDEX idx_fact_ventas_tienda ON fact_table_ventas(id_tienda);



select * from fact_table_ventas
select * from dim_fecha
select * from dim_producto
select * from dim_tienda

WITH sell_by_store as (
select fact_table_ventas.id_tienda,fact_table_ventas.id_fecha,
dim_tienda.nombre_tienda,
dim_tienda.region,fact_table_ventas.id_producto,
fact_table_ventas.id_precio,(fact_table_ventas.id_precio*fact_table_ventas.id_qty) as total_sell_by_product
from  fact_table_ventas
INNER JOIN dim_tienda
ON fact_table_ventas.id_tienda = dim_tienda.id_tienda
order by id_producto desc
)

select id_producto,sum(total_sell_by_product) as total_amount_by_product
from sell_by_store
group by id_producto
order by sum(total_sell_by_product) desc
order by desc
