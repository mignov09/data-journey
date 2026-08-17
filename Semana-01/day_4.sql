-- =====================================================
-- TABLA 1: EMPLEADOS
-- =====================================================
CREATE TABLE empleados (
    id_empleado SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    puesto VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    ciudad VARCHAR(50),
    activo BOOLEAN DEFAULT true
);

-- =====================================================
-- TABLA 2: VENTAS
-- =====================================================
CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    id_empleado INTEGER REFERENCES empleados(id_empleado),
    fecha_venta DATE NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    producto VARCHAR(100) NOT NULL,
    region VARCHAR(50),
    cantidad INTEGER NOT NULL
);

-- =====================================================
-- TABLA 3: HISTORIAL_SALARIOS
-- =====================================================
CREATE TABLE historial_salarios (
    id_historial SERIAL PRIMARY KEY,
    id_empleado INTEGER REFERENCES empleados(id_empleado),
    fecha_cambio DATE NOT NULL,
    salario_anterior DECIMAL(10,2),
    salario_nuevo DECIMAL(10,2),
    motivo VARCHAR(100)
);

-- =====================================================
-- TABLA 4: PRODUCTOS
-- =====================================================
CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INTEGER NOT NULL
);


-- =====================================================
-- DATOS PARA EMPLEADOS
-- =====================================================
INSERT INTO empleados (nombre, departamento, puesto, salario, fecha_contratacion, ciudad) VALUES
-- Departamento de IT
('Ana García', 'IT', 'Desarrollador Senior', 75000.00, '2020-01-15', 'Madrid'),
('Carlos López', 'IT', 'Desarrollador Senior', 75000.00, '2019-03-20', 'Madrid'),
('María Rodríguez', 'IT', 'Desarrollador Junior', 45000.00, '2021-06-10', 'Barcelona'),
('Juan Martínez', 'IT', 'DevOps Engineer', 68000.00, '2020-11-01', 'Madrid'),
('Laura Sánchez', 'IT', 'QA Engineer', 55000.00, '2022-02-14', 'Valencia'),

-- Departamento de Ventas
('Pedro Gómez', 'Ventas', 'Gerente Ventas', 82000.00, '2018-05-22', 'Barcelona'),
('Sofía Ruiz', 'Ventas', 'Ejecutivo Ventas', 62000.00, '2019-09-10', 'Madrid'),
('Miguel Hernández', 'Ventas', 'Ejecutivo Ventas', 62000.00, '2020-07-15', 'Barcelona'),
('Elena Díaz', 'Ventas', 'Ejecutivo Ventas', 62000.00, '2021-01-30', 'Valencia'),
('David Fernández', 'Ventas', 'Asistente Ventas', 38000.00, '2022-08-05', 'Madrid'),

-- Departamento de Marketing
('Carmen Torres', 'Marketing', 'Director Marketing', 72000.00, '2019-12-01', 'Madrid'),
('Javier Ramírez', 'Marketing', 'Especialista SEO', 52000.00, '2020-10-20', 'Barcelona'),
('Patricia Vega', 'Marketing', 'Community Manager', 48000.00, '2021-05-15', 'Madrid'),
('Roberto Morales', 'Marketing', 'Analista Marketing', 49000.00, '2022-03-12', 'Valencia'),
('Isabel Castro', 'Marketing', 'Diseñador', 51000.00, '2021-11-25', 'Barcelona'),

-- Departamento de RRHH
('Francisco Ortiz', 'RRHH', 'Director RRHH', 69000.00, '2017-04-18', 'Madrid'),
('Marta Iglesias', 'RRHH', 'Técnico RRHH', 53000.00, '2020-08-30', 'Barcelona'),
('Antonio Navarro', 'RRHH', 'Técnico RRHH', 53000.00, '2021-02-28', 'Valencia'),
('Rosa Jiménez', 'RRHH', 'Reclutador', 48000.00, '2022-07-01', 'Madrid'),

-- Departamento de Finanzas
('José Moreno', 'Finanzas', 'Director Financiero', 85000.00, '2016-09-15', 'Madrid'),
('Teresa Díaz', 'Finanzas', 'Contador Senior', 64000.00, '2019-04-22', 'Barcelona'),
('Alberto Gil', 'Finanzas', 'Contador Junior', 42000.00, '2021-10-10', 'Valencia'),
('Beatriz Serrano', 'Finanzas', 'Analista Financiero', 58000.00, '2020-12-05', 'Madrid');

-- =====================================================
-- DATOS PARA VENTAS
-- =====================================================
INSERT INTO ventas (id_empleado, fecha_venta, monto, producto, region, cantidad) VALUES
-- Ventas de Ana García (id=1)
(1, '2024-01-05', 1500.00, 'Software Pro', 'Madrid', 3),
(1, '2024-01-12', 2300.00, 'Hardware Elite', 'Barcelona', 2),
(1, '2024-01-19', 1800.00, 'Software Pro', 'Madrid', 4),
(1, '2024-01-26', 3200.00, 'Hardware Elite', 'Valencia', 3),

-- Ventas de Carlos López (id=2)
(2, '2024-01-03', 2100.00, 'Software Pro', 'Barcelona', 5),
(2, '2024-01-17', 2800.00, 'Hardware Elite', 'Madrid', 2),
(2, '2024-01-24', 1500.00, 'Software Pro', 'Barcelona', 3),

-- Ventas de María Rodríguez (id=3)
(3, '2024-01-08', 950.00, 'Software Basic', 'Madrid', 4),
(3, '2024-01-22', 1200.00, 'Software Basic', 'Valencia', 5),

