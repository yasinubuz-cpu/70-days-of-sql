use sql_ogren;
select * from customers;
select country , COUNT(customer_id) AS  Customer_Number
from customers group by country;--her ülkedeki müþteri sayýsýný döndürür--
select country , COUNT(customer_id) as Customer_Number 
from customers group by country order by COUNT(customer_id) desc;--her ülkedeki müþteri sayýsýný büyükten küçüðe doðru sýlalar--
select category , COUNT(stock) as Stock_Quantity from products group by category;--her kategorideki ürün sayýsýný döndürür--
select category , COUNT(stock) as Stock_Ranking from products group by category order by COUNT(stock) desc;--her kategorideki ürün sayýsýný büyükten küçüðe sýralar--
select customer_id, COUNT(*) as Total_Orders from orders group by customer_id;--her müþterinin kaç sipariþ verdiðini gösterir--
select customer_id, SUM(total_amount)as Total from orders group by customer_id;--her müþterinin ne kadar sipariþ verdiðini gösterir--
select customer_id, MAX(total_amount) as HighestOrder from orders group by customer_id; --her müþterinin en yüksek tutarlý sipariþini gösterir--
select customer_id, MIN(total_amount) as LowestOrder from orders group by customer_id;--her müþterinin en düþük tutarlý sipariþini gösterir--
select customer_id, COUNT(*) as TotalOrders from orders where total_amount >= 500 group by customer_id;-- sadece 500 üzeri tutarlý sipariþleri gruplandýrýr--
select country , city , COUNT(*) as TotalCustomers from customers group by country , city;--sipariþleri hem þehir hem ülke olarak gruplandýrýr--
select customer_id, CAST(AVG(total_amount)As decimal(10,2)) as AvarageOrders from orders group by customer_id;--her müþterinin ortalama sipariþ tutarýný gösterir--
select customer_id, ROUND(AVG(total_amount),2) as AvarageOrders from orders group by customer_id;--her müþterinin ortalama sipariþ tutarýný gösterir--
select customer_id, AVG(total_amount) as AvaregeOrders from orders where total_amount > 999 group by customer_id;--ortlama sipariþ tutarýnýn 999 dan yüksek olan müþterileri listeler--

