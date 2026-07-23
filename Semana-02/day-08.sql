-- ========================================
-- DIMENSION TABLES (PostgreSQL)
-- ========================================

DROP TABLE IF EXISTS dim_fecha CASCADE;
CREATE TABLE dim_fecha (
    id_fecha    DATE PRIMARY KEY,
    dia_semana  TEXT,
    dia         INTEGER,
    mes         INTEGER,
    anio        INTEGER
);

INSERT INTO dim_fecha (id_fecha, dia_semana, dia, mes, anio) VALUES
('2024-01-01', 'Lunes', 1, 1, 2024),
('2024-01-02', 'Martes', 2, 1, 2024),
('2024-01-03', 'Miercoles', 3, 1, 2024),
('2024-01-04', 'Jueves', 4, 1, 2024),
('2024-01-05', 'Viernes', 5, 1, 2024),
('2024-01-06', 'Sabado', 6, 1, 2024),
('2024-01-07', 'Domingo', 7, 1, 2024),
('2024-01-08', 'Lunes', 8, 1, 2024),
('2024-01-09', 'Martes', 9, 1, 2024),
('2024-01-10', 'Miercoles', 10, 1, 2024),
('2024-01-11', 'Jueves', 11, 1, 2024),
('2024-01-12', 'Viernes', 12, 1, 2024),
('2024-01-13', 'Sabado', 13, 1, 2024),
('2024-01-14', 'Domingo', 14, 1, 2024),
('2024-01-15', 'Lunes', 15, 1, 2024),
('2024-01-16', 'Martes', 16, 1, 2024),
('2024-01-17', 'Miercoles', 17, 1, 2024),
('2024-01-18', 'Jueves', 18, 1, 2024),
('2024-01-19', 'Viernes', 19, 1, 2024),
('2024-01-20', 'Sabado', 20, 1, 2024),
('2024-01-21', 'Domingo', 21, 1, 2024),
('2024-01-22', 'Lunes', 22, 1, 2024),
('2024-01-23', 'Martes', 23, 1, 2024),
('2024-01-24', 'Miercoles', 24, 1, 2024),
('2024-01-25', 'Jueves', 25, 1, 2024),
('2024-01-26', 'Viernes', 26, 1, 2024),
('2024-01-27', 'Sabado', 27, 1, 2024),
('2024-01-28', 'Domingo', 28, 1, 2024),
('2024-01-29', 'Lunes', 29, 1, 2024),
('2024-01-30', 'Martes', 30, 1, 2024),
('2024-01-31', 'Miercoles', 31, 1, 2024),
('2024-02-01', 'Jueves', 1, 2, 2024),
('2024-02-02', 'Viernes', 2, 2, 2024),
('2024-02-03', 'Sabado', 3, 2, 2024),
('2024-02-04', 'Domingo', 4, 2, 2024),
('2024-02-05', 'Lunes', 5, 2, 2024),
('2024-02-06', 'Martes', 6, 2, 2024),
('2024-02-07', 'Miercoles', 7, 2, 2024),
('2024-02-08', 'Jueves', 8, 2, 2024),
('2024-02-09', 'Viernes', 9, 2, 2024),
('2024-02-10', 'Sabado', 10, 2, 2024),
('2024-02-11', 'Domingo', 11, 2, 2024),
('2024-02-12', 'Lunes', 12, 2, 2024),
('2024-02-13', 'Martes', 13, 2, 2024),
('2024-02-14', 'Miercoles', 14, 2, 2024),
('2024-02-15', 'Jueves', 15, 2, 2024),
('2024-02-16', 'Viernes', 16, 2, 2024),
('2024-02-17', 'Sabado', 17, 2, 2024),
('2024-02-18', 'Domingo', 18, 2, 2024),
('2024-02-19', 'Lunes', 19, 2, 2024),
('2024-02-20', 'Martes', 20, 2, 2024),
('2024-02-21', 'Miercoles', 21, 2, 2024),
('2024-02-22', 'Jueves', 22, 2, 2024),
('2024-02-23', 'Viernes', 23, 2, 2024),
('2024-02-24', 'Sabado', 24, 2, 2024),
('2024-02-25', 'Domingo', 25, 2, 2024),
('2024-02-26', 'Lunes', 26, 2, 2024),
('2024-02-27', 'Martes', 27, 2, 2024),
('2024-02-28', 'Miercoles', 28, 2, 2024),
('2024-02-29', 'Jueves', 29, 2, 2024);

