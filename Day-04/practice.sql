use sql_ogren;
select * from customers where first_name Like 'A%';--Müþteriler tablosundan ismi a ile baþlayan müþterileri seçer ve listeler--
select * from customers where first_name like '%a%';--Müþteriler tablosundan isminde a harfi bulunan müþterileri seçer listeler--
select * from customers where first_name like '_a%';--Müþteriler tablosundan isminin ikinci harfi a olan müþterileri seçer ve listeler--
select * from customers where country like 'Spain';--Müþteriler tablosundan ülkesi Spain olan müþterileri döndürür--
select * from customers where first_name like 'a_%';--müþteriler tablosundan ismi a harfi ile baþlayan en az 3 harfli müþterileri döndürür--
select * from customers where country in ('Germany' , 'France' , 'UK');--müþteriler tablosundan almanya fransa uk olan müþterileri döndürür--
select * from products where price between 1500 and 4500;--ürünler tablosundan fiyatý 1500 ile 2000 4500 arasý olan tüm ürünleri döndürür--
select * from products where  stock between 20 and 35 and product_id in (1 ,2 ,4);--stoðu 10 ile 35 arasýnda olan tüm ürünleri döndürür. Ayrýca product_id deðeri 1, 2 veya 4 olmalýdýr--
select * from orders where order_date between '2024-04-01' and '2024-04-30';--sipariþler tablosunda 8. ayda verilen tüm sipariþleri döndürür--
select first_name , last_name , email from customers where email is null;--isim  soyisim ve email sütunlarýný ve email null olanlarý döndür--
select first_name , last_name , email from customers where email is not null;--isim  soyisim ve email sütunlarýný ve email null olmayanlarý döndür--