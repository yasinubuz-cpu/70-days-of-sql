use sql_ogren;			
select * from customers;
select * from products;
select * from orders;
select first_name , email from customers; --müþteriler tablosundan first_name ve email sütunlarýný seçip getirir--
select product_name , category from products;--ürünler tablosundan product_name ve category sütunlarýný seçip getirir--
select order_date , status from orders;--sipariþler tablosundan order_date ve status sütunlarýný seçip getirir--
select distinct country from customers;  --müþteriler tablosundan birbirinden farklý(benzersiz) tüm ülkeleri seçip getirir--
select distinct category from products;--ürünler tablosundan birbirinden farklý tüm kategorileri seçer ve getirir--
select COUNT (distinct country) as different from customers;--müþteriler tablosunda birbirinden farklý kaç ülke sayýsý olduðunu gösterir--
