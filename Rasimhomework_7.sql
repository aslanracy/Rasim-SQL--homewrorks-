CREATE TABLE Customerss (
    CustomerID INT PRIMARY KEY,
    FullName NVARCHAR(100),
    City NVARCHAR(50),
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    Channel NVARCHAR(20) -- Website, Store
);

INSERT INTO Customerss VALUES
(1, 'Ali Mammadov', 'Baku', '2022-01-10'),
(2, 'Leyla Aliyeva', 'Baku', '2022-03-15'),
(3, 'Murad Hasanov', 'Ganja', '2022-05-20'),
(4, 'Aysel Karimova', 'Sumqayit', '2023-02-11'),
(5, 'Rashad Ibrahimov', 'Baku', '2023-04-05'),
(6, 'Nigar Huseynova', 'Ganja', '2023-06-18'),
(7, 'Elvin Abbasov', 'Baku', '2023-08-25'),
(8, 'Sabina Rahimova', 'Sumqayit', '2023-09-01');


INSERT INTO Orders VALUES
(101, 1, '2023-01-15', 120.50, 'Website'),
(102, 2, '2023-02-20', 75.00, 'Store'),
(103, 1, '2023-03-05', 200.00, 'Website'),
(104, 3, '2024-03-18', 150.25, 'Store'),
(105, 4, '2023-04-10', 90.00, 'Website'),
(106, 5, '2024-04-22', 300.75, 'Store'),
(107, 6, '2023-05-30', 110.40, 'Website'),
(108, 7, '2023-06-12', 50.00, 'Store'),
(109, 2, '2024-07-07', 220.60, 'Website'),
(110, 3, '2023-07-21', 130.90, 'Store'),
(111, 8, '2024-08-03', 95.50, 'Website'),
(112, 5, '2023-08-19', 180.00, 'Store'),
(113, 7, '2023-09-05', 210.30, 'Website'),
(114, 1, '2024-09-17', 60.00, 'Store'),
(115, 6, '2024-10-02', 145.80, 'Website');

select * from customerss
select * from orders

 /*task1 2024-cu ilde Website kanalında ümumi xərcləməsi 1500 AZN-dən çox olan
 və Store kanalında ən az 3 sifarişi olan
müştəriləri birləşdir.*/
--(ne totalamountu 1500den cox olan, ne de en az 3 sifarishi olan mushteri yoxdur)
--(deyerli deyishdim,bir netice chixsin deye)
select customerid from orders
where channel = 'Website' and orderdate between '2024-01-01' and '2024-12-31'
group by customerid
having sum(totalamount) > 150
union
select customerid from Orders
where channel = 'Store' 
group by customerid
having count(*) >= 1

/*task2  Azalma göstərən müştərilər
Tap:
2023-də 30 AZN-dən çox xərcləyən
 amma2024-də 10 AZN-dən az xərcləyən 
müştəriləri çıxart. Bu, riskli müştərilərdir (azalma göstərənlər)*/
 
select customerid from orders
group by customerid
having sum(case when orderdate = '2023' then totalamount else 0 end) > 30
and sum(case when orderdate = '2024' then totalamount else 0 end) < 10


/* task 3 Həm aktiv, həm də dəyərli müştərilər
2023-cü ildə ən az 1 sifariş edən müştərilər
 və 2024-cü ildə ümumi xərcləməsi 25 AZN-dən çox olan müştərilər
 və Hər iki ildə də alış edənlər ortaq müştəriləri çıxart*/
 --demek olar her taskda shertlerdeki reqemleri deyishdim,netice chixsin deye
 
 
 
select * from customerss
select * from orders

select Customerid from orders
where orderdate between '2023-01-01' and '2023-12-31'
group by customerid
having count(*) >= 1
intersect
select customerid from orders
where orderdate between '2024-01-01' and '2024-12-31'
group by customerid
having sum(totalamount) > 25
intersect
select customerid from orders
where orderdate between '2023-01-01' and '2023-12-31'
intersect
select customerid from orders
where orderdate between '2024-01-01' and '2024-12-31'

/* task 4 High Value Customers (Yüksək dəyərli müştərilər)
CTE istifadə edin:
Hər müştərinin total xərclədiyi məbləği hesablayın
ortalama total xərcdən çox xərcləyən müştəriləri çıxarın */

with customertotal as (
select customerid, sum(totalamount) as totalspent,
avg(sum(totalamount)) over() as averagespent from orders
group by customerid)
select customerid, totalspent, averagespent from customertotal
where totalspent > averagespent


/* task 5 Top 10 Customers, CTE + ROW_NUMBER()
Hər müştərinin total revenue-sunu hesablayın
Ən çox xərcləyən ilk 5 müştərini tapın*/

with customer_siralamasi as (
select customerid, sum(totalamount) as totalrevenue,
row_number() over(order by sum(totalamount)desc) as rownumber from orders
group by customerid)
select customerid, totalrevenue, rownumber from customer_siralamasi
where rownumber >= 5
order by rownumber




