use sql_ogren;

select MIN(price) from products;--ürünler tablosunda fiyat sütununda en düþük fiyatý döndürür--
select MIN(price) AS CheapPrice from products; -- ürünler tablosundan fiyat sütunundan en ucuz fiyatý döndürür ve buna as ile tanýmlayýcý bi isim verilir--
select MIN(signup_date) as Earliest_Date from customers;--signup_date sütununda en erken tarihli olaný döndürür ve as ile tanýmlayýcý bir isim verilir--
select MIN(price) AS CheapPrice , category from products group by category;--ürünler tablosunda her kategori için en düþüp fiyatý döndürür--
select MAX(price) from products;--ürünler tablosunda fiyatý sütununnda en yüksek fiyatý döndürür--
select MAX(price) as ExpensivePrice from products;--ürünler tablosunda fiyatý en yüksek olaný döndürür ve as buna bu sütuna tanýmlayýcý bi isim verir--
select MAX(signup_date) AS Latest_Sign_Up from customers;--signup kaydý en geç olanu döndürür ve as tanýmlayýcý bir isim verir--
select MAX(price) AS ExpensivePrice , category from products group by category;--ürünler tablosunda her kategori için en yüksek fiyatý döndürür--
select COUNT(*) from products;--ürünler tablosundaki toplam satýr sayýsýný sayar--
select COUNT(product_name) from products;--product_name sütunundaki boþ olmayan tüm deðerleri döndürür--
select COUNT(DISTINCT price) from products;--ürünler tablosunda kaç farklý fiyat bulunur--
select COUNT(product_id) from products where price > 2000;--fiyatý 2000 den fazla olan ürün sayýsýný bulur--
select COUNT(*) as [kayýt_sütunu] from products;--sayým sütununa tanýmlayýcý bi isim verilir--
select COUNT(*) AS [Kayýt] , category from products group by category;--her kategori için kayýt sayýsýný döndürür--
select SUM(total_amount) from orders;--toplam total_amount miktarýný döndürür--
select SUM(total_amount) from orders where order_id = 5;--id si 5 olan sipariþin toplamý
select SUM(total_amount * 10) from orders;
select AVG(price) from products;--tüm ürünlerin ortalama fiyatýný bulur--
select AVG(price) from products where category = 'electronics';--electronics kategorisindeki ürünlerin ortalama fiyatýný bulur--
select AVG(price) as [ortalama fiyat] from products;--sütun adýna ortalama fiyat adýný verir--
select * from products where price > (select AVG(price)from products);--fiyatý ortalama fiyattan fazla olan ürünleri gösterir--
select AVG(price) as ort_fiyat , category from products group by category;--her kategori için ortalama fiyatý döndürür--


