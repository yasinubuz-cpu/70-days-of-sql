use sql_ogren                                                                                                                                                                                                                                                                                                                                                                                                                                         
select * from customers;
select * from orders;
select * from products;
select * from customers where country = 'France';--müþteriler tablosundan ülkeler için sadece france olanlarý seçer--
select * from customers where country = 'Turkiye';;--müþteriler tablosundan ülkeler için sadece turkiye olanlarý seçer--
select * from customers where city = 'Istanbul';;--müþteriler tablosundan city için sadece Istanbul olanlarý seçer--
select * from customers where customer_id = 2; --müþteriler tabolosundan customer_id 2 ye eþit olaný seçer ve gösterir--
select * from customers where customer_id > 5;--müþteriler tablosundan customer_id si 5 ten büyük olanlarý seçer ve gösterir--
select * from customers where country = 'Turkiye' and city = 'Istanbul' and customer_id > 5;-- müþteriler tablosundan country Turkiye olan ve city Istanbul olan ve customer_id si 5 ten büyük olanlarý listeler ve  gösterir--
select * from customers where country = 'Turkiye' and (first_name like'M%'or first_name like 'A%');--adý "m" ve "a" ile baþlayan türk müþterileri seçer ve listeler;
select * from customers where country ='Turkiye' and first_name like 'M%' OR first_name like 'A%');-- adý m ile baþlayan tüm türk müþterileri ve ülkeden baðýmsýz a ile baþlayan tüm müþterileri listeler parantez iki þartýda baz almasý için vardýr--
select * from customers where country = 'Germany' or country = 'USA';-- USA ve Germany li olan tüm müþterileri seçer ve listeler--
select * from customers where country = 'Spain' or country = 'Germany';--Spain ve germany li olan tüm müþterileri seçer ve listeler--
select * from customers where country ='India' or country ='UK';--india ülklesi yok ancak veya olduðu için öbür þart saðlandýðý için uk  seçti ve listeledi--
select * from customers where not country ='Germany';--müþteriler tablosundan ülkesi germany olmayan tüm müþterileri seçer ve listeler--
select * from customers where first_name not like 'A%';--müþteriler tablosundan ismi a ile baþlamayan herkesi seçer ve listeler--
select * from orders where total_amount not between 1500 and 25000;--sipariþler tablosundan tutarý 1500 ile 25000 arasýnda olmayan tüm tutarlarý seçer ve listeler--
select * from customers where city not in ('Istanbul' , 'Izmir');--þehirleri istanbul ve izmir olmayan tüm müþterilerin tümünü seçer ve listeler--
select * from customers where not customer_id > 5;--(büyük deðil) müþteriler tablosunda numaralarý beþten büyük olmayan tüm müþterileri seçer ve listeler--
select * from customers where not customer_id < 5;--(küçük deðil) müþteriler tablosunda numaralarý beþten küçük olmayan tüm müþterileri seçer ve listeler--







































          