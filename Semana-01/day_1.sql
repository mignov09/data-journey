
select id,customer,product,status from orders
where id = 18

select customer,product,amount,status from orders
where status = 'shipped'

select product,amount from orders
where amount =1500

select id,customer,product,amount,created_at from orders
where product= 'iPhone 15'



select id,customer,product,amount,created_at from orders
where customer = 'Carlos Mendoza'






select DISTINCT product,status,created_at from orders
ORDER BY created_at DESC
LIMIT 10

SELECT id,customer,product,amount,status from orders
where amount > 2000
order by amount desc
Limit 10


SELECT  DISTINCT customer,product,amount from orders
where amount < 2000
order by amount desc
Limit 5

Select product,amount,created_at from orders
where status = 'shipped'
order by created_at DESC



--comments


select id,customer,product,status,created_at from orders
WHERE product LIKE '%TV%';

select id,customer,product,amount,status,created_at from orders
WHERE amount < 1000;


select product,status,created_at from orders
where status = 'delivered'
order by created_at asc

--



select id,customer,product,amount,status,created_at from orders
where product = 'Smart TV 55"' and amount > 2000



select id,customer,product,amount,status,created_at from orders
where created_at  between  '2023-01-01' AND '2026-12-31'
AND status = 'delivered'
order by  created_at desc

select id,customer,product,amount,status,created_at from orders
where product IN('iPhone 15','Router WiFi 6','Consola PS5') and created_at  between  '2023-01-01' AND '2026-12-31'
and status = 'processing'
order by created_at DESC

select id,customer,product,amount,status,created_at from orders
WHERE amount between 2000 and 3000
LIMIT 10


SELECT customer,sum(amount)as purches_total_amount from orders
group by customer
order by purches_total_amount desc
limit 10




SELECT customer,sum(amount)as purches_total_amount_delivered from orders
where status = 'delivered'
group by customer
order by purches_total_amount_delivered desc
limit 10



select customer,product,count(product)item_qty,sum(amount) as total_purches_amount from orders
where product = 'Smart TV 55"'
and status = 'delivered'
group by customer,product
order by total_purches_amount desc


select customer,product,amount,created_at from orders
where created_at between '2024-01-01' and '2026-12-31'
order by created_at desc
limit 100

