/* task 1 Scenario:
 Məhsulların orta qiymətindən yüksək qiymətli məhsulları tapmaq*/

 select * from Production.products
 select avg(unitprice) from production.products

 select unitprice from production.products
 where unitprice >(
 select avg(unitprice) from production.products)

 /* task 2 Scenario:
 Hər müştərinin sifariş etdiyi məhsullardan ən az birinin qiyməti 50-dən yüksək 
 olub-olmadigini yoxlamaq*/
/*unitprice hem orderdetails hemde producton cedvelinde var idi,ama satilmish mehsul yazildigi ucun 
orderdetails cedveli ile muqayise etdim*/


 select * from sales.customers
 select * from sales.orders
 select * from sales.orderdetails
 select * from production.products

 select c.companyname, o.orderid, od.unitprice from sales.customers as c
        inner join sales.orders as o
        on c.custid = o.custid
        inner join sales.orderdetails as od
        on o.orderid = od.orderid
        where 50 < any(
        select od1.unitprice from sales.orderdetails as od1
        where od1.orderid = o.orderid)
        and od.unitprice > 50


/* task 3   Bütün digər məhsullardan ucuz məhsulları tapmaq*/

select *from production.products

select productname, unitprice from production.products
       where unitprice <= all(
       select unitprice from production.products)

/* task 4  Hər müştərinin son sifariş tarixini tapmaq*/
 select * from sales.customers
 select * from sales.orders

 select c.companyname, o.orderid, o.orderdate as son_sifarish_tarixi from sales.customers as c
        inner join sales.orders as o
        on c.custid = o.custid
        where o.orderdate = (
        select max(o1.orderdate) from sales.orders as o1
        where o1.custid = c.custid
        )

/* task 5 Hansı məhsullar heç bir sifarişdə istifadə olunmayıb*/

select * from production.products
select * from sales.orderdetails

select p.productname from production.products as p
       where not exists (
       select 1 from sales.orderdetails as od
       where p.productid = od.productid)