DROP TABLE IF EXISTS dim_producto CASCADE;
CREATE TABLE dim_producto (
    id_producto      INTEGER PRIMARY KEY,
    nombre_producto  TEXT NOT NULL,
    categoria        TEXT,
    precio_lista     NUMERIC(10,2)
);

INSERT INTO dim_producto (id_producto, nombre_producto, categoria, precio_lista) VALUES
(500, 'Camisa Azul', 'Accesorios', 23.35),
(501, 'Pantalon Negro', 'Accesorios', 35.63),
(502, 'Chamarra Gris', 'Ropa', 25.47),
(503, 'Tenis Blancos', 'Ropa', 65.75),
(504, 'Gorra Roja', 'Accesorios', 21.52),
(505, 'Bufanda', 'Calzado', 17.38),
(506, 'Cinturon Cafe', 'Ropa', 31.4),
(507, 'Playera Basica', 'Accesorios', 60.15),
(508, 'Sudadera Verde', 'Accesorios', 29.91),
(509, 'Short Deportivo', 'Accesorios', 67.6);

DROP TABLE IF EXISTS dim_cliente CASCADE;
CREATE TABLE dim_cliente (
    id_cliente      INTEGER PRIMARY KEY,
    nombre_cliente  TEXT NOT NULL,
    ciudad          TEXT,
    segmento        TEXT
);

INSERT INTO dim_cliente (id_cliente, nombre_cliente, ciudad, segmento) VALUES
(80, 'Juan Perez', 'Puebla', 'Regular'),
(81, 'Ana Gomez', 'Puebla', 'Nuevo'),
(82, 'Luis Torres', 'Guadalajara', 'Regular'),
(83, 'Maria Lopez', 'CDMX', 'Nuevo'),
(84, 'Carlos Diaz', 'Puebla', 'VIP'),
(85, 'Sofia Ramirez', 'Guadalajara', 'Regular'),
(86, 'Diego Flores', 'CDMX', 'VIP'),
(87, 'Laura Castillo', 'Monterrey', 'Regular'),
(88, 'Pedro Sanchez', 'Puebla', 'Regular'),
(89, 'Elena Vargas', 'Guadalajara', 'VIP'),
(90, 'Ricardo Mora', 'Tijuana', 'VIP'),
(91, 'Paola Reyes', 'Monterrey', 'Nuevo'),
(92, 'Andres Ruiz', 'Puebla', 'Nuevo'),
(93, 'Gabriela Ortiz', 'Monterrey', 'VIP'),
(94, 'Fernando Cruz', 'Monterrey', 'Nuevo'),
(95, 'Valeria Nunez', 'Guadalajara', 'Nuevo');

DROP TABLE IF EXISTS dim_tienda CASCADE;
CREATE TABLE dim_tienda (
    id_tienda      INTEGER PRIMARY KEY,
    nombre_tienda  TEXT NOT NULL,
    region         TEXT
);

INSERT INTO dim_tienda (id_tienda, nombre_tienda, region) VALUES
(10, 'Tienda Centro', 'Centro'),
(11, 'Tienda Sur', 'Sur'),
(12, 'Tienda Norte', 'Centro'),
(13, 'Tienda Plaza Mayor', 'Norte'),
(14, 'Tienda Express', 'Centro'),
(15, 'Tienda Outlet', 'Norte');