CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);
INSERT INTO Customers (CustomerID, FullName, Phone, Email) VALUES
(1, '   ali mammadov   ', '0551234567', 'ali.mammadov@gmail.com'),
(2, 'LEYLA QASIMLI', '+994551112233', 'leyla.qasimli@yahoo.com'),
(3, '  rAsIm  kerimov', '994551234567', 'rasim.kerimovmail.com'),  -- səhv email ( @ yoxdur )
(4, 'nigar HUSEYNOVA   ', '0557654321', '  nigar.huseynova@mail.ru'),
(5, '   ELVIN   ABDULLAYEV', '+994507654321', 'elvin.abdullayev@company.az'),
(6, 'turan', '501234567', 'turan@gmail.com'), -- səhv telefon formatı
(7, '   sevda  memmedova  ', '994507778899', NULL),
(8, 'KAMRAN ISMAYILOV', '0550001122', 'kamran.ismayilov@outlook.com');

select * from customers

--task (
 /*Şirkətin CRM sistemində müştəri adları və telefon nömrələri qarışıq formatdadır.
Problemlər:
FullName sahəsində artıq boşluqlar var.
Bəzi adlar kiçik, bəziləri böyük hərflə yazılıb.
Telefonlar belə formatdadır:
0551234567
+994551234567
994551234567
Tələb olunur:
Ad və soyadı təmizləyin (sağ-sol boşluqları silin).
Ad və soyadın ilk hərfini böyük edin, qalanlarını kiçik edin.
Bütün telefon nömrələrini vahid formata salın: +994XXXXXXXXX
Email domain hissəsini ayrıca sütun kimi çıxarın.
Email-də "@" olmayan səhv dataları tapın.
Sadəcə Select işlədin.*/

--1 
select trim(fullname) from customers
select trim(firstname) + trim(lastname) from customers-- bu da ola bilerdi
--2 bu taski iki hisseyle ancaq bu qeder duzelde bildim,5ci setirdeki soyadi duzelde bilmedim
update customers
set fullname = trim(fullname);

--
update customers
set fullname =
case
    when charindex(' ', fullname) = 0 then
        upper(left(fullname, 1)) +
        lower(substring(fullname, 2, len(fullname)))

    else
        upper(left(fullname, 1)) +
        lower(substring(fullname, 2, charindex(' ', fullname) - 2)) +
        ' ' +
        upper(substring(fullname, charindex(' ', fullname) + 1, 1)) +
        lower(substring(fullname, charindex(' ', fullname) + 2, len(fullname))) 
end;

--3
select phone, '+994' + right(phone, 9) as newphone from customers
--4
select substring(email,charindex('@', email) + 1, len(email)) from customers
--5
select * from customers
where charindex('@', email) = 0


select * from customers
 
