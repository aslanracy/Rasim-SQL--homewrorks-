

CREATE TABLE ShippingCostRules (
    MinFreight DECIMAL(10,2),
    MaxFreight DECIMAL(10,2),
    ShippingType VARCHAR(20)
);
INSERT INTO ShippingCostRules (MinFreight, MaxFreight, ShippingType)
VALUES
(0, 50, 'Standard'),
(51, 100, 'Express'),
(101, 500, 'Premium');


CREATE TABLE PriceCategory (
    MinPrice DECIMAL(10,2),
    MaxPrice DECIMAL(10,2),
    PriceLevel VARCHAR(20)
);

INSERT INTO PriceCategory (MinPrice, MaxPrice, PriceLevel)
VALUES
(0, 20, 'Cheap'),
(21, 50, 'Medium'),
(51, 200, 'Expensive'),
(201, 1000, 'Luxury');

select * from hr.employees
select * from sales.orders

/* task1--inner join Employee Order Timeline
 Scenario: Şirkət əməkdaşların sifariş tarixlərini analiz etmək istəyir.
 Output və loqika*/
 --order by ozum elave etdim,daha seliqeli olsun deye

 select concat(e.firstname, ' ', e.lastname) as employee_fullnamee,
        count(o.orderid) as total_orders,
        min(o.orderdate) as first_orderdate,
        max(o.orderdate) as last_orderdate,
        datediff(year, e.hiredate, getdate()) as working_years
        from hr.employees as e
        inner join sales.orders o
        on e.empid = o.empid
        group by e.empid, e.firstname, e.lastname, e.hiredate 
        order by total_orders asc

/*task 2 INNER JOIN – Monthly Sales Volume
 Scenario: Şirkət hər ay neçə sifariş verildiyini analiz edir.
 Output və loqika*/

 select * from sales.orders
 select * from sales.orderdetails

 select year(o.orderdate) as illik_orders,
        month(o.orderdate) as ayliq_orders,
        count(distinct o.orderid) as total_orders
        from sales.orders as o
        inner join sales.orderdetails as od
        on o.orderid = od.orderid
        group by year(o.orderdate), month(o.orderdate)
        order by illik_orders, ayliq_orders


/* task 3 LEFT JOIN – Product Popularity
 Scenario: Şirkət bütün məhsulları və onların neçə dəfə sifariş edildiyini görmək istəyir.
 Output və loqika*/

 select * from production.products
 select * from sales.orderdetails

 select  p.productname, count(od.productid) as total_sifarish,
        isnull(sum(od.qty), 0) as total_qty from production.products as p
        left join sales.orderdetails as od
        on p.productid = od.productid
        group by p.productid, p.productname
        order by total_sifarish


/*task 4 LEFT JOIN – Customer Geographic Analysis
 Scenario: Şirkət hansı şəhərlərdə neçə müştəri olduğunu analiz edir.
 Output və loqika*/

 select * from sales.customers
 select * from sales.orders

 select c.city, count(distinct c.custid) as total_customers,
        avg(len(c.contactname)) as avg_namelenth
        from sales.customers as c
        left join sales.orders as o
        on c.custid = o.custid
        group by c.city
        order by total_customers desc

/* task 5RIGHT JOIN – Order Shipping Duration
 Scenario: Şirkət çatdırılma müddətini analiz edir.
 Output və loqika*/

 select * from hr.employees
 select * from sales.orders

 select o.orderid, upper(concat(e.firstname, ' ', e.lastname)) as employee_fullname,
        datediff(day, o.orderdate, o.shippeddate) as shipping_days
        from hr.employees as e
        right join sales.orders as o
        on e.empid = o.empid
        
/*task 6 
FULL JOIN – Customer Order Coverage
 Scenario: Bütün müştərilər və sifarişlər birlikdə analiz edilir.
 Output və loqika*/

 select * from sales.customers
 select * from sales.orders

 select c.companyname, o.orderid, year(o.orderdate) as sifarish_ili
        from sales.customers as c
        full join sales.orders as o
        on c.custid = o.custid
        order by sifarish_ili

/* task 7CROSS JOIN – Marketing Target Simulation
 Scenario: Marketing komandası müştərilərə kateqoriya əsaslı kampaniya planlayır.
 Output və loqika*/

 select * from sales.customers
 select * from production.categories

 select left(c.companyname, 3) as customer_name,
         cate.categoryname from sales.customers as c
         cross join production.categories as cate


/*task 8 
EQUI JOIN – Supplier Product Pricing - INner Join
 Scenario: Şirkət supplier-ların təqdim etdiyi məhsulların qiymətlərini analiz edir.
 Output və loqika*/

 select * from production.products
 select * from production.suppliers

 select s.companyname as supplier_name, p.productname, p.unitprice,
        cast(p.unitprice as int) as tam_qiymet
        from production.products as p
        inner join production.suppliers as s
        on s.supplierid = p.supplierid

/*task 9 NON-EQUI JOIN – Shipping Cost Categorization
 Scenario: Şirkət sifarişlərin freight dəyərinə görə analiz aparır.
 Output və loqika*/

 select * from sales.orders
 select * from shippingcostrules

 select o.orderid, o.freight, s.shippingtype from sales.orders as o
        inner join shippingcostrules as s
        on o.freight between s.minfreight and s.maxfreight


/*task 10  Scenario: Şirkət kateqoriya üzrə satış performansını ölçmək istəyir.
 Output və loqika */

 select * from production.categories
 select * from production.products
 select * from sales.orderdetails

select c.categoryname, count(distinct p.productid) as total_product,
       sum(o.qty) as total_quantity,
       sum(o.qty * o.unitprice) as total_gelir
       from production.categories as c
       inner join production.products as p
       on c.categoryid = p.categoryid
       inner join sales.orderdetails as o
       on p.productid = o.productid
       group by categoryname
       order by total_gelir asc