-- Ventas de Pedro Gómez (id=6)
(6, '2024-01-02', 4500.00, 'Hardware Elite', 'Barcelona', 4),
(6, '2024-01-16', 5200.00, 'Software Pro', 'Madrid', 7),
(6, '2024-01-30', 3800.00, 'Hardware Elite', 'Barcelona', 3),

-- Ventas de Sofía Ruiz (id=7)
(7, '2024-01-09', 3200.00, 'Software Pro', 'Madrid', 6),
(7, '2024-01-23', 4100.00, 'Hardware Elite', 'Valencia', 3),

-- Ventas de Elena Díaz (id=9)
(9, '2024-01-15', 2800.00, 'Software Pro', 'Valencia', 5),
(9, '2024-01-29', 1500.00, 'Software Basic', 'Barcelona', 4),

-- Ventas de Carmen Torres (id=11)
(11, '2024-01-07', 1200.00, 'Software Basic', 'Madrid', 3),
(11, '2024-01-21', 1800.00, 'Software Pro', 'Barcelona', 2),

-- Ventas de José Moreno (id=20)
(20, '2024-01-14', 3500.00, 'Hardware Elite', 'Madrid', 2),
(20, '2024-01-28', 4200.00, 'Software Pro', 'Barcelona', 5);

-- =====================================================
-- DATOS PARA HISTORIAL_SALARIOS
-- =====================================================
INSERT INTO historial_salarios (id_empleado, fecha_cambio, salario_anterior, salario_nuevo, motivo) VALUES
-- Ana García (id=1)
(1, '2021-01-01', 65000.00, 70000.00, 'Evaluación anual'),
(1, '2022-01-01', 70000.00, 73000.00, 'Evaluación anual'),
(1, '2023-01-01', 73000.00, 75000.00, 'Evaluación anual'),

-- Carlos López (id=2)
(2, '2020-06-01', 68000.00, 71000.00, 'Promoción'),
(2, '2022-01-01', 71000.00, 73000.00, 'Evaluación anual'),
(2, '2023-01-01', 73000.00, 75000.00, 'Evaluación anual'),

-- Pedro Gómez (id=6)
(6, '2019-01-01', 72000.00, 76000.00, 'Evaluación anual'),
(6, '2020-01-01', 76000.00, 79000.00, 'Evaluación anual'),
(6, '2021-06-01', 79000.00, 82000.00, 'Promoción a Gerente'),

-- Carmen Torres (id=11)
(11, '2020-01-01', 62000.00, 66000.00, 'Evaluación anual'),
(11, '2021-01-01', 66000.00, 69000.00, 'Evaluación anual'),
(11, '2022-01-01', 69000.00, 72000.00, 'Promoción a Director');

-- =====================================================
-- DATOS PARA PRODUCTOS
-- =====================================================
INSERT INTO productos (nombre_producto, categoria, precio, stock) VALUES
('Software Pro', 'Software', 599.99, 45),
('Software Basic', 'Software', 299.99, 120),
('Hardware Elite', 'Hardware', 899.99, 18),
('Hardware Standard', 'Hardware', 499.99, 56),
('Consultoría Premium', 'Servicios', 250.00, 999),
('Soporte Técnico', 'Servicios', 150.00, 999),
('Cloud Storage 1TB', 'Cloud', 99.99, 200),
('Cloud Storage 5TB', 'Cloud', 399.99, 75);







select * from empleados
select * from historial_salarios
select * from ventas



select ROW_NUMBER() OVER(order by departamento) as ranking_by_salary,
nombre,departamento,puesto,salario
from empleados 



select rank()OVER(order by salario desc) as ranking_by_salary,
nombre,departamento,puesto,salario
from empleados 



select dense_rank()OVER(order by salario desc) as ranking_by_salary,
nombre,departamento,puesto,salario
from empleados 




WITH salary_history as (select empleados.departamento,
empleados.nombre,historial_salarios.salario_anterior,
historial_salarios.salario_nuevo,historial_salarios.fecha_cambio
 from empleados 
left join historial_salarios on empleados.id_empleado = historial_salarios.id_empleado
)

select row_number() OVER(partition by nombre,departamento order by salario_nuevo)
,departamento,nombre,salario_anterior,
salario_anterior - lag(salario_anterior) over(order by nombre) as diferencia_salario_anterior,salario_nuevo,
salario_nuevo - lag(salario_nuevo) over(order by nombre)  as diferencia_salario_nuevo,fecha_cambio
from salary_history
where salario_nuevo is not null and salario_anterior is not null
and nombre ='Ana García'
order by nombre




WITH salary_history as (select empleados.departamento,
empleados.nombre,historial_salarios.salario_anterior,
historial_salarios.salario_nuevo,historial_salarios.fecha_cambio
 from empleados 
left join historial_salarios on empleados.id_empleado = historial_salarios.id_empleado
)

select row_number() OVER(partition by nombre,departamento order by salario_nuevo)
,departamento,nombre,salario_anterior,salario_nuevo,
fecha_cambio
from salary_history
where salario_nuevo is not null and salario_anterior is not null





WITH salary_comparation as (select empleados.departamento,empleados.salario,
empleados.nombre,historial_salarios.salario_anterior,
historial_salarios.salario_nuevo,historial_salarios.fecha_cambio
 from empleados 
inner join historial_salarios on empleados.id_empleado = historial_salarios.id_empleado
)

select  row_number() OVER(partition by departamento order by fecha_cambio,nombre asc),
departamento,nombre,salario_nuevo,salario,lead(salario) over(order by salario) - salario_nuevo as  diferencia ,fecha_cambio
from salary_comparation
where fecha_cambio between '2019-01-01' and '2024-01-01'
and nombre = 'Pedro Gómez'






