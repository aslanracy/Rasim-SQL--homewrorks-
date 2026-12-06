CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    RegistrationDate DATE,
    LastLoginDate DATE
);
INSERT INTO Customers (CustomerID, FullName, RegistrationDate, LastLoginDate) VALUES
(1, 'Ali Mammadov', '2024-01-15', '2025-02-20'),
(2, 'Leyla Qasimli', '2024-06-01', '2024-11-01'),
(3, 'Rasim Kerimov', '2025-01-20', '2025-02-23'),
(4, 'Nigar Huseynova', '2024-12-05', '2024-12-25'),
(5, 'Elvin Abdullayev', '2025-02-10', '2025-02-27'),
(6, 'Sevda Memmedova', '2024-09-15', '2024-12-20'),
(7, 'Turan Aliyev', '2025-02-01', '2025-02-21');

select * from customers

--1.Qeydiyyatdan bu günə qədər neçə gün keçdiyini hesablayın.

select datediff(day, registrationdate, getdate()) from customers

--2.90 gündən çox aktiv olmayan müştəriləri tapın.

select datediff(day, lastlogindate, getdate()) from customers
where datediff(day, lastlogindate, getdate()) > '90'

--3.Son 7 gün ərzində login olanları çıxarın.

select * from customers
where datediff(day,lastlogindate, getdate()) between 0 and 7
 
--4.Qeydiyyatın hansı rübdə (quarter) olduğunu göstərin.

select datepart(quarter, registrationdate) as quarter from customers









