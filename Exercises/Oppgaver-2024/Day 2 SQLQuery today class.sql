--use ModulS
Select * from Bergen

ALTER Table Deltaker Add DEmail varchar(100)
Alter Table Deltaker Drop Column DEmail
--Alter table name
Exec sp_rename 'Deltaker', 'Bergen'
--Alter Column name
Exec sp_rename 'dbo.Bergen.DName','DFullName','Column'
Alter table Bergen Alter Column DModul Char(10)
Exec sp_rename 'Bergen.DFullName','FullName','Column'

Use ModulS
Alter Database AugustGUI
Modify Name = AugustOE
Select * from Bergen

insert into Bergen(Jdate, DNo, DModul, FullName)
Values('2023-01-02', 555, 'S','Kristina')

insert into Bergen(Jdate, DNo,FullName)
Values('2023-01-02', 666,'Inna')

insert into Bergen
Values
(222,'Kaido', 'S' , '2023-01-02'),
(333,'Tord', 'S' , '2023-01-02'),
(444,'Camila', 'S' , '2023-01-02');

Select * from Bergen

Select FullName, Jdate from Bergen

Select * from Bergen
where FullName = 'Inna'

Use AugustOE
Select * from students

Begin transaction
Delete from students
go

Rollback transaction

Begin transaction
Delete from students where StudName = 'samual'
go
Rollback transaction

Select * from students
Begin transaction
Truncate table students
go
Rollback transaction

Begin transaction
Drop table students
go
Rollback transaction

Drop database AugustOE

--wrong
insert into Bergen
Values
(222,'Kaido', 'S' , '2023-01-02'),
(333,'Tord',, '2023-01-02'),
(444,'Camila', 'S' , '2023-01-02');

--Wrong
insert into Bergen
Values
(222,'Kaido', 'S' , '2023-01-02'),
(333,'Tord',, '2023-01-02'),
(444,'Camila', 'S' , '2023-01-02');

--Right
insert into Bergen(DNo, FullName, JDate)
Values
(333,'Tord','2023-01-02')

Select * from Bergen
