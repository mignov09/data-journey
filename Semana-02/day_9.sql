
select * from fact_table_ventas

select dim_tienda.nombre_tienda,fact_table_ventas.id_precio from fact_table_ventas
left JOIN dim_tienda 
ON fact_table_ventas.surrogate_key_tienda = dim_tienda.surrogate_key
left  JOIN dim_producto
ON fact_table_ventas.surrogate_key_tienda = dim_tienda.id_tienda



select dim_producto.nombre_producto,fact_table_ventas.id_qty from fact_table_ventas
left JOIN dim_tienda 
ON fact_table_ventas.surrogate_key_tienda = dim_tienda.surrogate_key
left  JOIN dim_producto
ON fact_table_ventas.surrogate_key_producto = dim_producto.surrogate_key
order by fact_table_ventas.id_qty desc



select dim_producto.nombre_producto,fact_table_ventas.id_qty from fact_table_ventas
left JOIN dim_tienda 
ON fact_table_ventas.surrogate_key_tienda = dim_tienda.surrogate_key
left  JOIN dim_producto
ON fact_table_ventas.surrogate_key_producto = dim_producto.surrogate_key
order by fact_table_ventas.id_qty desc



select  dim_tienda.id_tienda,fact_table_ventas.surrogate_key_cliente, dim_cliente.nombre_cliente,
fact_table_ventas.id_qty,fact_table_ventas.id_precio,avg((fact_table_ventas.id_qty*fact_table_ventas.id_precio))as total_sell_by_article ,dim_producto.nombre_producto,
fact_table_ventas.id_fecha from fact_table_ventas
left JOIN dim_cliente ON fact_table_ventas.surrogate_key_cliente = dim_cliente.surrogate_key
left JOIN dim_tienda ON fact_table_ventas.surrogate_key_tienda = dim_tienda.surrogate_key
left JOIN dim_producto ON fact_table_ventas.surrogate_key_producto = dim_producto.surrogate_key
group by dim_tienda.id_tienda,fact_table_ventas.surrogate_key_cliente,dim_cliente.nombre_cliente


UPDATE dim_cliente 
SET  ciudad ='Matamoros'
where id_cliente = 80 and  nombre_cliente='Juan Perez' and ciudad ='Puebla' and end_date='2026-08-06';

INSERT INTO dim_cliente (id_cliente, nombre_cliente, ciudad, segmento, effective_date, end_date, is_current) VALUES
(80, 'Juan Perez', 'Puebla','Regular', '2026-08-06', NULL, TRUE)

