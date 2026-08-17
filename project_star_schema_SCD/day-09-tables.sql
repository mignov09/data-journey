-- ========================================================
-- ESQUEMA SCD TIPO 2 (PostgreSQL)
-- dim_fecha: SIN SCD2 (calendario, no cambia con el tiempo)
-- dim_producto, dim_cliente, dim_tienda: CON SCD2
-- fact_table_ventas: referencia surrogate_key de cada dimensión
-- ========================================================

-- ========================================================
-- DIM_FECHA (sin SCD2 -- llave natural = primary key)
-- ========================================================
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


-- ========================================================
-- DIM_PRODUCTO (SCD Tipo 2)
-- ========================================================
DROP TABLE IF EXISTS dim_producto CASCADE;
CREATE TABLE dim_producto (
    surrogate_key    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_producto      INTEGER NOT NULL,          -- llave natural (de negocio)
    nombre_producto  TEXT NOT NULL,
    categoria        TEXT,
    precio_lista     NUMERIC(10,2),
    effective_date   DATE NOT NULL DEFAULT '2024-01-01',
    end_date         DATE,                      -- NULL = version vigente
    is_current       BOOLEAN NOT NULL DEFAULT TRUE
);

-- Evita que un mismo id_producto tenga dos versiones vigentes al mismo tiempo
CREATE UNIQUE INDEX uq_producto_current
    ON dim_producto (id_producto)
    WHERE is_current = TRUE;

INSERT INTO dim_producto (id_producto, nombre_producto, categoria, precio_lista, effective_date, end_date, is_current) VALUES
(500, 'Camisa Azul',      'Accesorios', 23.35, '2024-01-01', NULL, TRUE),
(501, 'Pantalon Negro',   'Accesorios', 35.63, '2024-01-01', NULL, TRUE),
(502, 'Chamarra Gris',    'Ropa',       25.47, '2024-01-01', NULL, TRUE),
(503, 'Tenis Blancos',    'Ropa',       65.75, '2024-01-01', NULL, TRUE),
(504, 'Gorra Roja',       'Accesorios', 21.52, '2024-01-01', NULL, TRUE),
(505, 'Bufanda',          'Calzado',    17.38, '2024-01-01', NULL, TRUE),
(506, 'Cinturon Cafe',    'Ropa',       31.40, '2024-01-01', NULL, TRUE),
(507, 'Playera Basica',   'Accesorios', 60.15, '2024-01-01', NULL, TRUE),
(508, 'Sudadera Verde',   'Accesorios', 29.91, '2024-01-01', NULL, TRUE),
(509, 'Short Deportivo',  'Accesorios', 67.60, '2024-01-01', NULL, TRUE);


