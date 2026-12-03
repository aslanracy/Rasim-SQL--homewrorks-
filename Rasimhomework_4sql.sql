 CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    City VARCHAR(50),
    OrderStatus VARCHAR(30),
    OrderDate DATE,
    Amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1,'Baku','Completed','2025-01-05',5000),
(2,'Baku','Completed','2025-01-10',7000),
(3,'Baku','Completed','2025-02-15',6000),
(4,'Baku','Completed','2025-03-12',8000),
(5,'Baku','Completed','2025-04-01',9000),
(6,'Baku','Completed','2025-04-10',7500),
(7,'Baku','Completed','2025-05-05',8200),
(8,'Baku','Completed','2025-05-15',9100),
(9,'Baku','Completed','2025-06-01',10000),
(10,'Baku','Completed','2025-06-10',11000),
(11,'Baku','Completed','2025-06-15',12000),
(12,'Ganja','Pending','2025-02-05',3000),
(13,'Ganja','Pending','2025-02-10',4000),
(14,'Ganja','Pending','2025-03-01',3500),
(15,'Ganja','Pending','2025-03-15',4500);


CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    DepartmentID INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    HireDate DATE
);

INSERT INTO Employees VALUES
(1,101,'Male',4000,'2024-02-01'),
(2,101,'Male',4500,'2024-03-10'),
(3,101,'Male',4700,'2024-04-15'),
(4,101,'Female',5000,'2024-05-01'),

(5,102,'Female',6000,'2024-01-15'),
(6,102,'Female',6200,'2024-02-20'),
(7,102,'Female',6300,'2024-03-05'),
(8,102,'Female',6400,'2024-04-10'),

(9,103,'Male',7000,'2023-01-01'),
(10,103,'Male',7100,'2023-02-01'),
(11,103,'Male',7200,'2023-03-01'),
(12,103,'Male',7300,'2023-04-01');


select* from employees
select * from orders

--task 1[Sales].[OrderDetails] table-a əsasən:
--məhsul sayı (QTY), mehsul qiyməti (Unitprice) sütunlarına əsaslanaraq endirimsiz,
--Total Qazanc (Qiymət * Say) sütunu 1000-dən yuxari olan order-lərin ədədi ortasını ,
--ümumi sayını , cəmini tapıb output-a hər birinə aid yeni sütunlar çixar.


use RetailSalesTrainingDB
select * from sales.orderdetails

select avg(qty * unitprice) as average_deyeri, sum(qty * unitprice) as total_deyer,
count(*) as uygun_setirsayi from sales.OrderDetails
where qty * unitprice > 1000
and discount = 0


--task 2;Hər regionda neçə email istifadə olunur ? (null olmayan regionlar) [Sales].[Customers]
--bu taskda email problemi var,email setiri yoxdur,sinktaksisi yazdim
select * from sales.Customers
 select region, count(email) from sales.customers
 where region is not null
 group by region

 --task 3 Hər bir şəhər və sifariş statusuna görə 2025-ci ildə 
 --10-dan çox sifariş olan qrupları və onların ümumi məbləğini göstər.

 select * from orders

 select city, orderstatus, sum(amount) as total_amount from orders
 where orderdate >= '2025-01-01'  
 and orderdate < '2026-01-01'
group by city, orderstatus
having count(*) > 10;


---task4 Hər bir departament və gender üzrə 2024-cü ildən sonra işə qəbul olunan 
--işçilər arasında 3-dən çox işçisi olan qrupları və minimum/maksimum maaşları göstər.

select * from employees

select departmentid, gender, min(salary) as minimum_maash, max(salary) as maximum_maash from employees
where hiredate > '2024-01-01'
group by departmentid, gender 
having count(*) > 3


 --task5 Hər bir departamentdə 3-dən çox işçisi olan departamentləri 
 --və həmin departamentlərin minimum və maksimum maaşlarını göstər.

 select DepartmentId,min(salary) as min_salary,max(salary) as max_salary from employees
 group by departmentid
 having count(*) > 3






















