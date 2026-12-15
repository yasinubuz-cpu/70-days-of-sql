use sql_ogren;
select first_name, last_name , city  from customers where country ='Turkiye';--Türkiyedeki müþterilerin isim soyisim ve þehirlerini döndürür--
select * from products where category = 'Electronics' order by price desc;--Elektronik ürünleri pahalýdan ucuza sýralar ve döndürür--
select * from products where stock = 0;--Stoðu biten ürünleri listeler ve döndürür--
select * from products where price between 500 and 5000;--Fiyatlarý 500 ile 5000 arasý olan ürünleri listeler--
select * from products where product_name like '%o%';--Ýsmi içerisinde o harfi olan ürünleri listeler ve döndürür--
select * from orders where status in ('cancelled' , 'returned');--iade ve iptal edilmiþ sipariþleri listeler--
select * from orders where status = 'shipped' and order_date >= '2024-01-01' and order_date < '2024-04-01';--2024 ün ilk 3 ayýndaki kargolanmýþ sipariþleri listeler--
select * from orders where status = 'delivered' and order_date >= '2024-01-01' and order_date < '2024-03-01';--2024 ün ilk 2 ayýndaki teslim edilmiþ sipariþleri listeler--
select TOP 5 * from orders order by total_amount desc;--Tutarý en yüksek 5 sipariþi getirir--
select * from customers where email like '%@gmail.com' and country <> 'Turkiye';--e-posta gmail olup Türkiye dýþýnda yaþayan müþterileri listele--
select * from customers where signup_date >= '2023-07-01';--2023 ün ikinci yarýsý kayýt olan müþterileri listeler--
select * from products where price < 100 and stock > 300;--fiyatý 100 üm altýnda ve stoðu 300 ün üstünde olan ürünleri listeler--
select
CONCAT(first_name,' ',last_name)AS FullName,
  SUBSTRING( email, CHARINDEX('@',email) + 1,--her müþteri için ad soyad birleþtirir ve eposta alaný listeler null olmayanlarý--
  LEN(email)
  )AS EmailDomain From customers  where email is not null;
  SELECT 'Ad: ' + product_name + '-Fiyat: ' + CAST(price AS varchar(20))AS ProductInfo
  FROM  products;

  select 'Ýsim: ' + first_name + '-Fiyat: ' + CAST(total_amount AS varchar(30))AS OrderInfo
  from orders, customers;--müþterinin isimleriyle birlikte  yaptýklarý alýþveriþ tutarlarýný listeler--
  select country from customers where city is null;--þehri bilinmeyene müþterinin ülkesini listele--
  select DISTINCT status from orders;--orders tablosundan bulunan durumlarý tekrarsýz listeleme--
   select top 5 * from products where category in ('Electronics' , 'Accessories')
   and price between 500 and 5000 and product_name like '%p%'
   order by price desc;--burada  ýn, like ,between order by ve top ayný sorduga--
   