-- ========================================================
-- DIM_CLIENTE (SCD Tipo 2)
-- ========================================================
DROP TABLE IF EXISTS dim_cliente CASCADE;
CREATE TABLE dim_cliente (
    surrogate_key    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cliente       INTEGER NOT NULL,          -- llave natural (de negocio)
    nombre_cliente   TEXT NOT NULL,
    ciudad           TEXT,
    segmento         TEXT,
    effective_date   DATE NOT NULL DEFAULT '2024-01-01',
    end_date         DATE,
    is_current       BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE UNIQUE INDEX uq_cliente_current
    ON dim_cliente (id_cliente)
    WHERE is_current = TRUE;

INSERT INTO dim_cliente (id_cliente, nombre_cliente, ciudad, segmento, effective_date, end_date, is_current) VALUES
(80, 'Juan Perez',      'Puebla',      'Regular', '2024-01-01', NULL, TRUE),
(81, 'Ana Gomez',       'Puebla',      'Nuevo',   '2024-01-01', NULL, TRUE),
(82, 'Luis Torres',     'Guadalajara', 'Regular', '2024-01-01', NULL, TRUE),
(83, 'Maria Lopez',     'CDMX',        'Nuevo',   '2024-01-01', NULL, TRUE),
(84, 'Carlos Diaz',     'Puebla',      'VIP',     '2024-01-01', NULL, TRUE),
(85, 'Sofia Ramirez',   'Guadalajara', 'Regular', '2024-01-01', NULL, TRUE),
(86, 'Diego Flores',    'CDMX',        'VIP',     '2024-01-01', NULL, TRUE),
(87, 'Laura Castillo',  'Monterrey',   'Regular', '2024-01-01', NULL, TRUE),
(88, 'Pedro Sanchez',   'Puebla',      'Regular', '2024-01-01', NULL, TRUE),
(89, 'Elena Vargas',    'Guadalajara', 'VIP',     '2024-01-01', NULL, TRUE),
(90, 'Ricardo Mora',    'Tijuana',     'VIP',     '2024-01-01', NULL, TRUE),
(91, 'Paola Reyes',     'Monterrey',   'Nuevo',   '2024-01-01', NULL, TRUE),
(92, 'Andres Ruiz',     'Puebla',      'Nuevo',   '2024-01-01', NULL, TRUE),
(93, 'Gabriela Ortiz',  'Monterrey',   'VIP',     '2024-01-01', NULL, TRUE),
(94, 'Fernando Cruz',   'Monterrey',   'Nuevo',   '2024-01-01', NULL, TRUE),
(95, 'Valeria Nunez',   'Guadalajara', 'Nuevo',   '2024-01-01', NULL, TRUE);


-- ========================================================
-- DIM_TIENDA (SCD Tipo 2)
-- ========================================================
DROP TABLE IF EXISTS dim_tienda CASCADE;
CREATE TABLE dim_tienda (
    surrogate_key    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_tienda        INTEGER NOT NULL,          -- llave natural (de negocio)
    nombre_tienda    TEXT NOT NULL,
    region           TEXT,
    effective_date   DATE NOT NULL DEFAULT '2024-01-01',
    end_date         DATE,
    is_current       BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE UNIQUE INDEX uq_tienda_current
    ON dim_tienda (id_tienda)
    WHERE is_current = TRUE;

INSERT INTO dim_tienda (id_tienda, nombre_tienda, region, effective_date, end_date, is_current) VALUES
(10, 'Tienda Centro',       'Centro', '2024-01-01', NULL, TRUE),
(11, 'Tienda Sur',          'Sur',    '2024-01-01', NULL, TRUE),
(12, 'Tienda Norte',        'Centro', '2024-01-01', NULL, TRUE),
(13, 'Tienda Plaza Mayor',  'Norte',  '2024-01-01', NULL, TRUE),
(14, 'Tienda Express',      'Centro', '2024-01-01', NULL, TRUE),
(15, 'Tienda Outlet',       'Norte',  '2024-01-01', NULL, TRUE);


-- ========================================================
-- FACT_TABLE_VENTAS
-- Referencia el surrogate_key vigente de cada dimension
-- ========================================================
DROP TABLE IF EXISTS fact_table_ventas CASCADE;
CREATE TABLE fact_table_ventas (
    id_venta                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_fecha                DATE NOT NULL REFERENCES dim_fecha(id_fecha),
    surrogate_key_producto  BIGINT NOT NULL REFERENCES dim_producto(surrogate_key),
    surrogate_key_cliente   BIGINT NOT NULL REFERENCES dim_cliente(surrogate_key),
    surrogate_key_tienda    BIGINT NOT NULL REFERENCES dim_tienda(surrogate_key),
    id_qty                  INTEGER,
    id_precio                NUMERIC(10,2),
    id_descuento             NUMERIC(4,2)
);


-- ========================================================
-- EJEMPLO: como cargar una venta eligiendo el surrogate_key
-- vigente en la fecha de la venta (esto va en tu proceso ETL)
-- ========================================================
-- INSERT INTO fact_table_ventas
--     (id_fecha, surrogate_key_producto, surrogate_key_cliente, surrogate_key_tienda, id_qty, id_precio, id_descuento)
-- SELECT
--     '2024-01-15',
--     (SELECT surrogate_key FROM dim_producto WHERE id_producto = 500 AND is_current = TRUE),
--     (SELECT surrogate_key FROM dim_cliente  WHERE id_cliente  = 80  AND is_current = TRUE),
--     (SELECT surrogate_key FROM dim_tienda   WHERE id_tienda   = 10  AND is_current = TRUE),
--     2, 23.35, 0.00;


-- ========================================================
-- EJEMPLO: JOIN para reportes (simple, por surrogate_key)
-- ========================================================
-- SELECT
--     f.id_venta,
--     f.id_fecha,
--     p.nombre_producto,
--     p.categoria,
--     c.nombre_cliente,
--     c.ciudad,
--     t.nombre_tienda,
--     t.region,
--     f.id_qty,
--     f.id_precio,
--     f.id_descuento
-- FROM fact_table_ventas f
-- JOIN dim_producto p ON f.surrogate_key_producto = p.surrogate_key
-- JOIN dim_cliente  c ON f.surrogate_key_cliente  = c.surrogate_key
-- JOIN dim_tienda   t ON f.surrogate_key_tienda   = t.surrogate_key
-- JOIN dim_fecha    d ON f.id_fecha               = d.id_fecha;