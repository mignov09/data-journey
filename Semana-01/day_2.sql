select * from departments
select * from employees
select * from todos

select departments.name as department_name,employees.name as employee_name,employees.salary
from departments
INNER JOIN employees
ON departments.id = employees.id
WHERE departments.name = 'HR' 


select departments.name as department_name,employees.name as employee_name,employees.salary
from departments
INNER JOIN employees
ON departments.id = employees.id
WHERE employees.salary > 70000 


select departments.name as department_name,employees.name as employee_name,employees.salary,employees.department_id
from departments
INNER JOIN employees
ON departments.id = employees.id
where employees.department_id is null


select departments.name as department_name,employees.name as employee_name,employees.salary,employees.department_id
from departments
LEFT JOIN employees
ON departments.id = employees.id



select departments.name as department_name,employees.name as employee_name,
employees.salary,employees.department_id
from departments
LEFT JOIN employees
ON departments.id = employees.id
where employees.department_id = 2




select departments.name as department_name,employees.name as employee_name,
employees.salary,employees.department_id
from departments
LEFT JOIN employees
ON departments.id = employees.id




select * from orders

--Aprende GROUP BY para agrupar filas por categoría.
select status,count(status) as total_status from orders
group by status

--Aprende HAVING para filtrar grupos después de agrupar.

--Diferencia clave: WHERE filtra filas, HAVING filtra grupos.

--Haz 3 ejercicios combinando GROUP BY + HAVING.
select status,count(status) as total_status from orders
group by status
having count(status)<3300


select product,count(product) as total_product,sum(amount) as total_amount from orders
group by product
having sum(amount)>2000000



select product,status,count(status) as status_delivered from orders
where created_at between '2025-01-01' and '2025-06-30' and status = 'pending'
group by product,status
having count(status) < 200



select product,status,MIN(amount) as max_amount_purches from orders
group by product,status


select product,avg(amount) as average_amount_purches from orders
group by product,amount
having avg(amount) < 1800


select product,amount,status from orders
where product LIKE 'T%'


select product,amount,status from orders
where product LIKE '%iPad%'

select product,amount,status from orders
where product LIKE 'T_____%S%'


---Escribe 2 consultas grandes combinando JOIN + GROUP BY + HAVING + COUNT



select * from employees
select * from departments

select departments.name,employees.name,count(employees.name) as total_employees,employees.salary from departments
INNER JOIN employees
ON departments.id = employees.id
group by departments.name,employees.name,employees.salary
having max(salary) <85000


select employees.name AS employees_name,departments.name as department_assinged from employees
left JOIN departments
ON departments.id = employees.id
group by departments.name,employees.name
having departments.name is null

select departments.name as department_assinged,count(*) as qty_employees from employees
left JOIN departments
ON departments.id = employees.id
group by departments.name
having count(*) >1


