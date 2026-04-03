-- 1
select 
	* 
from shop.products
;
select 
	name
,	phone 
from shop.shippers
;
-- 2
select 
	avg(price)
,	max(price)
,	min(price)
from shop.products
;
-- 3
select
	distinct category_id
,	price
from shop.products
order by price desc
limit 10 
;
-- 4
select
	*
from shop.products
where price between 20 and 100
-- чуть не зрозуміла умова задачі, може таке малось на увазі
select
	count(*)
from shop.products
where price between 20 and 100
;
-- 5
select
	supplier_id
,	count(*)	as countProduct
,	round(avg(price), 2) as avgPrice
from shop.products
group by supplier_id
;