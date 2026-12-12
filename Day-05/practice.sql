use sql_ogren;
select * from products order by price;--ürün fiyatlarýný en düþükten en yükseðe doðru sýralar--
select * from products order by price desc;--ürün fiyatlarýný en yüksekten en düþüðe doðru sýralar--
select * from products order by product_name;--ürün isimlerini alfabetik sýrayla döndürür--
select * from products order by product_name desc;--ürün isimlerini alfabetik oranda azalan sýrayla döndürür--
select * from customers order by country , first_name;--öncelikle ülkeye göre sýralama yapar ayný ülkeye sahip olan müþterileri isimlerine göre sýralar--
select * from customers order by country asc , first_name desc;--öncelikle ülkeye göre alfabetik küçükten büyüðe sýralama yapar ayný ülkeye sahip olan müþterileri ise isimlerine göre büyükten küçüðe alfabetik sýralar--
select top 3 * from customers;--müþteriler tablosundan ilk 3 kaydý seçer ve döndürür-- 
select top 5 * from customers;--müþteriler tablosundan ilk 5 kaydý seçer ve döndürür--
select top 50 PERCENT * from customers;--müþteriler tablosundan ilk %50 lik kaydý seçer ve döndürür-- 
select top 3 * from customers where country ='Turkiye';--müþteriler tablosundan country deðeri Turkiye olan ilk üç kaydý döndürür--
select top 3 * from customers order by first_name desc;--firs_name e göre alfabetik olarak ters sýrada sýralayýn ve ilk 3 kaydý döndürür--
